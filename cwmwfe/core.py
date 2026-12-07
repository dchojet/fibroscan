"""
CW-MWFE: covariance-weighted multi-scale weak-form GMM estimation of shear-wave speed
from a depth-time displacement map U[z_i, t_j].

Model (1-D, locally homogeneous, elastic):   u_tt - p u_zz = 0,  p = c_s^2
Weak form with compact-support test function phi_m (phi, grad phi vanish on support boundary):
    B_m - p A_m = 0,   A_m = int u phi_m,zz ,  B_m = int u phi_m,tt

Test functions are separable: phi_m(z,t) = psi((z-z_m)/hz) psi((t-t_m)/ht), psi(s)=(1-s^2)^3.
With a separable noise covariance Cov(E_ik, E_jl) = Cz[i,j] Ct[k,l], every moment covariance
block factorises into products of small 1-D Gram matrices (Kronecker-structured propagation).
"""
from __future__ import annotations

import numpy as np
from dataclasses import dataclass
from scipy.linalg import cho_factor, cho_solve, solve_triangular, toeplitz, cholesky
from scipy.optimize import minimize_scalar


# ----------------------------------------------------------------------------- test functions
Q_DEFAULT = 6  # psi = (1-s^2)^q is C^(q-1); q=3 (C^2) gives large quadrature bias on coarse grids


def bump(s: np.ndarray, d: int, q: int = Q_DEFAULT) -> np.ndarray:
    """psi(s)=(1-s^2)^q on |s|<1 and its derivatives:
    psi' = -2q s (1-s^2)^(q-1);  psi'' = -2q(1-s^2)^(q-1) + 4q(q-1) s^2 (1-s^2)^(q-2);
    psi''' = 12q(q-1) s (1-s^2)^(q-2) - 8q(q-1)(q-2) s^3 (1-s^2)^(q-3)."""
    s = np.asarray(s, float)
    out = np.zeros_like(s)
    m = np.abs(s) < 1.0
    x = s[m]
    y = 1.0 - x * x
    if d == 0:
        out[m] = y ** q
    elif d == 1:
        out[m] = -2 * q * x * y ** (q - 1)
    elif d == 2:
        out[m] = -2 * q * y ** (q - 1) + 4 * q * (q - 1) * x * x * y ** (q - 2)
    elif d == 3:
        out[m] = 12 * q * (q - 1) * x * y ** (q - 2) - 8 * q * (q - 1) * (q - 2) * x ** 3 * y ** (q - 3)
    else:
        raise ValueError(d)
    return out


def trapezoid_weights(x: np.ndarray) -> np.ndarray:
    w = np.zeros_like(x, dtype=float)
    dx = np.diff(x)
    w[:-1] += dx / 2
    w[1:] += dx / 2
    return w


def support_centers(lo: float, hi: float, h: float, step_frac: float) -> np.ndarray:
    """Centres c with [c-h, c+h] inside [lo, hi], spaced step_frac*h, grid centred in the window."""
    first, last = lo + h, hi - h
    if last < first - 1e-12:
        return np.empty(0)
    step = step_frac * h
    n = int(np.floor((last - first) / step + 1e-9)) + 1
    c = first + step * np.arange(n)
    return c + 0.5 * ((last - first) - (c[-1] - first))


@dataclass
class Bank:
    Pz: dict          # derivative order d -> Nz x Kz matrix  psi^(d)((z-zc)/hz)/hz^d * w_z
    Pt: dict          # derivative order d -> Nt x Kt matrix
    iz: np.ndarray    # moment -> z-function index
    it: np.ndarray    # moment -> t-function index
    hz: np.ndarray
    ht: np.ndarray
    zc: np.ndarray
    tc: np.ndarray

    @property
    def M(self) -> int:
        return self.iz.size

    def subset(self, mask: np.ndarray) -> "Bank":
        return Bank(self.Pz, self.Pt, self.iz[mask], self.it[mask], self.hz, self.ht, self.zc, self.tc)


