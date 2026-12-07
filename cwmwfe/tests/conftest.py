import os
import sys

# Allow running the tests from a source checkout without installation.
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
if ROOT not in sys.path:
    sys.path.insert(0, ROOT)

import numpy as np  # noqa: E402
import pytest  # noqa: E402


@pytest.fixture(scope="session")
def grid():
    import forward as fw
    return fw.export_grid()


@pytest.fixture(scope="session")
def bank(grid):
    import cwmwfe
    z, t = grid
    return cwmwfe.make_bank(z, t)


@pytest.fixture
def rng():
    return np.random.default_rng(20261203)
