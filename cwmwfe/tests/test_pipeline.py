"""High-level pipeline and confidence-interval sanity."""
import numpy as np
import pytest

import cwmwfe


def test_estimate_speed_noisy_map(bank):
    U, z, t = cwmwfe.simulate_map(c=2.0, snr_db=20, noise="N3_corr_hetero", seed=7)
    r = cwmwfe.estimate_speed(U, z, t, bank=bank)
    assert r.ok and r.M == 765
    assert abs(r.c - 2.0) < 0.15
    assert r.ci[0] < r.c < r.ci[1] and r.q_ci[0] < r.c < r.q_ci[1]
    assert set(r.timings_ms) == {"bank", "noise_cov", "moments", "propagate", "cue_total"}
    # the CUE objective is minimal at the estimate
    Q = r.objective
    assert Q(r.theta) <= min(Q(r.theta * 1.02), Q(r.theta * 0.98))


def test_simulate_map_is_reproducible():
    U1, _, _ = cwmwfe.simulate_map(seed=3)
    U2, _, _ = cwmwfe.simulate_map(seed=3)
    U3, _, _ = cwmwfe.simulate_map(seed=4)
    assert np.array_equal(U1, U2) and not np.array_equal(U1, U3)


def test_missing_baseline_raises():
    U, z, t = cwmwfe.simulate_map(seed=1)
    keep = t >= 0
    with pytest.raises(ValueError):
        cwmwfe.estimate_speed(U[:, keep], z, t[keep])


@pytest.mark.slow
def test_ci_coverage_sanity(bank):
    """12 independent maps (white noise N1, 20 dB, c = 2 m/s): nominal 95 % intervals should cover the
    true speed in most maps. P(Binomial(12, 0.95) <= 9) = 0.02, so >= 10 hits are required. This is a
    sanity check of the interval machinery, not a coverage study (see the companion methods paper)."""
    hits_s = hits_q = 0
    n = 12
    for s in range(n):
        U, z, t = cwmwfe.simulate_map(c=2.0, snr_db=20, noise="N1_white", seed=900 + s)
        r = cwmwfe.estimate_speed(U, z, t, bank=bank)
        assert np.isfinite(r.ci).all() and np.isfinite(r.q_ci).all()
        assert r.ci[1] - r.ci[0] > 0 and r.q_ci[1] - r.q_ci[0] > 0
        hits_s += r.ci[0] <= 2.0 <= r.ci[1]
        hits_q += r.q_ci[0] <= 2.0 <= r.q_ci[1]
    assert hits_s >= 10 and hits_q >= 10, (hits_s, hits_q)