def _fun_bank(x, roi, h_list, step_frac, q, shift=0):
    """P[d] holds the d-th derivative of the 1-D test function chi = psi^(shift) (times quadrature weights)."""
    w = trapezoid_weights(x)
    P = {0: [], 1: [], 2: []}
    H, C = [], []
    for h in h_list:
        for c in support_centers(roi[0], roi[1], h, step_frac):
            s = (x - c) / h
            for d in (0, 1, 2):
                P[d].append(bump(s, d + shift, q) / h ** (d + shift) * w)
            H.append(h)
            C.append(c)
    return {d: np.array(v).T for d, v in P.items()}, np.array(H), np.array(C)


def build_bank(z, t, roi_z, roi_t, hz_list, ht_list, step_frac=1.0, q=Q_DEFAULT, pairs=None,
               time_shift=0) -> Bank:
    """
    Separable test-function bank phi = psi((z-zc)/hz) * chi((t-tc)/ht).
    time_shift=0 (default) uses chi = psi. time_shift=1 uses chi = psi' (zero time-integral), which
    annihilates displacement components constant in time but amplifies noise by a further 1/ht
    (design stage: higher RMSE), so offsets are instead removed by documented baseline subtraction.
    All (z, t) function combinations are used unless `pairs` (list of (hz, ht)) restricts them.
    """
    Pz, HZ, ZC = _fun_bank(z, roi_z, hz_list, step_frac, q)
    Pt, HT, TC = _fun_bank(t, roi_t, ht_list, step_frac, q, shift=time_shift)
    iz, it = np.meshgrid(np.arange(HZ.size), np.arange(HT.size), indexing="ij")
    iz, it = iz.ravel(), it.ravel()
    if pairs is not None:
        keep = np.zeros(iz.size, bool)
        for a, b in pairs:
            keep |= np.isclose(HZ[iz], a) & np.isclose(HT[it], b)
        iz, it = iz[keep], it[keep]
    return Bank(Pz, Pt, iz, it, HZ, HT, ZC, TC)


# Weak forms:  g = B - theta * A
#  'wave2' : u_tt - p u_zz = 0      ->  A = int u phi_zz, B = int u phi_tt, theta = p = c^2
#  'wave1' : u_t + c u_z = 0        ->  A = int u phi_z,  B = int u phi_t,  theta = -c
FORMS = {"wave2": ((2, 0), (0, 2)), "wave1": ((1, 0), (0, 1))}


def moments(U: np.ndarray, bank: Bank, form: str = "wave2"):
    (azd, atd), (bzd, btd) = FORMS[form]
    A = (bank.Pz[azd].T @ U @ bank.Pt[atd])[bank.iz, bank.it]
    B = (bank.Pz[bzd].T @ U @ bank.Pt[btd])[bank.iz, bank.it]
    return A, B


# ----------------------------------------------------------------------------- covariance
@dataclass
class MomentCov:
    S_AA: np.ndarray  # Cov(A, A)
    S_BB: np.ndarray  # Cov(B, B)
    S_AB: np.ndarray  # Cov(A, B)  (entry m,n = Cov(A_m, B_n))

    def __post_init__(self):
        self.S_X = self.S_AB + self.S_AB.T          # symmetric cross term
        self._buf = np.empty_like(self.S_AA)

    def g(self, p: float) -> np.ndarray:
        """Cov(g(p)), g = B - pA."""
        return self.S_BB - p * self.S_X + p * p * self.S_AA

    def g_shrunk(self, p: float, lam: float, out=None) -> np.ndarray:
        """Shrunk Cov(g(p)) = (1-lam) Cov g + lam diag(Cov g), built in place (memory-bandwidth bound)."""
        out = self._buf if out is None else out
        np.multiply(self.S_AA, p * p, out=out)
        out -= p * self.S_X
        out += self.S_BB
        d = out.diagonal().copy()
        out *= (1.0 - lam)
        out[np.diag_indices_from(out)] = d
        return out

    def ga(self, p: float) -> np.ndarray:
        """E[g a^T] = Cov(B,A) - p Cov(A,A)."""
        return self.S_AB.T - p * self.S_AA

    def subset(self, mask) -> "MomentCov":
        ix = np.ix_(mask, mask)
        return MomentCov(self.S_AA[ix], self.S_BB[ix], self.S_AB[ix])


