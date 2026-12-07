"""Kronecker covariance propagation vs a brute-force dense covariance on a small grid."""
import numpy as np
import pytest
from scipy.linalg import toeplitz

import core


def _small_problem(rng):
    z = np.arange(0.0, 10.0 + 1e-9, 0.5)          # 21 depths
    t = np.arange(-2.0, 12.0 + 1e-9, 0.5)         # 29 times
    bank = core.build_bank(z, t, (1.0, 9.0), (0.0, 12.0), (2.0, 3.0), (2.0, 3.0), step_frac=1.0)
    s = 1.0 + rng.random(z.size)                  # heteroscedastic, correlated depth noise
    Cz = s[:, None] * toeplitz(np.exp(-np.arange(z.size) / 2.0)) * s[None, :]
    Ct = toeplitz(core.matern(np.arange(t.size), 3.0, 1.5))
    return z, t, bank, Cz, Ct


def _dense_operator(bank, dz, dt):
    """Rows: vec (row-major) of the separable test-function weights of each moment."""
    return np.stack([np.outer(bank.Pz[dz][:, i], bank.Pt[dt][:, j]).ravel() for i, j in zip(bank.iz, bank.it)])


@pytest.mark.parametrize("form", ["wave1", "wave2"])
def test_kronecker_equals_dense(rng, form):
    z, t, bank, Cz, Ct = _small_problem(rng)
    assert bank.M > 20
    C = np.kron(Cz, Ct)                           # Cov(vec E) for row-major vec
    (azd, atd), (bzd, btd) = core.FORMS[form]
    LA, LB = _dense_operator(bank, azd, atd), _dense_operator(bank, bzd, btd)
    cov = core.propagate_cov(bank, Cz, Ct, form)
    for S, ref in ((cov.S_AA, LA @ C @ LA.T), (cov.S_BB, LB @ C @ LB.T), (cov.S_AB, LA @ C @ LB.T)):
        assert np.allclose(S, ref, rtol=1e-10, atol=1e-12 * np.abs(ref).max())


def test_kronecker_matches_monte_carlo(rng):
    z, t, bank, Cz, Ct = _small_problem(rng)
    cov = core.propagate_cov(bank, Cz, Ct, "wave1")
    Lz, Lt = np.linalg.cholesky(Cz), np.linalg.cholesky(Ct)
    R = 3000
    A = np.empty((R, bank.M))
    for r in range(R):
        E = Lz @ rng.standard_normal((z.size, t.size)) @ Lt.T
        A[r] = core.moments(E, bank, "wave1")[0]
    ratio = np.var(A, axis=0) / np.diag(cov.S_AA)
    assert abs(np.median(ratio) - 1) < 0.05      # MC s.e. of one variance ratio ~ sqrt(2/R) = 0.026


def test_residual_covariance_algebra(rng):
    z, t, bank, Cz, Ct = _small_problem(rng)
    cov = core.propagate_cov(bank, Cz, Ct, "wave1")
    p, lam = -1.7, 0.1
    Sg = cov.g(p)
    assert np.allclose(Sg, Sg.T)
    assert np.linalg.eigvalsh(Sg).min() > -1e-10 * np.abs(Sg).max()
    assert np.allclose(cov.g_shrunk(p, lam, out=np.empty_like(Sg)), core.shrink(Sg, lam))
    assert np.allclose(cov.ga(p), cov.S_AB.T - p * cov.S_AA)


@pytest.mark.parametrize("model", ["separable", "nonparametric", "white"])
def test_noise_covariance_estimate_is_valid(grid, rng, model):
    import forward as fw
    z, t = grid
    nm = fw.NoiseModel(z, t, sigma_z=2.0, sigma_t=4.0, depth_ratio=3.0)
    E = nm.sample(rng, 1.0, 1.0)
    Cz, Ct = core.estimate_noise_cov(E[:, t < 0], t.size, model=model)
    assert Cz.shape == (z.size, z.size) and Ct.shape == (t.size, t.size)
    assert np.allclose(Cz, Cz.T) and np.allclose(Ct, Ct.T)
    assert np.linalg.eigvalsh(Cz).min() > -1e-8 * np.abs(Cz).max()
    assert np.linalg.eigvalsh(Ct).min() > -1e-8
