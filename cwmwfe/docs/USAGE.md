# CW-MWFE usage

CW-MWFE estimates the shear-wave speed (m/s) and a per-map 95 % confidence interval from one
transient-elastography depth–time displacement map. It integrates the map against a multi-scale bank of
compactly supported test functions (weak-form moments of the first- or second-order wave equation),
propagates a separable noise covariance estimated from the pre-excitation baseline through the moments
using its Kronecker structure, and solves by continuous-updating GMM (CUE) with a many-moment sandwich
variance. Five comparators (Peak-, RANSAC-, Radon-sum and cross-correlation time-of-flight; 50 Hz phase
gradient) operate on the same map and region of interest (ROI).

## Installation

```
python -m venv .venv
.venv\Scripts\python -m pip install -e .            # numpy, scipy
.venv\Scripts\python -m pip install -e .[test,plot]  # + pytest, matplotlib
```

Python ≥ 3.10. Tested with Python 3.12.10, NumPy 2.5.5, SciPy 1.18.1, Matplotlib 3.11.2 and pytest on Windows 11 (see the software paper
for the exact versions used in the benchmarks).

### Repository layout and the `cwmwfe` package

The implementation lives in three modules at the repository root, which the published experiment scripts
import directly (`import core`); they are kept there so that `python experiment.py`, `extra.py`,
`verify.py`, `analysis.py` and `sensitivity.py` reproduce the companion paper unchanged.

| Module | Content |
|---|---|
| `core.py` | test-function bank, weak-form moments, Kronecker covariance propagation, noise-covariance estimation (Matérn / non-parametric / white), GMM, CUE, Huber-CUE, variances |
| `forward.py` | analytic plane/spherical waves, FDTD Kelvin–Voigt and layered solvers, noise models |
| `comparators.py` | Peak-TOF, RANSAC-TOF, Radon-TOF, XCorr-TOF, 50 Hz phase gradient |

The installable package `cwmwfe/` is a thin public namespace:

* `cwmwfe.core`, `cwmwfe.forward`, `cwmwfe.comparators` are **aliases** of the root modules
  (`cwmwfe.core is core`), so objects are shared with the scripts;
* `cwmwfe.pipeline` adds the high-level API below; its defaults equal the frozen protocol in
  `results/frozen_params.json` (a test enforces this).

Without installation, scripts in the repository root can `import cwmwfe` directly; the package adds the
repository root to `sys.path` when needed.

## High-level API

```python
import cwmwfe

U, z, t = cwmwfe.simulate_map(c=2.0, snr_db=15, noise="N3_corr_hetero", seed=2026)   # or your own data
r = cwmwfe.estimate_speed(U, z, t, form="wave1")     # W1-CUE, frozen settings
print(r.c, r.ci, r.q_ci, r.ok, r.M, r.timings_ms)
for name, (c, ci, ok) in cwmwfe.run_comparators(U, z, t).items():
    print(name, c, ci, ok)
```

`estimate_speed(U, z, t, form="wave1", bank=None, lam=0.1, cov_model="separable", q_interval=True,
baseline_mask=None, noise_cov=None, **bank_kw)` returns a `SpeedResult` with

* `c` – speed (m/s); `ci` – 95 % sandwich interval; `q_ci` – 95 % distance-type (profile) interval;
* `ok` – `False` if the CUE minimum lies at the edge of the admissible range (0.5–6 m/s);
* `theta`, `var_theta`, `M`, `timings_ms` (per stage), `objective` (the CUE objective Q(θ); θ = −c for W1,
  θ = c² for W2).

Input requirements:

* `U` is an `Nz × Nt` array of **physical displacements** (or a quantity linear in them) on calibrated depth
  `z` (mm) and time `t` (ms) axes; not a colour-coded rendering;
* samples with `t < 0` form the pre-excitation baseline used for offset removal and noise-covariance
  estimation (the frozen protocol uses 10 ms); alternatively pass `noise_cov=(Cz, Ct)`;
* the default ROI is 25–65 mm × 0–90 ms (`cwmwfe.DEFAULTS`); change it with `roi_z=`, `roi_t=` and keep all
  test-function supports inside the data.

Reuse the test-function bank for maps on the same grid: `bank = cwmwfe.make_bank(z, t)` then
`estimate_speed(U, z, t, bank=bank)`.

## Low-level API (core)

```python
import core   # or: from cwmwfe import core
bank = core.build_bank(z, t, roi_z, roi_t, hz_list, ht_list, step_frac=1.0, q=6)
A, B = core.moments(U, bank, "wave1")                     # weak-form moments, g(θ) = B − θA
Cz, Ct = core.estimate_noise_cov(U[:, t < 0], t.size)     # separable Matérn noise covariance
cov = core.propagate_cov(bank, Cz, Ct, "wave1")           # exact moment covariance (Kronecker)
est = core.gmm_cue(A, B, cov, grid_theta, lam=0.1, q_interval=True, form="wave1")
est.c, est.ci_c(), est.q_ci
```

Other estimators: `core.gmm` (identity / two-step / iterated GMM), `core.gmm_huber`, `core.gmm_cue(...,
kind="diag")` (independence assumption), `core.gmm_cue(..., loss="huber")`.

## Tests, example, benchmarks

```
.venv\Scripts\python -m pytest                 # all 43 tests (about 12 s on the benchmark machine)
.venv\Scripts\python -m pytest -m "not slow"   # skip the Monte Carlo interval check
.venv\Scripts\python examples\quickstart.py    # one map: W1-CUE + comparators, saves quickstart.png
.venv\Scripts\python papers\p3_software\bench.py   # runtime / memory benchmarks (≤ 8 BLAS threads)
```

Computational cost is dominated by the CUE solve, which evaluates a Cholesky factorisation of the
`M × M` shrunk moment covariance per objective evaluation; it is independent of the map size for a fixed
bank. Set `OPENBLAS_NUM_THREADS` to control BLAS threading.

## Reproducing the companion methods paper

See `README.md` (`verify.py`, `experiment.py main`, `extra.py`, `analysis.py`, `sensitivity.py`).

## Limitations

* One effective speed per ROI under a locally homogeneous, one-dimensional propagation model; no geometric
  spreading, attenuation or dispersion in the model.
* The noise model is separable (depth × time); the Matérn family may not describe oscillatory noise.
* The export grid in `forward.export_grid()` is an assumption, not a confirmed device specification.
* No validation on device-exported or phantom data is included in this release.
