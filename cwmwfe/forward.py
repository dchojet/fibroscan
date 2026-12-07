"""
Forward models for synthetic transient-elastography depth-time displacement maps.
All are independent of the weak-form estimator (analytic solutions or a fine-grid FDTD solver
resampled onto the export grid), so the inversion never sees its own discretisation.

Units: depth mm, time ms, speed mm/ms (= m/s), kinematic viscosity mm^2/ms (= 1e-3 m^2/s).
"""
from __future__ import annotations

import numpy as np

F_SOURCE = 0.050  # kHz (50 Hz)


def source(tau: np.ndarray, f=F_SOURCE) -> np.ndarray:
    """Single-period sinusoidal vibrator displacement (VCTE-like), zero outside [0, 1/f]."""
    tau = np.asarray(tau, float)
    return np.where((tau >= 0) & (tau <= 1.0 / f), np.sin(2 * np.pi * f * tau), 0.0)


# ---------------------------------------------------------------- export grid (assumed; replace with FT100 spec)
def export_grid(dz=0.5, z_range=(20.0, 70.0), fs_khz=6.0, t_range=(-10.0, 90.0)):
    z = np.arange(z_range[0], z_range[1] + 1e-9, dz)
    dt = 1.0 / fs_khz
    t = np.arange(t_range[0], t_range[1] + 1e-9, dt)
    return z, t


# ---------------------------------------------------------------- analytic models
def plane_elastic(z, t, c):
    """Exact d'Alembert solution u = s(t - z/c)."""
    return source(t[None, :] - z[:, None] / c)


def spherical_elastic(z, t, c, d=10.0):
    """Exact outgoing spherical wave u = s(t - r/c) * r_ref / r, r = z + d (geometric spreading)."""
    r = z[:, None] + d
    return source(t[None, :] - r / c) * (25.0 + d) / r


# ---------------------------------------------------------------- FDTD (viscoelastic / layered)
def fdtd_1d(z_out, t_out, c_of_z, eta=0.0, L=420.0, dz=0.1, sub=None):
    """
    u_tt = d/dz( c^2(z) du/dz ) + d/dz( eta du_t/dz ),  u(0,t) = s(t),  u(L,t)=0 (L far enough
    that the end reflection never reaches the export window). Kelvin-Voigt viscosity eta.
    Second-order centred differences; explicit leapfrog for elastic part, backward difference
    for the viscous time derivative. Returns u sampled on (z_out, t_out) by linear interpolation.
    """
    zg = np.arange(0.0, L + 1e-9, dz)
    c2 = c_of_z(zg) ** 2
    c2h = 0.5 * (c2[1:] + c2[:-1])          # at half nodes
    dt_out = t_out[1] - t_out[0]
    cmax = np.sqrt(c2.max())
    dt_cfl = 0.5 * dz / cmax
    dt_visc = 0.2 * dz * dz / eta if eta > 0 else np.inf
    dt_lim = min(dt_cfl, dt_visc)
    if sub is None:
        sub = int(np.ceil(dt_out / dt_lim))
    dt = dt_out / sub
    n_out = t_out.size
    # integrate from t=0; output times < 0 are zero
    u_prev = np.zeros_like(zg)
    u = np.zeros_like(zg)
    out = np.zeros((z_out.size, n_out))
    k0 = int(np.searchsorted(t_out, -1e-9))
    t_now = 0.0
    j = k0
    if abs(t_out[j]) < 1e-9:      # u(z, 0) = 0 already stored
        j += 1
    assert np.allclose(np.diff(t_out[j:]), dt_out) and abs(t_out[j] - dt_out) < 1e-6, \
        "export time grid must contain t=0 and be uniform"
    r = (dt / dz) ** 2
    rv = eta * dt / dz ** 2
    while j < n_out:
        for _ in range(sub):
            flux = c2h * np.diff(u)
            lap = np.zeros_like(u)
            lap[1:-1] = flux[1:] - flux[:-1]
            vflux = np.diff(u - u_prev)
            vis = np.zeros_like(u)
            vis[1:-1] = vflux[1:] - vflux[:-1]
            u_next = 2 * u - u_prev + r * lap + rv * vis
            t_now += dt
            u_next[0] = source(np.array([t_now]))[0]
            u_next[-1] = 0.0
            u_prev, u = u, u_next
        if t_now + 1e-9 >= t_out[j]:
            out[:, j] = np.interp(z_out, zg, u)
            j += 1
    return out


