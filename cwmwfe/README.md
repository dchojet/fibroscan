# CW-MWFE — code and data for the manuscript

Covariance-weighted multi-scale weak-form (continuous-updating GMM) estimation of shear-wave speed
from transient-elastography depth–time displacement maps.

## Layout

| File | Purpose |
|---|---|
| `core.py` | Test-function bank, weak-form moments (1st/2nd order), Kronecker covariance propagation, Matérn/variogram noise-covariance estimation, GMM / CUE / Huber-CUE estimators and variances |
| `forward.py` | Independent forward models (analytic plane/spherical, FDTD Kelvin–Voigt and layered), noise models N1–N5 |
| `comparators.py` | Peak-TOF, RANSAC-TOF, Radon-sum TOF |
| `verify.py` | Implementation verification → `results/verification.json` |
| `design_study.py` | Design stage on training seeds (weak-form order, bank design, estimator) |
| `experiment.py` | Frozen-protocol Monte Carlo (`python experiment.py main`) → `results/mc_raw.jsonl` |
| `analysis.py` | Summary statistics, paired bootstrap, figures → `results/summary.json`, `figures/` |
| `extra.py` | Post-hoc additions: XCorr-TOF and 50-Hz phase-gradient comparators on the same 1800 maps (noise regenerated from the stored seeds) and experiment E5 at 5 m/s → `results/extra_raw.jsonl`, `results/e5_raw.jsonl` (merged by `analysis.py`) |
| `sensitivity.py`, `sens_analysis.py` | Post-hoc sensitivity analysis E4 (one setting changed at a time on the E1 maps) → `results/sens_raw.jsonl`, `results/sens_summary.json` |
| `manuscript/` | Builds the Word manuscript from the results: `python manuscript/build.py` (PMB format, Harvard references) or `python manuscript/build.py numbered` (numbered references + highlights) |
| `results/frozen_params.json` | Parameters frozen before the test run |

## Reproduce

```
python -m venv .venv && .venv\Scripts\pip install numpy scipy matplotlib python-docx
.venv\Scripts\python verify.py
set NPROC=12 & set REPS=30 & .venv\Scripts\python experiment.py main
.venv\Scripts\python extra.py
.venv\Scripts\python analysis.py
set REPS=30 & .venv\Scripts\python sensitivity.py
.venv\Scripts\python sens_analysis.py
.venv\Scripts\python manuscript\build.py
```

Seeds: training seeds 10^7 + k (λ tuning) and 2·10^7 + k (design stage), plus 500–1000 (diagnostics); test seeds
10^6 + k (k < 3600); E5 3·10^6+; P4 benchmark 5·10^6+. Test conditions
use repetitions 0–29 of a 60-repetition seed plan (same seeds if REPS is increased).

## Companion papers (`papers/`, output in `../Scopus_papers/`)

| Paper | Build | Content |
|---|---|---|
| P1 methods (PMB) | `manuscript/figs_extra.py`, `manuscript/build.py [numbered]` | Main study (v5 adds notation/estimator tables, pipeline, coverage-by-noise and sensitivity figures) |
| P2 data article (Data in Brief) | `papers/p2_data/export.py`, `figs.py`, `build.py` | Exports the 1890 P1 test maps + ground truth + all estimator outputs to `papers/p2_data/dataset/` (≈440 MB) with technical validation |
| P3 software (SoftwareX) | `papers/p3_software/` | Packaging, tests, runtime benchmarks, software paper |
| P4 benchmark (Ultrasonics) | `set REPS=50 & papers/p4_benchmark/bench.py`, `analyse.py`, `fig_examples.py`, `build.py` | New 7200 maps (seeds 5·10^6+), 24 conditions varying frequency, viscosity, frame rate, ROI, noise correlation |
| P5 review (UMB) | `papers/p5_review/` | Review of shear-wave speed estimators and uncertainty in transient elastography |

`papers/common.py` holds shared build helpers (front matter, numbered references, Elsevier declarations, Word→PDF).

Text-overlap check (run after any rebuild): `python papers/fetch_abstracts.py <dois.txt>` caches the abstracts of all
cited DOIs in `papers/_abstracts.json`; `python papers/overlap_check.py --json papers/overlap_report.json` reports
shared 8-grams between the five papers and shared 7-grams with the cited abstracts (references and declarations
excluded). This is a screening aid, not a replacement for the journal's iThenticate check.