def propagate_cov(bank: Bank, Cz: np.ndarray, Ct: np.ndarray, form: str = "wave2") -> MomentCov:
    """Exact moment covariance for separable displacement-noise covariance Cz (x) Ct:
    Cov(X_m, Y_n) = (Pz_X' Cz Pz_Y)[mz, nz] * (Pt_X' Ct Pt_Y)[mt, nt]."""
    (azd, atd), (bzd, btd) = FORMS[form]
    Pz, Pt = bank.Pz, bank.Pt
    I, J = np.ix_(bank.iz, bank.iz), np.ix_(bank.it, bank.it)
    CzA, CzB = Cz @ Pz[azd], Cz @ Pz[bzd]
    CtA, CtB = Ct @ Pt[atd], Ct @ Pt[btd]
    S_AA = (Pz[azd].T @ CzA)[I] * (Pt[atd].T @ CtA)[J]
    S_BB = (Pz[bzd].T @ CzB)[I] * (Pt[btd].T @ CtB)[J]
    S_AB = (Pz[azd].T @ CzB)[I] * (Pt[atd].T @ CtB)[J]
    return MomentCov(S_AA, S_BB, S_AB)


def shrink(S: np.ndarray, lam: float) -> np.ndarray:
    """Shrink the correlation matrix toward identity keeping the variances:
    D^1/2 [(1-lam) R + lam I] D^1/2  ==  (1-lam) S + lam diag(S)."""
    out = (1.0 - lam) * S
    out[np.diag_indices_from(out)] = np.diag(S)
    return out


def _nearest_psd_toeplitz(r: np.ndarray, n: int) -> np.ndarray:
    col = np.zeros(n)
    col[: min(n, r.size)] = r[: min(n, r.size)]
    R = toeplitz(col)
    w, V = np.linalg.eigh(R)
    w = np.clip(w, 1e-6 * w.max(), None)
    R = (V * w) @ V.T
    d = np.sqrt(np.diag(R))
    return R / np.outer(d, d)


def _flat_top(L):
    k = np.arange(L + 1)
    w = np.ones(L + 1)
    h = L / 2
    m = k > h
    w[m] = 0.5 * (1 + np.cos(np.pi * (k[m] - h) / (L + 1 - h)))
    return w


def estimate_noise_cov(Ub: np.ndarray, Nt: int, max_lag_t: int = 40, max_lag_z: int = 20,
                       model: str = "separable"):
    """
    Offset-free estimate of a separable noise covariance (Cz, Ct) from a pre-excitation block Ub
    (Nz x Nb). No centring is used (centring a short, strongly correlated record removes variance).
      * depth-wise scale s_i from the long-lag difference D = U(t+K) - U(t), K = Nb/2:
        Var(D_i) = 2 s_i^2 (1 - rho_t(K)) ~ 2 s_i^2; robust (MAD) and smoothed across depth;
      * temporal / depth correlations from robust (median-based) variograms
        rho(k) = 1 - gamma(k), gamma(k) = 0.5 (1.4826 med|x_{.+k} - x_.|)^2 on standardised data
        (depth variogram on D, so static per-depth offsets cancel).
    model='separable'     : Matern correlation models fitted to those variograms (default; smooth and
                            well conditioned, which matters because Cov(g) is inverted in dimension M);
    model='nonparametric' : tapered empirical correlations (flat-top lag window, PSD projection);
    model='white'         : depth-wise variances only (independence assumption).
    """
    Nz, Nb = Ub.shape
    K = Nb // 2
    D = Ub[:, K:] - Ub[:, :-K]
    # depth variance profile: winsorised mean square of D (unbiased for Gaussian noise; few effective
    # samples per depth, so smooth in the variance domain, not log domain, to avoid Jensen bias)
    sg = 1.4826 * np.median(np.abs(D)) / np.sqrt(2.0)
    v = 0.5 * np.mean(np.minimum(D * D, (5 * np.sqrt(2.0) * sg) ** 2), axis=1)
    zi = np.linspace(-1, 1, Nz)
    v = np.polyval(np.polyfit(zi, v, 2), zi)
    s = np.sqrt(np.clip(v, 1e-3 * v.max(), None))
    if model == "white":
        return np.diag(s ** 2), np.eye(Nt)

    def gamma(diff):
        return 0.5 * (1.4826 * np.median(np.abs(diff))) ** 2

    Xs = Ub / s[:, None]
    Lt = min(max_lag_t, Nb - 2)
    rt = np.array([1.0] + [1 - gamma(Xs[:, k:] - Xs[:, : Nb - k]) for k in range(1, Lt + 1)])
    Ds = D / (np.sqrt(2.0) * s[:, None])
    Lz = min(max_lag_z, Nz - 2)
    rz = np.array([1.0] + [1 - gamma(Ds[k:, :] - Ds[: Nz - k, :]) for k in range(1, Lz + 1)])
    if model == "nonparametric":
        rt *= _flat_top(Lt)
        rz *= _flat_top(Lz)
        Rz = _nearest_psd_toeplitz(rz, Nz)
        Rt = _nearest_psd_toeplitz(rt, Nt)
    else:  # 'separable' (default): Matern family fitted to the empirical correlations
        Rz = toeplitz(matern_fit(rz)(np.arange(Nz)))
        Rt = toeplitz(matern_fit(rt)(np.arange(Nt)))
    return (s[:, None] * Rz * s[None, :]), Rt