def kv_phase_velocity(c0, eta, f=F_SOURCE):
    """Phase velocity of u_tt = c0^2 u_zz + eta u_zzt at frequency f: k = w / sqrt(c0^2 + i w eta)."""
    w = 2 * np.pi * f
    k = w / np.sqrt(c0 ** 2 + 1j * w * eta)
    return w / k.real


def layered_reference_speed(c1, c2, z_if, roi):
    """Travel-time-averaged (effective) speed across the ROI for a two-layer medium."""
    L1 = max(0.0, min(z_if, roi[1]) - roi[0])
    L2 = max(0.0, roi[1] - max(z_if, roi[0]))
    return (L1 + L2) / (L1 / c1 + L2 / c2)


# ---------------------------------------------------------------- noise
def gaussian_filter_matrix(n, sigma, period=None):
    """Row-normalised (unit output variance for white input) Gaussian smoothing matrix; with `period`
    (samples) the kernel is cosine-modulated, giving a band-pass noise with an oscillatory
    autocorrelation that lies outside the Matern family used by the estimator."""
    if sigma <= 0:
        return np.eye(n)
    i = np.arange(n)
    d = i[:, None] - i[None, :]
    F = np.exp(-0.5 * (d / sigma) ** 2)
    if period:
        F = F * np.cos(2 * np.pi * d / period)
    F /= np.sqrt(np.sum(F * F, axis=1, keepdims=True))
    return F


def depth_profile(z, ratio):
    """Noise s.d. rising exponentially with depth, ratio = s(z_max)/s(z_min) over the map."""
    x = (z - z.min()) / (z.max() - z.min())
    return np.exp(np.log(ratio) * x)


class NoiseModel:
    """
    Separable Gaussian noise E = diag(s) Fz W Ft^T with W white; exact covariance
    Cz = diag(s) Fz Fz^T diag(s),  Ct = Ft Ft^T.  Optional impulsive outliers and corrupted frames.
    """

    def __init__(self, z, t, sigma_z=0.0, sigma_t=0.0, depth_ratio=1.0,
                 spike_frac=0.0, spike_amp=(2.0, 5.0), bad_frames=0, bad_frame_sd=1.0, period_t=None):
        self.Fz = gaussian_filter_matrix(z.size, sigma_z)
        self.Ft = gaussian_filter_matrix(t.size, sigma_t, period_t)
        self.s_shape = depth_profile(z, depth_ratio)
        self.spike_frac, self.spike_amp = spike_frac, spike_amp
        self.bad_frames, self.bad_frame_sd = bad_frames, bad_frame_sd
        self.z, self.t = z, t

    def oracle_cov(self, level):
        s = level * self.s_shape
        Cz = (s[:, None] * (self.Fz @ self.Fz.T) * s[None, :])
        Ct = self.Ft @ self.Ft.T
        return Cz, Ct

    def sample(self, rng, level, peak):
        Wn = rng.standard_normal((self.z.size, self.t.size))
        E = (level * self.s_shape)[:, None] * (self.Fz @ Wn @ self.Ft.T)
        if self.spike_frac > 0:
            m = rng.random(E.shape) < self.spike_frac
            amp = rng.uniform(*self.spike_amp, size=m.sum()) * peak
            E[m] += amp * rng.choice([-1.0, 1.0], size=m.sum())
        if self.bad_frames > 0:
            cols = rng.choice(np.where(self.t >= 0)[0], size=self.bad_frames, replace=False)
            E[:, cols] += self.bad_frame_sd * peak * rng.standard_normal((self.z.size, cols.size))
        return E


def level_for_snr(u_roi_peak, s_shape_roi, snr_db):
    """Noise scale so that 20log10(peak|u| / rms noise s.d. over ROI) = snr_db."""
    rms_shape = np.sqrt(np.mean(s_shape_roi ** 2))
    return u_roi_peak / (10 ** (snr_db / 20)) / rms_shape
