"""Packaging: the cwmwfe namespace aliases the root modules and the defaults equal the frozen protocol."""
import json
import os

import numpy as np


def test_module_aliases_are_identical_objects():
    import comparators
    import core
    import forward
    import cwmwfe
    assert cwmwfe.core is core
    assert cwmwfe.forward is forward
    assert cwmwfe.comparators is comparators
    assert cwmwfe.build_bank is core.build_bank


def test_defaults_match_frozen_parameters():
    import cwmwfe
    fn = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "results", "frozen_params.json")
    fp = json.load(open(fn))
    d = cwmwfe.DEFAULTS
    assert d["q"] == fp["q"]
    assert list(d["hz"]) == fp["hz_mm"] and list(d["ht"]) == fp["ht_ms"]
    assert d["step_frac"] == fp["step_frac"]
    assert d["lam"] == fp["lambda"]["wave1"] == fp["lambda"]["wave2"]
    assert d["n_grid"] == 20 and tuple(d["c_bounds"]) == (0.5, 6.0)


def test_frozen_bank_size(bank):
    # 15 depth x 51 time functions -> M = 765 moments (results/verification.json)
    assert (bank.hz.size, bank.ht.size, bank.M) == (15, 51, 765)
    assert np.all(np.isfinite(bank.Pz[2])) and np.all(np.isfinite(bank.Pt[2]))
