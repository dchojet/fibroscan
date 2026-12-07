"""Benchmark estimators on noise-free plane-wave maps, 1-5 m/s."""
import numpy as np
import pytest

import cwmwfe
import forward as fw

SPEEDS = (1.0, 1.5, 2.0, 3.0, 4.0, 5.0)
TOL = {"Peak-TOF": 1e-3, "RANSAC-TOF": 1e-3, "XCorr-TOF": 1e-3, "Phase-50Hz": 1e-3,
       "Radon-TOF": 5e-3}        # Radon: speed-grid resolution of the local refinement


@pytest.mark.parametrize("c", SPEEDS)
def test_comparators_noise_free(grid, c):
    z, t = grid
    out = cwmwfe.run_comparators(fw.plane_elastic(z, t, c), z, t)
    assert set(out) == set(TOL)
    for name, (c_hat, ci, ok) in out.items():
        assert ok, name
        assert abs(c_hat / c - 1) < TOL[name], (name, c_hat)


def test_comparators_bounded_on_pure_noise(grid, rng):
    z, t = grid
    U = rng.standard_normal((z.size, t.size))
    for name, (c_hat, ci, ok) in cwmwfe.run_comparators(U, z, t).items():
        assert np.isnan(c_hat) or 0.5 <= c_hat <= 6.0, name
