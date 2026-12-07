"""High-level convenience API around the frozen CW-MWFE protocol.

``estimate_speed`` reproduces, for one map, the W1-CUE (or W2-CUE) path of ``experiment.run_one``:
baseline-offset removal (median of the pre-excitation segment at each depth), separable Matérn
noise-covariance estimation from that segment, the multi-scale test-function bank, weak-form moments,
Kronecker covariance propagation, the continuous-updating GMM (CUE) solve with the many-moment
sandwich variance and, optionally, the distance-type (profile) interval.

Units: depth in mm, time in ms, speed in mm/ms (= m/s).
"""
from __future__ import annotations

import time
from dataclasses import dataclass, field

import numpy as np

from cwmwfe import comparators as cmp
from cwmwfe import core
from cwmwfe import forward as fw

# Frozen protocol (identical to results/frozen_params.json and experiment.py)
DEFAULTS = dict(
    roi_z=(25.0, 65.0),          # mm
    roi_t=(0.0, 90.0),           # ms
    hz=(4.0, 7.0, 12.0),         # depth half-widths, mm
    ht=(3.0, 6.0, 10.0),         # time half-widths, ms
    step_frac=1.0,               # centre spacing / half-width
    q=6,                         # bump smoothness, psi = (1 - s^2)^q
    lam=0.1,                     # covariance shrinkage
    cov_model="separable",       # Matern fitted to robust variograms
    c_bounds=cmp.C_BOUNDS,       # admissible speeds (m/s)
    n_grid=20,                   # log-spaced CUE scan points
)


def theta_of(form: str, c):
    """Map speed to the weak-form parameter: theta = -c (W1) or c^2 (W2)."""
    return np.asarray(c) ** 2 if form == "wave2" else -np.asarray(c)


def c_of_theta(form: str, th):
    if form == "wave2":
        return np.sqrt(np.clip(th, 0, None))
    return -np.asarray(th)


def speed_grid(c_bounds=DEFAULTS["c_bounds"], n=DEFAULTS["n_grid"]):
    return np.exp(np.linspace(np.log(c_bounds[0]), np.log(c_bounds[1]), n))


def make_bank(z, t, roi_z=DEFAULTS["roi_z"], roi_t=DEFAULTS["roi_t"], hz=DEFAULTS["hz"], ht=DEFAULTS["ht"],
              step_frac=DEFAULTS["step_frac"], q=DEFAULTS["q"]) -> core.Bank:
    """Test-function bank of the frozen protocol (depends on the sampling grid only, so it can be reused)."""
    return core.build_bank(z, t, roi_z, roi_t, hz, ht, step_frac=step_frac, q=q)


@dataclass
class SpeedResult:
    c: float                                  # speed estimate (m/s)
    ci: tuple                                 # 95 % sandwich interval for c
    q_ci: tuple                               # 95 % distance-type (profile) interval for c
    ok: bool                                  # interior minimum of the CUE scan
    theta: float
    var_theta: float
    form: str
    M: int                                    # number of moments
    timings_ms: dict = field(default_factory=dict)
    objective: object = None                  # Q(theta), the CUE objective (callable)