MATERN_NU = (0.5, 1.5, 2.5, np.inf)


def matern(d, ell, nu):
    x = np.abs(d) / ell
    if nu == 0.5:
        return np.exp(-x)
    if nu == 1.5:
        return (1 + np.sqrt(3) * x) * np.exp(-np.sqrt(3) * x)
    if nu == 2.5:
        return (1 + np.sqrt(5) * x + 5 * x * x / 3) * np.exp(-np.sqrt(5) * x)
    return np.exp(-0.5 * x * x)


def matern_fit(r):
    """Least-squares fit of a Matern correlation (nu in {1/2, 3/2, 5/2, inf}, range ell in samples)
    to empirical correlations r[0..L]; returns the fitted correlation function of lag."""
    k = np.arange(r.size, dtype=float)
    best = (np.inf, None)
    for nu in MATERN_NU:
        for ell in np.exp(np.linspace(np.log(0.05), np.log(60.0), 160)):
            err = np.sum((matern(k[1:], ell, nu) - r[1:]) ** 2)
            if err < best[0]:
                best = (err, (ell, nu))
    ell, nu = best[1]
    return lambda d, ell=ell, nu=nu: matern(d, ell, nu)


# ----------------------------------------------------------------------------- estimators
@dataclass
class Est:
    p: float                 # theta: p = c^2 for 'wave2', theta = -c for 'wave1'
    var_p: float = np.nan
    ok: bool = True
    form: str = "wave2"

    @property
    def c(self) -> float:
        if not np.isfinite(self.p):
            return np.nan
        if self.form == "wave1":
            return float(-self.p)
        return float(np.sqrt(self.p)) if self.p > 0 else np.nan

    def ci_c(self, z=1.959964):
        if not np.isfinite(self.var_p) or not np.isfinite(self.p) or self.var_p < 0:
            return (np.nan, np.nan)
        se = np.sqrt(self.var_p)
        if self.form == "wave1":
            return float(-self.p - z * se), float(-self.p + z * se)
        if self.p <= 0:
            return (np.nan, np.nan)
        lo, hi = max(self.p - z * se, 1e-12), self.p + z * se
        return float(np.sqrt(lo)), float(np.sqrt(hi))


def _weight(Sg: np.ndarray, lam: float, kind: str) -> np.ndarray:
    if kind == "identity":
        return np.eye(Sg.shape[0])
    if kind == "diag":
        return np.diag(1.0 / np.diag(Sg))
    cf = cho_factor(shrink(Sg, lam), lower=True, overwrite_a=True, check_finite=False)
    return cho_solve(cf, np.eye(Sg.shape[0]), overwrite_b=True, check_finite=False)


def _ratio(A, B, W, cov: MomentCov | None, bc: bool):
    WA = W @ A
    num = WA @ B
    den = WA @ A
    if bc:
        num -= np.sum(W * cov.S_AB)        # E[a'Wb] = sum_ij W_ij Cov(A_i, B_j)
        den -= np.sum(W * cov.S_AA)        # E[a'Wa]
    return num, den


