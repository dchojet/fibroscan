"""CW-MWFE: covariance-weighted multi-scale weak-form estimation of shear-wave speed from
transient-elastography depth-time displacement maps.

Public API
----------
Low level (aliases of the repository-root modules, ``cwmwfe.core is core``):
    cwmwfe.core         test-function bank, weak-form moments, Kronecker covariance propagation,
                        noise-covariance estimation, GMM / CUE / Huber estimators and variances
    cwmwfe.forward      analytic and FDTD forward models, noise models N1-N5
    cwmwfe.comparators  Peak-, RANSAC-, Radon-, XCorr-TOF and 50 Hz phase-gradient estimators
High level (cwmwfe.pipeline):
    estimate_speed, run_comparators, simulate_map, make_bank, DEFAULTS
"""
__version__ = "0.1.0"

from cwmwfe import comparators, core, forward  # noqa: F401  (module aliases)
from cwmwfe.core import (Bank, Est, MomentCov, build_bank, cue_objective, estimate_noise_cov,  # noqa: F401
                         gmm, gmm_cue, gmm_huber, gmm_variance, moments, propagate_cov)
from cwmwfe.comparators import peak_tof, phase_velocity, radon_tof, ransac_tof, xcorr_tof  # noqa: F401
from cwmwfe.pipeline import (DEFAULTS, NOISE_MODELS, SpeedResult, estimate_speed, make_bank,  # noqa: F401
                             run_comparators, simulate_map)