def estimate_speed(U, z, t, form="wave1", bank=None, lam=DEFAULTS["lam"], cov_model=DEFAULTS["cov_model"],
                   q_interval=True, baseline_mask=None, noise_cov=None, **bank_kw) -> SpeedResult:
    """Estimate the shear-wave speed from one depth-time displacement map.

    U : (Nz, Nt) displacements on depth axis z (mm) and time axis t (ms); t < 0 must contain a
        pre-excitation baseline (used for offset removal and noise-covariance estimation) unless
        `noise_cov` = (Cz, Ct) is supplied.
    form : 'wave1' (first-order weak form, primary) or 'wave2'.
    bank : a prebuilt core.Bank (make_bank), else built from DEFAULTS / bank_kw.
    """
    tm = {}
    U = np.asarray(U, float)
    base = (t < 0) if baseline_mask is None else baseline_mask
    t0 = time.perf_counter()
    if bank is None:
        bank = make_bank(z, t, **bank_kw)
    tm["bank"] = 1e3 * (time.perf_counter() - t0)

    t0 = time.perf_counter()
    if noise_cov is None:
        if base.sum() < 4:
            raise ValueError("need a pre-excitation baseline (t < 0) or an explicit noise_cov=(Cz, Ct)")
        Ub = U[:, base]
        Cz, Ct = core.estimate_noise_cov(Ub, t.size, model=cov_model)
    else:
        Cz, Ct = noise_cov
    if base.sum() > 0:
        U = U - np.median(U[:, base], axis=1, keepdims=True)       # documented baseline-offset removal
    tm["noise_cov"] = 1e3 * (time.perf_counter() - t0)

    t0 = time.perf_counter()
    A, B = core.moments(U, bank, form)
    tm["moments"] = 1e3 * (time.perf_counter() - t0)

    t0 = time.perf_counter()
    cov = core.propagate_cov(bank, Cz, Ct, form)
    tm["propagate"] = 1e3 * (time.perf_counter() - t0)

    t0 = time.perf_counter()
    grid = theta_of(form, speed_grid())
    est = core.gmm_cue(A, B, cov, grid, lam, want_var=True, q_interval=q_interval, form=form)
    tm["cue_total"] = 1e3 * (time.perf_counter() - t0)

    qci = est.q_ci
    if form == "wave1":
        q_c = (-qci[1], -qci[0])
    else:
        q_c = tuple(float(np.sqrt(max(x, 0))) if np.isfinite(x) else np.nan for x in qci)
    return SpeedResult(c=est.c, ci=est.ci_c(), q_ci=q_c, ok=bool(est.ok), theta=est.p, var_theta=est.var_p,
                       form=form, M=bank.M, timings_ms=tm,
                       objective=core.cue_objective(A, B, cov, lam))


def run_comparators(U, z, t, roi_z=DEFAULTS["roi_z"], roi_t=DEFAULTS["roi_t"], seed=0, subtract_baseline=True):
    """The five benchmark estimators on the same map and ROI. Returns {name: (c, (lo, hi), ok)}."""
    U = np.asarray(U, float)
    if subtract_baseline and np.any(t < 0):
        U = U - np.median(U[:, t < 0], axis=1, keepdims=True)
    rng = np.random.default_rng(seed)
    return {
        "Peak-TOF": cmp.peak_tof(U, z, t, roi_z, roi_t),
        "RANSAC-TOF": cmp.ransac_tof(U, z, t, roi_z, roi_t, rng),
        "Radon-TOF": cmp.radon_tof(U, z, t, roi_z, roi_t),
        "XCorr-TOF": cmp.xcorr_tof(U, z, t, roi_z, roi_t),
        "Phase-50Hz": cmp.phase_velocity(U, z, t, roi_z, roi_t),
    }


# noise models of the simulation study (experiment.NOISE)
NOISE_MODELS = {
    "N1_white": dict(sigma_z=0.0, sigma_t=0.0, depth_ratio=1.0),
    "N2_white_hetero": dict(sigma_z=0.0, sigma_t=0.0, depth_ratio=3.0),
    "N3_corr_hetero": dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0),
    "N4_corr_hetero_outliers": dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0, spike_frac=0.002,
                                    spike_amp=(2.0, 5.0), bad_frames=2, bad_frame_sd=0.5),
    "N5_oscillatory": dict(sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0, period_t=10.0),
}


def simulate_map(c=2.0, snr_db=15.0, noise="N3_corr_hetero", seed=0, z=None, t=None,
                 roi_z=DEFAULTS["roi_z"], roi_t=DEFAULTS["roi_t"], return_oracle=False):
    """Plane-wave map u = s(t - z/c) plus separable noise at the given ROI SNR (as in experiment.run_one).
    Returns U, z, t (and the oracle noise covariance (Cz, Ct) if return_oracle)."""
    if z is None or t is None:
        z, t = fw.export_grid()
    u = fw.plane_elastic(z, t, c)
    nm = fw.NoiseModel(z, t, **NOISE_MODELS[noise])
    zm = (z >= roi_z[0]) & (z <= roi_z[1])
    tmk = (t >= roi_t[0]) & (t <= roi_t[1])
    peak = float(np.abs(u[np.ix_(zm, tmk)]).max())
    level = fw.level_for_snr(peak, nm.s_shape[zm], snr_db)
    rng = np.random.default_rng(seed)
    U = u + nm.sample(rng, level, peak)
    if return_oracle:
        return U, z, t, nm.oracle_cov(level)
    return U, z, t
