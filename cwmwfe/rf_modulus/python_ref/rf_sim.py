"""RF simulator for transient elastography (reference for testing the RF -> modulus pipeline).

Point scatterers (fully developed speckle) are displaced by a known shear-wave field and observed by a
probe that itself moves rigidly with the vibrator. Each A-line is the sum of Gaussian-modulated pulses
from all scatterers, plus white electronic noise, quantised to a 12-bit ADC range (int16).
"""
from __future__ import annotations

import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import te_ref                                   # noqa: E402

import forward as fw                            # noqa: E402  (te_ref put the repo root on sys.path)


def field(model, zs, t, c, eta=2.0):
    """Shear-wave displacement (normalised to unit peak) at scatterer depths zs (mm), times t (ms)."""
    if model == "plane":
        u = fw.plane_elastic(zs, t, c)
    elif model == "spherical":
        u = fw.spherical_elastic(zs, t, c)
    elif model == "kv":
        zg = np.arange(0.0, max(85.0, zs.max() + 1), 0.2)
        ug = fw.fdtd_1d(zg, t, lambda zz: np.full_like(zz, c), eta=eta, dz=0.2)
        u = np.array([np.interp(zs, zg, ug[:, j]) for j in range(t.size)]).T
    else:
        raise ValueError(model)
    return u / max(np.abs(u).max(), 1e-30)


def simulate_rf(c, n_lines=160, n_samples=2048, cfg=None, rng=None, model="plane", amp_um=30.0,
                probe_um=1000.0, snr_db=30.0, density_per_mm=20.0, bw=0.6, eta=2.0):
    cfg = te_ref.cfg_of() if cfg is None else cfg
    rng = np.random.default_rng(0) if rng is None else rng
    fs, f0, cus = cfg["fs_mhz"], cfg["f0_mhz"], cfg["c_us"]
    zmax = cfg["z0_mm"] + n_samples * cus / (2 * fs)
    ns = int(density_per_mm * (zmax + 4))
    zs = rng.uniform(cfg["z0_mm"] - 2, zmax + 2, ns)
    amp = rng.standard_normal(ns)
    t = te_ref.time_axis(n_lines, cfg)
    u = amp_um * 1e-3 * field(model, np.clip(zs, 1.0, None), t, c, eta)      # mm, (ns x n_lines)
    p = probe_um * 1e-3 * fw.source(t) / max(np.abs(fw.source(t)).max(), 1e-30)
    sig_f = bw * f0 / (2 * np.sqrt(2 * np.log(2)))
    sig_t = 1.0 / (2 * np.pi * sig_f)                                        # us
    half = int(np.ceil(3.5 * sig_t * fs))
    tk = np.arange(n_samples) / fs + 2 * cfg["z0_mm"] / cus                  # fast time, us
    rf = np.zeros((n_samples, n_lines))
    off = np.arange(-half, half + 1)
    for n in range(n_lines):
        tau = 2 * (zs + u[:, n] - p[n]) / cus
        k0 = np.rint((tau - tk[0]) * fs).astype(int)
        idx = k0[:, None] + off[None, :]
        good = (idx >= 0) & (idx < n_samples)
        dt = tk[np.clip(idx, 0, n_samples - 1)] - tau[:, None]
        val = amp[:, None] * np.exp(-0.5 * (dt / sig_t) ** 2) * np.cos(2 * np.pi * f0 * dt)
        rf[:, n] = np.bincount(idx[good], weights=val[good], minlength=n_samples)
    rms = np.sqrt(np.mean(rf ** 2))
    rf += rng.standard_normal(rf.shape) * rms * 10 ** (-snr_db / 20)
    scale = 0.5 * 2047 / np.abs(rf).max()
    return np.clip(np.rint(rf * scale), -2048, 2047).astype(np.int16)
