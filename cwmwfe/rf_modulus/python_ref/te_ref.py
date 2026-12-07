"""Reference implementation (Python) of the RF -> elastic-modulus pipeline.

This is the oracle that the MATLAB toolbox and the STM32 C code are tested against.

Input : RF matrix, Ns x Nl int16/float (Ns = 2048 fast-time samples per A-line, Nl = 160 or 120 A-lines
        acquired at the line rate prf during the transient shear wave). Line n is acquired at
        t_n = (n - n_pre) / prf  (ms); the vibrator push starts at t = 0.
Stages: (1) IQ demodulation at f0, Hann-windowed-sinc low-pass, decimation
        (2) Loupas 2-D autocorrelator between consecutive lines at the output depths, with removal of
            the depth-common phase (rigid probe motion), cumulative sum -> axial displacement (mm)
        (3) axial strain = local least-squares depth slope of the displacement (rigid motion cancels)
        (4) baseline-median subtraction (pre-push lines)
        (5) shear-wave speed on the strain map:  W1-CUE (weak-form GMM, calibrated 95 % CI) and
            cross-correlation time of flight (XCorr-TOF)
        (6) Young's modulus E = 3 rho c^2  (kPa for rho in kg/m^3 and c in m/s)
Units: depth mm, fast time us, slow time ms, speed mm/ms = m/s, frequency MHz (fast) / kHz (slow).
"""
from __future__ import annotations

import os
import sys

import numpy as np

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)
import comparators as cmp                      # noqa: E402
import core                                    # noqa: E402

DEFAULT = dict(
    fs_mhz=20.0,            # RF sampling rate                         (ASSUMPTION - set from device)
    f0_mhz=3.5,             # transducer centre frequency              (ASSUMPTION)
    c_us=1.54,              # speed of sound, mm/us
    prf_khz=2.0,            # A-line rate (160 lines -> 80 ms)         (ASSUMPTION)
    z0_mm=0.0,              # depth of RF sample 0
    n_pre=20,               # lines acquired before the push (noise-only baseline)
    dec=4,                  # IQ decimation factor
    lpf_taps=31,            # IQ low-pass length (odd)
    lpf_cut_mhz=2.0,        # IQ low-pass cut-off
    loupas_half_mm=1.0,     # half-length of the Loupas depth window
    strain_half_mm=2.5,     # half-length of the strain (slope) window
    z_out=(20.0, 70.0, 0.5),  # output depth grid: start, stop, step (mm)
    roi_z=(25.0, 65.0),     # estimation ROI (mm)
    roi_t_max=90.0,         # estimation time window [0, min(roi_t_max, t_end)] (ms)
    bank="full",            # 'full'  : frozen bank hz (4,7,12) mm x ht (3,6,10) ms (paper P1)
                            # 'compact': hz (7,12) x ht (6,10) for the microcontroller (M ~ 100)
    disp="ref",            # 'ref': phase vs a fixed reference line (default); 'incremental': cumsum of lag-1
    lam=0.1, q=6, rho=1000.0,
)
BANKS = {"full": ((4.0, 7.0, 12.0), (3.0, 6.0, 10.0)), "compact": ((7.0, 12.0), (6.0, 10.0)),
         "mid": ((4.0, 7.0, 12.0), (6.0, 10.0))}       # mid: recommended MCU bank (M ~ 150-225)
C_GRID = np.exp(np.linspace(np.log(0.5), np.log(6.0), 20))
PULSE_MS = 20.0                                   # duration of the 50 Hz push pulse (one period)
T975 = {1: 12.7062, 2: 4.3027, 3: 3.1824, 4: 2.7764, 5: 2.5706, 6: 2.4469, 7: 2.3646, 8: 2.3060, 9: 2.2622}


def cfg_of(**kw):
    c = dict(DEFAULT)
    c.update(kw)
    return c


def lpf_kernel(cfg):
    n = cfg["lpf_taps"]
    k = np.arange(n) - (n - 1) / 2
    fc = cfg["lpf_cut_mhz"] / cfg["fs_mhz"]               # cycles / sample
    h = 2 * fc * np.sinc(2 * fc * k) * (0.5 - 0.5 * np.cos(2 * np.pi * (np.arange(n) + 0.5) / n))
    return h / h.sum()


