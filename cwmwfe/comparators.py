"""
Benchmark shear-wave speed estimators operating on the same depth-time map and ROI.
  - Peak-TOF  : per-depth time of maximum displacement (parabolic sub-sample) + OLS of t on z
  - RANSAC-TOF: same arrival times, RANSAC line fit then OLS on inliers (Fischler & Bolles 1981)
  - Radon-TOF : maximise the displacement sum along straight trajectories t = t0 + (z - z0)/c
                (Radon-sum time-of-flight; Rouze et al. 2010)
Speeds in mm/ms (= m/s).
"""
from __future__ import annotations

import numpy as np

C_BOUNDS = (0.5, 6.0)


def _roi_idx(x, lo, hi):
    return np.where((x >= lo - 1e-9) & (x <= hi + 1e-9))[0]


def arrival_times(U, z, t, roi_z, roi_t):
    zi, ti = _roi_idx(z, *roi_z), _roi_idx(t, *roi_t)
    sub = U[np.ix_(zi, ti)]
    j = np.argmax(sub, axis=1)
    jj = np.clip(j, 1, ti.size - 2)
    y0, y1, y2 = sub[np.arange(zi.size), jj - 1], sub[np.arange(zi.size), jj], sub[np.arange(zi.size), jj + 1]
    denom = y0 - 2 * y1 + y2
    delta = np.where(np.abs(denom) > 1e-300, 0.5 * (y0 - y2) / denom, 0.0)
    delta = np.clip(delta, -0.5, 0.5)
    dt = t[1] - t[0]
    return z[zi], t[ti[jj]] + delta * dt


def _ols(zs, ta):
    X = np.column_stack([np.ones_like(zs), zs])
    beta, res, *_ = np.linalg.lstsq(X, ta, rcond=None)
    n = zs.size
    r = ta - X @ beta
    s2 = r @ r / max(n - 2, 1)
    cov = s2 * np.linalg.inv(X.T @ X)
    return beta, np.sqrt(cov[1, 1])


def _slope_to_speed(slope, se, z=1.959964):
    if not np.isfinite(slope) or slope <= 0:
        return np.nan, (np.nan, np.nan), False
    c = 1.0 / slope
    lo_s, hi_s = slope - z * se, slope + z * se
    ci = (1.0 / hi_s, 1.0 / lo_s if lo_s > 0 else np.inf)
    ok = C_BOUNDS[0] < c < C_BOUNDS[1]
    return float(np.clip(c, *C_BOUNDS)), ci, ok


def peak_tof(U, z, t, roi_z, roi_t):
    zs, ta = arrival_times(U, z, t, roi_z, roi_t)
    (b0, s), se = _ols(zs, ta)
    return _slope_to_speed(s, se)


def ransac_tof(U, z, t, roi_z, roi_t, rng, thr=1.5, n_iter=300):
    zs, ta = arrival_times(U, z, t, roi_z, roi_t)
    n = zs.size
    best = None
    best_n = -1
    i1 = rng.integers(0, n, n_iter)
    i2 = rng.integers(0, n, n_iter)
    for a, b in zip(i1, i2):
        if zs[a] == zs[b]:
            continue
        s = (ta[b] - ta[a]) / (zs[b] - zs[a])
        if not (1 / C_BOUNDS[1] < s < 1 / C_BOUNDS[0]):
            continue
        inl = np.abs(ta - (ta[a] + s * (zs - zs[a]))) < thr
        k = inl.sum()
        if k > best_n:
            best_n, best = k, inl
    if best is None or best_n < 5:
        return np.nan, (np.nan, np.nan), False
    (b0, s), se = _ols(zs[best], ta[best])
    return _slope_to_speed(s, se)