## RF → elastic modulus: MATLAB toolbox and STM32 firmware (`rf_modulus/`)

Input is one acquisition of raw RF: 2048 samples × 160 or 120 A-lines (int16).
The output is the shear-wave speed c with a 95 % CI and E = 3ρc² (kPa).
`rf_modulus/SPEC.md` is the normative specification: algorithm, configuration, protocol, memory and tolerances.

| Path | Purpose |
|---|---|
| `rf_modulus/SPEC.md` | Algorithm, defaults, PC ↔ STM32 protocol (§4), memory (§5), port tolerances (§6) |
| `rf_modulus/python_ref/` | Normative reference `te_ref.py`; RF simulator, validation and calibration Monte Carlo; test-vector generation |
| `rf_modulus/testdata/` | RF test cases (n160_c2, n120_c2, n160_c1, n120_c4), intermediate arrays and `manifest.json` expected results |
| `rf_modulus/matlab/` | MATLAB/Octave toolbox `te_*` (see its README); `tests/run_tests.m`, `tests/mc_check.m`; `papers/P1…P5` scripts |
| `rf_modulus/c/core/` | Portable C99 library `te_core` (streams line by line; used by the host CLI and the firmware) |
| `rf_modulus/c/stm32/` | STM32H743 (NUCLEO-H743ZI2) application: UART protocol, DMA, DWT timing, linker fragment |
| `rf_modulus/c/host/` | `te_host.exe` (test harness and CLI) and `fw_sim.exe` (the firmware app on a host HAL) |
| `rf_modulus/c/tools/te_send.py` | PC side of the protocol: real board over the ST-LINK VCP (`--port`) or `fw_sim.exe` (`--emulate`) |
| `rf_modulus/c/docs/STM32_design.md` | Firmware design: architecture, memory map, timing budget, CubeMX/CubeIDE setup, ST-LINK flashing, validation |

Per-paper scripts (`rf_modulus/matlab/papers/`):
- P1 → `P1_methods_demo.m`;
- P2 → `P2_dataset_demo.m`;
- P3 → `P3_software_demo.m`, which includes the STM32 protocol through the emulator;
- P4 → `P4_benchmark_demo.m`;
- P5 → `P5_review_tutorial.m`.

`tests/run_papers.m` runs all five.

```
:: MATLAB / Octave
cd rf_modulus\matlab\tests & octave-cli --eval "run_tests"         (180 checks)
:: C host harness against testdata (needs: pip install ziglang)
powershell rf_modulus\c\host\build_host.ps1 -Test                    (440 checks)
:: firmware protocol without a board
python rf_modulus\c\tools\te_send.py rf_modulus\testdata\rf_n160_c2.bin --nl 160 --emulate rf_modulus\c\build\fw_sim.exe --check rf_modulus\testdata
:: real board (flash with STM32CubeIDE via ST-LINK first; needs: pip install pyserial)
python rf_modulus\c\tools\te_send.py acq.bin --nl 160 --port COM5 --fs 20 --f0 3.5 --prf 2 --n-pre 20
```

Notes:
- **Device values are assumptions.** The defaults fs 20 MHz, f0 3.5 MHz, PRF 2 kHz, n_pre 20, z0 0 and c 1.54 mm/µs are placeholders. Set them from the scanner before using any result.
- **Validation status.**
  - All results so far come from simulation.
  - Nothing has run on real hardware yet.
  - All MCU timings are estimates (`STM32_design.md` §5).
- **Development PC.** On this i9-13900K (BIOS 2.3.0, microcode 0x11E), long runs can crash at random. Run them on the E-cores, e.g. `start "" /b /wait /affinity FFFF0000 <exe> <args>` from a `.bat` file. The real fix is a BIOS/microcode update (SPEC.md, machine note).

## Applying to FT100 data

`core.moments(U, bank, "wave1")` expects `U` as an Nz × Nt array of physical displacements on calibrated
depth (mm) and time (ms) axes, with a pre-excitation segment (t < 0) for `core.estimate_noise_cov`.
The export grid in `forward.export_grid()` is an assumption and must be replaced by the confirmed FT100
specification.