def iq_full(rf, cfg):
    """RF (Ns x Nl) -> full-rate complex baseband Y (Ns x Nl): mix with exp(-j 2 pi f0 t), low-pass, x2."""
    rf = np.asarray(rf, float)
    ns = rf.shape[0]
    k = np.arange(ns)
    mix = np.exp(-2j * np.pi * cfg["f0_mhz"] * k / cfg["fs_mhz"])
    x = rf * mix[:, None]
    h = lpf_kernel(cfg)
    half = (h.size - 1) // 2
    xp = np.pad(x, ((half, half), (0, 0)))                # zero padding, 'same' convolution
    y = np.zeros_like(x)
    for j in range(h.size):
        y += h[j] * xp[h.size - 1 - j: h.size - 1 - j + ns]
    return 2.0 * y


def keys_weights(f):
    """Keys cubic-convolution weights (a = -0.5) for fractional offsets f in [0,1): taps at -1, 0, 1, 2."""
    a = -0.5

    def w(x):
        x = np.abs(x)
        return np.where(x <= 1, (a + 2) * x ** 3 - (a + 3) * x ** 2 + 1,
                        np.where(x < 2, a * x ** 3 - 5 * a * x ** 2 + 8 * a * x - 4 * a, 0.0))
    return np.stack([w(f + 1), w(f), w(f - 1), w(f - 2)])


def shift_line(y, P, cfg):
    """Baseband of the A-line re-sampled as if the medium were moved back by P mm (decimated output).
    A_al(k) = Y(k*dec + s) * exp(j 2 pi f0 tau),  s = P / dz_rf samples, tau = 2 P / c us."""
    y = np.ascontiguousarray(y, dtype=complex)
    ns = y.size
    dz_rf = cfg["c_us"] / (2 * cfg["fs_mhz"])
    x = np.arange(0, ns, cfg["dec"]) + P / dz_rf
    i0 = np.floor(x).astype(np.int64)
    W = keys_weights(x - i0)
    out = np.zeros(x.size, complex)
    for j, o in enumerate((-1, 0, 1, 2)):
        ii = i0 + o
        valid = ((ii >= 0) & (ii < ns)).astype(float)
        out = out + (W[j] * valid) * np.take(y, np.clip(ii, 0, ns - 1))
    return out * np.exp(2j * np.pi * cfg["f0_mhz"] * 2 * P / cfg["c_us"])


def align(Y, cfg, n_cand=2, n_fine=2, margin_mm=1.5):
    """Track the rigid (probe) motion line by line and re-align every line to the frame of line 0.

    For line n the shift is predicted by constant-velocity extrapolation. Candidates prediction + j*lambda/2
    (j = -n_cand..n_cand) are each refined by n_fine phase steps (the phase resolves the shift only modulo
    lambda/2); the candidate whose aligned line correlates best (|sum C conj(ref)|, envelope-sensitive) wins.
    Returns decimated aligned baseband A (Nd x Nl), rigid displacement P (mm) and mean frequency fbar."""
    dec = cfg["dec"]
    dz_rf = cfg["c_us"] / (2 * cfg["fs_mhz"])
    dzd = dec * dz_rf
    Yd = Y[::dec]
    nd, nl = Yd.shape
    q = np.sum(Yd[1:, 0] * np.conj(Yd[:-1, 0]))           # from line 0 only (streaming-compatible)
    fbar = cfg["f0_mhz"] + np.angle(q) * (cfg["fs_mhz"] / dec) / (2 * np.pi)
    half_wl = cfg["c_us"] / (2 * fbar)
    m = int(np.ceil(margin_mm / dzd))
    K = np.arange(m, nd - m)
    A = np.zeros((nd, nl), complex)
    P = np.zeros(nl)
    A[:, 0] = Yd[:, 0]
    k_ph = -cfg["c_us"] / (4 * np.pi * fbar)
    for n in range(1, nl):
        pp = P[n - 1] + (P[n - 1] - P[n - 2] if n >= 2 else 0.0)
        ref = A[K, n - 1]
        best, Pbest, Cbest = -1.0, pp, None
        for j in range(-n_cand, n_cand + 1):
            Pt = pp + j * half_wl
            for _ in range(n_fine):
                C = shift_line(Y[:, n], Pt, cfg)
                Pt += k_ph * np.angle(np.sum(C[K] * np.conj(ref)))
            C = shift_line(Y[:, n], Pt, cfg)
            v = abs(np.sum(C[K] * np.conj(ref)))
            if v > best:
                best, Pbest, Cbest = v, Pt, C
        P[n] = Pbest
        A[:, n] = Cbest
    return A, P, fbar