def xcorr_tof(U, z, t, roi_z, roi_t):
    """Cross-correlation TOF: delay of each depth trace relative to the trace at the ROI-centre depth
    (normalised cross-correlation over the ROI time window, lag restricted to admissible speeds,
    parabolic sub-sample interpolation), then OLS of delay on depth."""
    zi, ti = _roi_idx(z, *roi_z), _roi_idx(t, *roi_t)
    sub = U[np.ix_(zi, ti)]
    sub = sub - sub.mean(axis=1, keepdims=True)
    zr, dt = z[zi], t[1] - t[0]
    k0 = zi.size // 2
    n = 2 * ti.size
    F = np.fft.rfft(sub, n, axis=1)
    xc = np.fft.irfft(F * np.conj(F[k0])[None, :], n, axis=1)          # xc[k, L] = sum u_k(t+L) u_0(t)
    xc = np.concatenate([xc[:, -(ti.size - 1):], xc[:, :ti.size]], axis=1)  # lags -(N-1)..(N-1)
    lags = np.arange(-(ti.size - 1), ti.size)
    norm = np.sqrt((sub ** 2).sum(1) * (sub[k0] ** 2).sum()) + 1e-300
    xc = xc / norm[:, None]
    dz = zr - zr[k0]
    lo = np.minimum(dz / C_BOUNDS[0], dz / C_BOUNDS[1]) / dt - 2
    hi = np.maximum(dz / C_BOUNDS[0], dz / C_BOUNDS[1]) / dt + 2
    allowed = (lags[None, :] >= lo[:, None]) & (lags[None, :] <= hi[:, None])
    j = np.argmax(np.where(allowed, xc, -np.inf), axis=1)
    jj = np.clip(j, 1, lags.size - 2)
    r = np.arange(zi.size)
    y0, y1, y2 = xc[r, jj - 1], xc[r, jj], xc[r, jj + 1]
    den = y0 - 2 * y1 + y2
    delta = np.clip(np.where(np.abs(den) > 1e-300, 0.5 * (y0 - y2) / den, 0.0), -0.5, 0.5)
    delay = (lags[jj] + delta) * dt
    (b0, s), se = _ols(zr, delay)
    return _slope_to_speed(s, se)


def phase_velocity(U, z, t, roi_z, roi_t, f0=0.05):
    """Phase-gradient estimator at the excitation frequency f0 (kHz; 0.05 = 50 Hz): phase of the
    temporal Fourier coefficient at f0 at each depth, unwrapped along depth, OLS slope
    d(phase)/dz = -2*pi*f0/c (cf. shear-wave spectroscopy, Deffieux et al. 2009)."""
    zi, ti = _roi_idx(z, *roi_z), _roi_idx(t, *roi_t)
    sub = U[np.ix_(zi, ti)]
    X = sub @ np.exp(-2j * np.pi * f0 * t[ti])
    ph = np.unwrap(np.angle(X))
    (b0, s), se = _ols(z[zi], ph)
    # speed c = -2*pi*f0 / slope; convert to the "slowness" convention used by _slope_to_speed
    k = 2 * np.pi * f0
    return _slope_to_speed(-s / k, se / k)


def radon_tof(U, z, t, roi_z, roi_t, c_grid=None):
    zi, ti = _roi_idx(z, *roi_z), _roi_idx(t, *roi_t)
    zr = z[zi]
    sub = U[zi]  # keep full time axis for interpolation
    dt = t[1] - t[0]

    def score(cs, t0s):
        # trajectories t = t0 + (z - z0)/c, linear interpolation on the time axis
        T = t0s[None, :, None] + (zr - zr[0])[None, None, :] / cs[:, None, None]
        f = (T - t[0]) / dt
        i0 = np.clip(np.floor(f).astype(int), 0, t.size - 2)
        w = np.clip(f - i0, 0, 1)
        zidx = np.arange(zr.size)[None, None, :]
        val = (1 - w) * sub[zidx, i0] + w * sub[zidx, i0 + 1]
        val = np.where((T >= roi_t[0]) & (T <= roi_t[1]), val, 0.0)
        return val.sum(axis=2)

    if c_grid is None:
        c_grid = np.exp(np.linspace(np.log(C_BOUNDS[0]), np.log(C_BOUNDS[1]), 160))
    t0_grid = np.arange(roi_t[0], roi_t[1] * 0.75, dt * 2)
    S = score(c_grid, t0_grid)
    k, l = np.unravel_index(np.argmax(S), S.shape)
    # local refinement
    c_f = np.linspace(c_grid[max(k - 1, 0)], c_grid[min(k + 1, c_grid.size - 1)], 41)
    t_f = np.linspace(t0_grid[l] - 2 * dt, t0_grid[l] + 2 * dt, 21)
    S2 = score(c_f, t_f)
    k2, _ = np.unravel_index(np.argmax(S2), S2.shape)
    c = float(c_f[k2])
    return c, (np.nan, np.nan), C_BOUNDS[0] * 1.01 < c < C_BOUNDS[1] * 0.99