def gmm(A, B, cov: MomentCov, p0: float, kind="full", lam=0.02, bc=True, n_iter=3,
        bounds=(0.25, 36.0), want_var=True) -> Est:
    """
    Iterated GMM with weighting W = inv(shrunk Cov g(p_k)).
    bc=True subtracts the expected noise-noise products (errors-in-variables / many-moment bias):
        p = (A'WB - tr(W Cov(B,A))) / (A'WA - tr(W Cov(A,A)))
    Note: for symmetric W, tr(W Cov(B,A)) = sum_ij W_ij Cov(A_i,B_j) = sum(W * S_AB).
    """
    p = float(np.clip(p0, *bounds))
    W = None
    for _ in range(n_iter if kind != "identity" else 1):
        W = _weight(cov.g(p), lam, kind)
        num, den = _ratio(A, B, W, cov, bc)
        if den <= 0 or not np.isfinite(num / den):
            return Est(np.nan, np.nan, False)
        p_new = num / den
        ok = bounds[0] < p_new < bounds[1]
        p_new = float(np.clip(p_new, *bounds))
        if abs(p_new - p) < 1e-6 * abs(p):
            p = p_new
            break
        p = p_new
    if kind != "identity":
        W = _weight(cov.g(p), lam, kind)
        num, den = _ratio(A, B, W, cov, bc)
        p_fin = num / den
        ok = bool(np.isfinite(p_fin) and den > 0 and bounds[0] < p_fin < bounds[1])
        p = float(np.clip(p_fin, *bounds)) if np.isfinite(p_fin) else np.nan
    else:
        ok = bool(bounds[0] < p < bounds[1])
    var = np.nan
    if want_var and np.isfinite(p):
        var = gmm_variance(A, W, cov, p, den, many_moment=bc)
    return Est(p, var, ok)


def gmm_variance(A, W, cov: MomentCov, p, den, many_moment=True) -> float:
    """
    Var(p_hat) for p_hat = (A'Wg_noise - tr(W S_ga))/den + p.
    Var(numerator) = A0'W Sg W A0 + Var(a'Wg), with A0'W Sg W A0 = A'W Sg W A - tr(W Sg W S_AA) and
    Var(a'Wg) = tr(W S_AA W Sg) + tr(W S_ga W S_ga) (Gaussian); the two trace terms cancel, giving
    Var(p_hat) = [A'W Sg W A + tr(W S_ga W S_ga)] / den^2.
    many_moment=False gives the conventional sandwich (A'W Sg W A)/den^2.
    """
    Sg = cov.g(p)
    WA = W @ A
    sig = WA @ Sg @ WA
    if many_moment:
        # -tr(W Sg W S_AA) (bias of the quadratic form A'(.)A) and +tr(W S_AA W Sg) (part of Var a'Wg)
        # cancel exactly for symmetric W, Sg, S_AA; the remaining many-moment term is tr(W S_ga W S_ga)
        WSga = W @ cov.ga(p)
        sig += np.sum(WSga * WSga.T)
    return float(sig / den ** 2) if den > 0 else np.nan


def gmm_naive_var(A, cov: MomentCov, p) -> float:
    """Independence-assumption variance 1/(A' D^-1 A) with D = diag Cov g(p)."""
    d = np.diag(cov.g(p))
    return float(1.0 / np.sum(A * A / d))


def cue_objective(A, B, cov: MomentCov, lam=0.02, kind="full", loss="quad", kappa=1.345):
    """
    Continuous-updating GMM objective Q(theta) = g' inv(Cov g(theta)) g,  g = B - theta A.
    kind='diag' ignores moment correlations (independence assumption).
    loss='huber' replaces the quadratic form by sum_m rho_kappa(r_m), r = L(theta)^-1 g.
    """
    dAA, dBB, dX = np.diag(cov.S_AA), np.diag(cov.S_BB), np.diag(cov.S_X)

    def Q(th):
        g = B - th * A
        if kind == "diag":
            r = g / np.sqrt(dBB - th * dX + th * th * dAA)
        else:
            try:
                L = cholesky(cov.g_shrunk(th, lam), lower=True, overwrite_a=True, check_finite=False)
            except np.linalg.LinAlgError:
                return np.inf
            r = solve_triangular(L, g, lower=True, check_finite=False)
        if loss == "quad":
            return float(r @ r)
        a = np.abs(r)
        return float(np.sum(np.where(a <= kappa, a * a, 2 * kappa * a - kappa * kappa)))
    return Q