def iq_demod(rf, cfg):
    """RF (Ns x Nl) -> decimated, motion-aligned complex baseband X (Nd x Nl), depth axis (mm), probe motion P."""
    Y = iq_full(rf, cfg)
    X, P, _ = align(Y, cfg)
    zd = cfg["z0_mm"] + np.arange(X.shape[0]) * cfg["dec"] * cfg["c_us"] / (2 * cfg["fs_mhz"])
    return X, zd, P


def out_grid(cfg):
    a, b, s = cfg["z_out"]
    return np.round(np.arange(a, b + 1e-9, s), 10)


def displacement(X, zd, cfg):
    """Loupas autocorrelator between consecutive (motion-aligned) lines at the output depths
    -> tissue displacement (mm). Returns u (Nz x Nl), with u[:, 0] = 0."""
    z = out_grid(cfg)
    dzd = zd[1] - zd[0]
    hw = int(round(cfg["loupas_half_mm"] / dzd))
    ki = np.rint((z - zd[0]) / dzd).astype(int)
    if ki.min() - hw < 0 or ki.max() + hw + 1 >= X.shape[0]:
        raise ValueError("output depth grid + Loupas window exceeds the RF depth range")
    nz, nl = z.size, X.shape[1]
    fdec = cfg["fs_mhz"] / cfg["dec"]
    Q1 = X[1:, :] * np.conj(X[:-1, :])                   # depth lag 1 (local centre frequency)
    if cfg.get("disp", "ref") == "ref":
        # phase relative to a fixed reference line (no random-walk accumulation of increment errors),
        # unwrapped along slow time; the reference is line 0, already in the common (aligned) frame
        Pr = X * np.conj(X[:, :1])
    else:                                                # 'incremental': consecutive lines, then cumsum
        Pr = np.zeros_like(X)
        Pr[:, 1:] = X[:, 1:] * np.conj(X[:, :-1])
    R1 = np.zeros((nz, nl), complex)
    fc = np.zeros(nz)
    for i, k in enumerate(ki):
        sl = slice(k - hw, k + hw + 1)
        R1[i] = Pr[sl].sum(0)
        fc[i] = cfg["f0_mhz"] + np.angle(Q1[sl].sum()) * fdec / (2 * np.pi)   # averaged over all lines
    fc = np.where(fc > 0.25 * cfg["f0_mhz"], fc, cfg["f0_mhz"])
    if cfg.get("disp", "ref") == "ref":
        ph = np.unwrap(np.angle(R1), axis=1)
        u = -cfg["c_us"] * ph / (4 * np.pi * fc[:, None])
        return u - u[:, :1], z
    du = -cfg["c_us"] * np.angle(R1) / (4 * np.pi * fc[:, None])
    du[:, 0] = 0.0
    return np.cumsum(du, axis=1), z


def strain(u, z, cfg):
    """Local least-squares slope of u along depth (window +-strain_half_mm, clamped at the edges)."""
    hw = int(round(cfg["strain_half_mm"] / (z[1] - z[0])))
    e = np.zeros_like(u)
    for i in range(z.size):
        a, b = max(0, i - hw), min(z.size, i + hw + 1)
        zz = z[a:b] - z[a:b].mean()
        e[i] = zz @ u[a:b] / (zz @ zz)
    return e


def time_axis(nl, cfg):
    return (np.arange(nl) - cfg["n_pre"]) / cfg["prf_khz"]


def strain_map(rf, cfg):
    X, zd, P = iq_demod(rf, cfg)
    u, z = displacement(X, zd, cfg)
    e = strain(u, z, cfg)
    t = time_axis(e.shape[1], cfg)
    base = t < 0
    if base.sum() >= 4:
        e = e - np.median(e[:, base], axis=1, keepdims=True)
        u = u - np.median(u[:, base], axis=1, keepdims=True)
    return dict(z=z, t=t, u=u, e=e, probe=P)


