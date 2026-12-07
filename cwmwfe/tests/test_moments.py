"""Weak-form moments: linearity and agreement with a brute-force double sum."""
import numpy as np
import pytest

import core


@pytest.mark.parametrize("form", ["wave1", "wave2"])
def test_moment_linearity(grid, bank, rng, form):
    z, t = grid
    U, V = rng.standard_normal((2, z.size, t.size))
    a, b = 1.7, -0.3
    A1, B1 = core.moments(U, bank, form)
    A2, B2 = core.moments(V, bank, form)
    A, B = core.moments(a * U + b * V, bank, form)
    assert np.allclose(A, a * A1 + b * A2, rtol=1e-10, atol=1e-12 * np.abs(A).max())
    assert np.allclose(B, a * B1 + b * B2, rtol=1e-10, atol=1e-12 * np.abs(B).max())


@pytest.mark.parametrize("form", ["wave1", "wave2"])
def test_moments_equal_brute_force_quadrature(grid, bank, rng, form):
    z, t = grid
    U = rng.standard_normal((z.size, t.size))
    A, B = core.moments(U, bank, form)
    (azd, atd), (bzd, btd) = core.FORMS[form]
    for m in rng.choice(bank.M, 25, replace=False):
        i, j = bank.iz[m], bank.it[m]
        a_m = np.sum(U * np.outer(bank.Pz[azd][:, i], bank.Pt[atd][:, j]))
        b_m = np.sum(U * np.outer(bank.Pz[bzd][:, i], bank.Pt[btd][:, j]))
        assert np.isclose(A[m], a_m, rtol=1e-10, atol=1e-12)
        assert np.isclose(B[m], b_m, rtol=1e-10, atol=1e-12)


def test_test_functions_inside_roi(grid, bank):
    z, t = grid
    roi_z, roi_t = (25.0, 65.0), (0.0, 90.0)
    assert np.all(bank.zc - bank.hz >= roi_z[0] - 1e-9) and np.all(bank.zc + bank.hz <= roi_z[1] + 1e-9)
    assert np.all(bank.tc - bank.ht >= roi_t[0] - 1e-9) and np.all(bank.tc + bank.ht <= roi_t[1] + 1e-9)
    # columns vanish outside the support
    outside = np.abs(z[:, None] - bank.zc[None, :]) >= bank.hz[None, :]
    assert np.all(bank.Pz[0][outside] == 0)