def gmm_cue(A, B, cov: MomentCov, grid, lam=0.02, kind="full", loss="quad", kappa=1.345,
            want_var=True, q_interval=False, form="wave2") -> Est:
    """
    CUE estimate: global grid scan over `grid` (theta values spanning the admissible speed range,
    so no pilot estimate is needed), then bounded Brent refinement between the neighbours of the
    best grid point. Variance: many-moment sandwich (gmm_variance) at theta_hat.
    q_interval=True additionally returns the distance-type 95% interval {Q(th)-Q(th_hat) <= 3.84}.
    """
    Q = cue_objective(A, B, cov, lam, kind, loss, kappa)
    grid = np.sort(np.asarray(grid, float))
    qs = np.array([Q(th) for th in grid])
    k = int(np.argmin(qs))
    lo, hi = grid[max(k - 1, 0)], grid[min(k + 1, grid.size - 1)]
    r = minimize_scalar(Q, bounds=(lo, hi), method="bounded", options={"xatol": 1e-6 * (abs(lo) + abs(hi))})
    th = float(r.x)
    ok = 0 < k < grid.size - 1
    var = np.nan
    if want_var:
        W = _weight(cov.g(th), lam, "full" if kind == "full" else "diag")
        num, den = _ratio(A, B, W, cov, True)
        var = gmm_variance(A, W, cov, th, den, True)
    est = Est(th, var, ok, form)
    est.q_ci = (np.nan, np.nan)
    if q_interval:
        from scipy.optimize import brentq
        q0 = float(r.fun)
        f = lambda x: Q(x) - q0 - 3.841459
        ends = []
        for side in (-1, 1):
            step = 0.02 * abs(th)
            x_in, x_out = th, th + side * step
            while f(x_out) < 0 and abs(x_out - th) < 0.9 * abs(th):
                x_in, x_out = x_out, x_out + side * step
                step *= 1.6
            ends.append(brentq(f, *sorted((x_in, x_out))) if f(x_out) >= 0 else np.nan)
        est.q_ci = tuple(sorted(ends))
    return est


def gmm_huber(A, B, cov: MomentCov, p0, lam=0.02, kappa=1.345, n_iter=50,
              bounds=(0.25, 36.0)) -> Est:
    """
    Huber IRLS on whitened residuals r = L^-1 (B - pA), L L' = shrunk Cov g(p0),
    with the same errors-in-variables correction applied to the weighted normal equations.
    """
    p = float(np.clip(p0, *bounds))
    Sl = shrink(cov.g(p), lam)
    L = np.linalg.cholesky(Sl)
    Li = solve_triangular(L, np.eye(L.shape[0]), lower=True)
    a, b = Li @ A, Li @ B
    tAA = np.sum((Li @ cov.S_AA) * Li, axis=1)        # diag(Li S_AA Li')
    tBA = np.sum((Li @ cov.S_AB.T) * Li, axis=1)      # diag(Li Cov(B,A) Li')
    w = np.ones_like(a)
    for _ in range(n_iter):
        r = b - p * a
        sc = 1.4826 * np.median(np.abs(r - np.median(r)))
        sc = max(sc, 1e-12)
        w = np.minimum(1.0, kappa * sc / np.maximum(np.abs(r), 1e-300))
        num = np.sum(w * a * b) - np.sum(w * tBA)
        den = np.sum(w * a * a) - np.sum(w * tAA)
        if den <= 0:
            return Est(np.nan, np.nan, False)
        p_new = float(np.clip(num / den, *bounds))
        if abs(p_new - p) < 1e-7 * abs(p):
            p = p_new
            break
        p = p_new
    return Est(p, np.nan, bool(bounds[0] < p < bounds[1]))