def estimate(S, z, t, cfg):
    """Shear-wave speed and modulus from a strain (or displacement) map S (Nz x Nt)."""
    roi_t = (0.0, float(min(cfg["roi_t_max"], t[-1])))
    hz, ht = BANKS[cfg["bank"]]
    bank = core.build_bank(z, t, cfg["roi_z"], roi_t, hz, ht, 1.0, q=cfg["q"])
    out = dict(M=int(bank.M), roi_t=roi_t)
    # XCorr-TOF (flagged when the record is too short for the whole pulse to cross the ROI)
    c, ci, ok = cmp.xcorr_tof(S, z, t, cfg["roi_z"], roi_t)
    long_enough = bool(np.isfinite(c) and cfg["roi_z"][1] / c + PULSE_MS <= roi_t[1])
    out["xcorr"] = dict(c=c, lo=ci[0], hi=ci[1], ok=bool(ok and long_enough), window_ok=long_enough)
    # W1-CUE
    base = t < 0
    A, B = core.moments(S, bank, "wave1")
    if base.sum() >= 8:
        Cz, Ct = core.estimate_noise_cov(S[:, base], t.size, model="separable")
        noise = "separable"
    else:                                          # no usable baseline: white noise from 2nd differences
        d2 = S[:, 2:] - 2 * S[:, 1:-1] + S[:, :-2]
        s2 = (1.4826 * np.median(np.abs(d2), axis=1)) ** 2 / 6.0
        Cz, Ct = np.diag(s2), np.eye(t.size)
        noise = "white-fallback"
    cov = core.propagate_cov(bank, Cz, Ct, "wave1")
    e = core.gmm_cue(A, B, cov, -C_GRID, cfg["lam"], form="wave1")
    lo_n, hi_n = e.ci_c()                          # noise-only (many-moment sandwich) interval
    # 95 % CI: delete-one-group jackknife over J depth groups of moments (captures speckle-dependent,
    # signal-proportional tracking errors that the pre-push baseline cannot see)
    zc = bank.zc[bank.iz]
    J = cfg.get("jk_groups", 5)
    edges = np.linspace(cfg["roi_z"][0], cfg["roi_z"][1], J + 1)
    grp = np.clip(np.searchsorted(edges, zc, side="right") - 1, 0, J - 1)
    cj = []
    for j in range(J):
        mk = grp != j
        if mk.sum() >= 4 and (~mk).any():          # skip empty groups (no moments to delete)
            cj.append(core.gmm_cue(A[mk], B[mk], cov.subset(mk), -C_GRID, cfg["lam"], want_var=False,
                                   form="wave1").c)
    cj = np.array(cj)
    if cj.size >= 3 and np.all(np.isfinite(cj)):
        se = float(np.sqrt((cj.size - 1) / cj.size * np.sum((cj - cj.mean()) ** 2)))
        h = T975[cj.size - 1] * se
        lo, hi = max(e.c - h, 1e-6), e.c + h
    else:
        se, lo, hi = np.nan, np.nan, np.nan
    out["w1cue"] = dict(c=e.c, lo=lo, hi=hi, se_jk=se, n_jk=int(cj.size), c_jk=cj.tolist(), ok=bool(e.ok),
                        lo_noise=lo_n, hi_noise=hi_n, noise=noise)
    k = 3.0 * cfg["rho"] / 1000.0                  # E (kPa) = 3 rho c^2 / 1000
    for key in ("xcorr", "w1cue"):
        r = out[key]
        r["E"], r["E_lo"], r["E_hi"] = k * r["c"] ** 2, k * r["lo"] ** 2, k * r["hi"] ** 2
    return out


def process(rf, cfg=None, **kw):
    """One acquisition: RF (Ns x Nl) -> dict with 'w1cue' (final estimate), 'xcorr', 'map'."""
    cfg = cfg_of(**kw) if cfg is None else cfg
    m = strain_map(rf, cfg)
    res = estimate(m["e"], m["z"], m["t"], cfg)
    res["final"] = dict(res["w1cue"])
    res["map"] = m
    return res


def combine(results, min_valid=10):
    """Examination summary over repeated acquisitions (clinical practice: >= 10 valid acquisitions):
    median E and IQR/median, using acquisitions whose W1-CUE estimate is valid."""
    E = np.array([r["final"]["E"] for r in results if r["final"]["ok"] and np.isfinite(r["final"]["E"])])
    if E.size == 0:
        return dict(n_valid=0, E_median=np.nan, IQR=np.nan, IQR_over_M=np.nan, reliable=False)
    q1, med, q3 = np.percentile(E, [25, 50, 75])
    return dict(n_valid=int(E.size), n_total=len(results), E_median=float(med), IQR=float(q3 - q1),
                IQR_over_M=float((q3 - q1) / med), reliable=bool(E.size >= min_valid and (q3 - q1) / med <= 0.30))
