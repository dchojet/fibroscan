# FibroScan / transient elastography: shear-wave speed and elastic modulus estimation

| Path | Content |
|---|---|
| `cwmwfe/` | CW-MWFE code, results and figures; manuscript and companion-paper build scripts (see `cwmwfe/README.md`) |
| `cwmwfe/rf_modulus/` | RF (2048 × 160 / 120) → shear-wave speed → Young's modulus: specification, Python reference, MATLAB/Octave toolbox, C library and STM32H743 firmware (see `cwmwfe/README.md`, section "RF → elastic modulus") |
| `Scopus_papers/` | Built manuscripts P1–P5 and the journal shortlist |
| `sci/` | Concise SCI paper drafts |
| `*.docx` (top level) | Earlier manuscript versions |

The P2 dataset map files (`cwmwfe/papers/p2_data/dataset/maps_*.npz`, 442 MB) are not in the repository.
They exceed GitHub's file-size limit; regenerate them with `python cwmwfe/papers/p2_data/export.py`.

All results are from simulation. Acquisition parameters in `cwmwfe/rf_modulus` are assumptions
that must be set from the scanner before use.
