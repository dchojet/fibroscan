"""Exactness on noise-free analytic plane waves u = s(t - z/c)."""
import numpy as np
import pytest

import core
import cwmwfe
import forward as fw

SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0, 5.0)


@pytest.mark.parametrize("form", ["wave1", "wave2"])
@pytest.mark.parametrize("c", SPEEDS)
def test_noise_free_least_squares_ratio(grid, bank, form, c):
    z, t = grid
    A, B = core.moments(fw.plane_elastic(z, t, c), bank, form)
    th = (A @ B) / (A @ A)
    c_hat = -th if form == "wave1" else np.sqrt(th)
    assert abs(c_hat / c - 1) < 1e-3          # quadrature error only (q = 6)


@pytest.mark.parametrize("c", (1.0, 2.0, 4.0))
def test_noise_free_cue_white_weight(grid, bank, c):
    """The CUE objective vanishes at the true parameter for exact data, so any positive-definite
    covariance model gives the same minimiser (up to quadrature error)."""
    z, t = grid
    A, B = core.moments(fw.plane_elastic(z, t, c), bank, "wave1")
    cov = core.propagate_cov(bank, np.eye(z.size), np.eye(t.size), "wave1")
    grid_th = -cwmwfe.pipeline.speed_grid()
    est = core.gmm_cue(A, B, cov, grid_th, lam=0.1, want_var=False, form="wave1")
    assert est.ok
    assert abs(est.c / c - 1) < 1e-3


def test_bump_derivatives_match_finite_differences():
    s = np.linspace(-0.95, 0.95, 401)
    h = 1e-6
    for d in (0, 1, 2):
        fd = (core.bump(s + h, d) - core.bump(s - h, d)) / (2 * h)
        assert np.allclose(fd, core.bump(s, d + 1), atol=1e-5)


def test_bump_compact_support():
    s = np.array([-1.5, -1.0, 1.0, 2.0])
    for d in range(4):
        assert np.all(core.bump(s, d) == 0.0)
