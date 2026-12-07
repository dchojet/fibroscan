# RF → shear-wave speed → Young's modulus: MATLAB / Octave toolbox

MATLAB (R2019b+) and GNU Octave (11) port of the transient-elastography pipeline specified in
`../SPEC.md`, whose normative definition is the Python reference `../python_ref/te_ref.py`
(with `../../core.py` and `../../comparators.py`). It turns one RF acquisition of
**2048 × 160** or **2048 × 120** samples × A-lines into the shear-wave speed *c* (m/s) with a calibrated
95 % CI and the Young's modulus **E = 3ρc²** (kPa), and implements the PC side of the STM32 serial
protocol.

* Plain functions with a `te_` prefix (no package folder), helpers in `private/`.
* No toolboxes: only core MATLAB/Octave (`fminbnd`, `fft`, `chol`, `polyfit`, `toeplitz`, `interp1`, …).
  `serialport` (MATLAB R2019b+, or Octave's `instrument-control` package) is needed only to talk to the board.
* No string arrays, no `"..."` strings, no `arguments` blocks, no Octave-only syntax.
* Tested with Octave 11.3 (only Octave was available on the development machine; the code is written to
  the common MATLAB/Octave subset).

## Install

```matlab
addpath('<repo>/rf_modulus/matlab');          % that's all (savepath to make it permanent)
cd('<repo>/rf_modulus/matlab/tests'); run_tests % conformance tests vs the Python reference
```

## Quick start

```matlab
cfg = te_config('fs_mhz', 20, 'f0_mhz', 3.5, 'prf_khz', 2, 'n_pre', 20, 'z0_mm', 0);   % DEVICE values!

% 2048 x 160 acquisition (80 ms at 2 kHz), int16 line-major .bin (SPEC section 1) or .mat
rf  = te_read_rf('acq_160.bin', 2048, 160);
res = te_process(rf, cfg);
fprintf('c = %.3f m/s [%.3f, %.3f], E = %.2f kPa [%.2f, %.2f]\n', res.final.c, res.final.lo, ...
        res.final.hi, res.final.E, res.final.E_lo, res.final.E_hi);
te_plot_result(res, 'rf', rf, 'cfg', cfg);      % RF M-mode + strain map with the fitted wave line

% 2048 x 120 acquisition (60 ms): identical call; the time ROI becomes [0, 49.5] ms
res120 = te_process(te_read_rf('acq_120.bin', 2048, 120), cfg);

% examination: >= 10 acquisitions -> median E and IQR/median
for k = 1:10, R{k} = te_process(te_read_rf(sprintf('acq_%02d.bin', k), 2048), cfg); end
s = te_combine(R);   % s.E_median (kPa), s.IQR_over_M, s.reliable (n_valid >= 10 and IQR/M <= 0.30)

% the STM32 board (ST-LINK V3 virtual COM port)
r = te_stm32_send('COM5', rf, cfg);              % r.c, r.c_lo, r.c_hi, r.E, ..., r.crc_ok
```

## Configuration values that MUST come from the device

The defaults in `te_config` (SPEC section 2) are assumptions. Set at least:

| key | default | meaning | if it is wrong (measured on `testdata/rf_n160_c2`, true c = 2 m/s) |
|---|---|---|---|
| `fs_mhz` | 20.0 | RF sampling rate (MHz) | depth scale wrong: c ∝ fs_true/fs_cfg, **E ∝ (fs_true/fs_cfg)²** (fs +10 % → c −8.8 %, E −17 %); the ROI moves to other depths; IQ mixing at a wrong normalised frequency |
| `prf_khz` | 2.0 | A-line rate (kHz) | time scale wrong: c ∝ prf_cfg/prf_true, **E ∝ (prf_cfg/prf_true)²** (prf +10 % → c +9.9 %, E +21 %); t_end and the XCorr window check change |
| `n_pre` | 20 | lines before the push (t < 0) | the speed is almost unchanged (time offset only, ≤ 0.3 % here) but: too large → push lines enter the noise baseline (over-estimated noise, baseline median removes signal); too small → < 8 baseline lines switch the noise model to the white fallback, < 4 disable baseline subtraction; the time ROI [0, …] starts at the wrong line |
| `f0_mhz` | 3.5 | transducer centre frequency (MHz) | largely self-correcting (the displacement uses the measured local centre frequency fc): 3.0…5.0 MHz changed c by ≤ 0.2 %; large errors (> ~1.5 MHz) push the echo out of the 2 MHz IQ low-pass and break tracking |
| `z0_mm` | 0.0 | depth of RF sample 0 (mm) | depth offset: the ROI 25–65 mm samples other tissue (c changed 0.4–0.8 % for 5–10 mm here); if z_out + Loupas window leave the recorded range, `te_displacement` raises an error |
| `c_us` | 1.54 | speed of sound (mm/µs) | depth scale ∝ c_us → c roughly ∝ c_us (1.50 instead of 1.54 → −1.9 %) |

Algorithm settings (`dec`, `lpf_*`, `loupas_half_mm`, `strain_half_mm`, `z_out`, `roi_z`, `roi_t_max`,
`lam`, `q`, `jk_groups`, `rho`, `align_*`) are frozen by the specification; change them only deliberately.

### Test-function banks (`cfg.bank`)

| bank | hz (mm) × ht (ms) | M (160 / 120 lines) | use |
|---|---|---|---|
| `full` | (4, 7, 12) × (3, 6, 10) | 555 / 375 | PC / MATLAB default (paper P1 bank) |
| `mid` | (4, 7, 12) × (6, 10) | 225 / 150 | **recommended on the STM32** (what the board/emulator runs) |
| `compact` | (7, 12) × (6, 10) | 90 / 60 | STM32 fast option |

`te_process` also accepts `'both'` (full + compact), `'all'` (full, mid, compact) or a cell array; every
bank is then reported in `res.by_bank.<name>` and the final estimate is the first bank's.

## Units

depth mm · fast time µs · slow time ms · speed mm/ms = **m/s** · frequency MHz (RF) / kHz (A-line rate) ·
displacement mm · strain mm/mm · density kg/m³ · **E kPa** (E = 3·ρ·c²/1000).
Line *n* (1-based) is acquired at t = (n − 1 − n_pre)/prf; the push starts at t = 0.

## Outputs of `te_process`

| field | content |
|---|---|
| `final` | final estimate = W1-CUE: `c`, `lo`, `hi` (95 % delete-one-group jackknife CI over 5 depth groups, t₀.₉₇₅,J−1), `E`, `E_lo`, `E_hi` (kPa), `ok` (minimum not on the speed bounds 0.5/6 m/s), `se_jk`, `n_jk`, `c_jk`, `lo_noise`/`hi_noise` (noise-only many-moment sandwich CI), `noise` (noise model used), `fval` |
| `xcorr` | XCorr-TOF secondary estimate `c`, `lo`, `hi`, `E…`, `ok` (= in bounds **and** `window_ok`), `window_ok` (roi_z_max/c + 20 ms ≤ t_end) |
| `M`, `bank`, `roi_t`, `cue` | number of moments, bank, time ROI, CUE details (grid, objective values, function handle `Q`) |
| `map` | `z` (mm), `t` (ms), `u` (mm), `e` (strain), `probe` (rigid probe motion P, mm), `fbar`, `fc` (MHz), `n_base` |
| `timing` | `ms_rf_stage`, `ms_estimation` |

## Functions

| function | purpose |
|---|---|
| `te_config` | defaults (SPEC §2), name/value overrides |
| `te_read_rf` | int16 LE line-major `.bin` or `.mat` → Ns × Nl |
| `te_iq` | full-rate IQ: mix, Hann-windowed-sinc low-pass (no Signal Toolbox) |
| `te_align` | probe-motion tracking (constant-velocity prediction, λ/2 candidates, phase refinement) and Keys-cubic re-alignment |
| `te_displacement` | Loupas autocorrelator, `'ref'` (default) or `'incremental'` |
| `te_strain`, `te_strain_map` | LS strain; full RF → map chain incl. baseline removal |
| `te_time_axis` | slow-time axis |
| `te_bank`, `te_bump` | separable test-function bank (ψ = (1−s²)^q and derivatives) |
| `te_moments` | weak-form moments (`'wave1'`, `'wave2'`) |
| `te_noise_cov`, `te_matern` | separable noise covariance: Matérn fit to robust variograms (default), `'white'`, `'nonparametric'` |
| `te_propagate_cov` | exact Kronecker-structured moment covariance |
| `te_cue` | CUE: 20-point grid + `fminbnd`, many-moment sandwich variance (`kind` `'diag'`, `loss` `'huber'` options) |
| `te_xcorr_tof` | cross-correlation TOF |
| `te_estimate` | W1-CUE + jackknife CI + XCorr-TOF + E on a strain/displacement map |
| `te_process` | RF → result (one or several banks) |
| `te_combine` | median E, IQR, IQR/M over acquisitions |
| `te_compare_estimators` | Peak-TOF, RANSAC-TOF, Radon-TOF, XCorr-TOF, Phase-50Hz, W1-CUE |
| `te_wave_field` | forward models: plane, spherical, Kelvin–Voigt FDTD, layered FDTD (port of `forward.py`) |
| `te_simulate_rf` | RF simulator (port of `rf_sim.py`, models plane / spherical / kv) |
| `te_plot_result` | RF M-mode + strain map with fitted wave line and E |
| `te_stm32_send` | PC ↔ STM32 protocol (SPEC §4) over `serialport` or an I/O struct |
| `te_stm32_pack`, `te_stm32_unpack`, `te_crc16_ccitt`, `te_stm32_result` | protocol packets, CRC-16/CCITT-FALSE, board result record |
| `te_stm32_emulator` | MATLAB emulation of the board (loopback tests, P3 demo) |

Every function has a help header (`help te_estimate`).

### STM32 protocol notes (SPEC §4)

Header 36 B (`"TERF"`, u16 version 1, Ns, Nl, n_pre, f32 fs, f0, prf, z0, c_us, ρ) → ACK 0x06 / NAK 0x15;
Nl lines of Ns int16 LE, ACK after each; result `"TERS"` + 52-byte payload + CRC; optional `'D'` →
u16 Nz, u16 Nl, Nz·Nl f32 row-major. Interpretations where SPEC v1 is silent:
* the CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF, check "123456789" = 0x29B1) is sent as **u16 little-endian**;
* status bit2 "CI valid" = finite jackknife CI; bit3 "baseline present" = noise covariance estimated from
  ≥ 8 pre-push lines (otherwise the white fallback is used);
* the strain-map dump has no magic and no CRC;
* the bank is chosen by the firmware (not in the header); the returned `M` identifies it (225/150 = mid).

The packing/CRC and the complete exchange (including NAK and CRC-error paths) are unit-tested through the
board emulator (`tests/test_stm32_protocol.m`); real hardware could not be tested.

## Tests and results

```
cd rf_modulus/matlab/tests
run_tests            % sections 1-3, PASS/FAIL table   (run_tests('quick') = section 1 only)
mc_check             % Monte Carlo: 10 reps x 1, 2, 4 m/s x 160/120 lines
run_papers           % runs P1..P5 headless, figures -> papers/figures/*.png
```

`tests/extra_refs.mat` (options, comparators, forward models) is generated by
`tests/make_extra_refs.py` with the project venv; `testdata/` is used read-only.

### `run_tests` (Octave 11.3) — 180 / 180 PASS

Section 1 runs every case of `testdata/manifest.json` (n160_c2, n120_c2, n160_c1, n120_c4) end-to-end from
the `.bin` RF file; the table shows the maximum over the four cases (tolerances: SPEC §6; u, CI-of-noise,
c_jk and flags are additional checks).

| quantity | cases | max diff | tol | result |
|---|---|---|---|---|
| rf `.bin` == `.mat` (int16) | 4 | 0 | 0 | PASS |
| probe track P (mm) | 4 | 6.7e-16 | 1e-4 | PASS |
| fbar (MHz) | 4 | 1.8e-15 | 1e-6 | PASS |
| u / max\|u\| | 4 | 7.8e-14 | 1e-3 | PASS |
| e / max\|e\| | 4 | 5.1e-13 | 1e-3 | PASS |
| z, t axes | 4 | 0 | 1e-12 | PASS |
| Cz rel. Frobenius | 4 | 3.5e-14 | 1e-3 | PASS |
| Ct rel. Frobenius | 4 | 0 | 1e-3 | PASS |
| A_full / B_full rel. L2 (M = 555/375) | 4 | 3.6e-13 / 3.9e-14 | 1e-3 | PASS |
| A_mid / B_mid rel. L2 (M = 225/150) | 4 | 3.8e-13 / 3.3e-14 | 1e-3 | PASS |
| A_compact / B_compact rel. L2 (M = 90/60) | 4 | 2.5e-13 / 2.2e-14 | 1e-3 | PASS |
| full: W1-CUE c / CI ends / sandwich CI / c_jk (m/s) | 4 | 1.1e-13 / 1.9e-8 / 1.1e-13 / 3.0e-8 | 1e-3 / 5e-3 | PASS |
| full: E (rel) / XCorr c (m/s) / M + flags | 4 | 5.4e-14 / 9.8e-15 / 0 | 1e-3 / 1e-3 / 0 | PASS |
| mid: W1-CUE c / CI ends / sandwich CI / c_jk (m/s) | 4 | 1.3e-13 / 4.6e-8 / 1.3e-13 / 3.0e-8 | 1e-3 / 5e-3 | PASS |
| mid: E (rel) / XCorr c (m/s) / M + flags | 4 | 6.5e-14 / 9.8e-15 / 0 | 1e-3 / 1e-3 / 0 | PASS |
| compact: W1-CUE c / CI ends / sandwich CI / c_jk (m/s) | 4 | 3.5e-13 / 5.0e-6 / 3.5e-13 / 2.7e-6 | 1e-3 / 5e-3 | PASS |
| compact: E (rel) / XCorr c (m/s) / M + flags | 4 | 1.7e-13 / 9.8e-15 / 0 | 1e-3 / 1e-3 / 0 | PASS |

Section 2 (case n160_c2 and the P2 export grid, vs `tests/extra_refs.mat`):

| quantity | max diff | tol | result |
|---|---|---|---|
| `'incremental'` displacement u / strain e (rel. to max) | 7.4e-14 / 1.4e-13 | 1e-3 | PASS |
| noise `'white'`: Cz, Ct rel. Frobenius / W1-CUE c / sandwich se (rel) | 1.7e-14, 0 / 7.6e-15 / 7.8e-15 | 1e-3 | PASS |
| noise `'nonparametric'`: Cz, Ct / W1-CUE c / sandwich se (rel) | 2.2e-13, 1.3e-12 / 1.2e-13 / 6.1e-13 | 1e-3 | PASS |
| `'separable'` sandwich se (rel) | 2.0e-15 | 1e-3 | PASS |
| CUE `kind='diag'` / `loss='huber'` c | 6.1e-14 / 2.9e-8 | 1e-3 | PASS |
| Peak-TOF c, CI ends, ok | 1.1e-14, 1.2e-14, 0 | 1e-3, 5e-3, 0 | PASS |
| Phase-50Hz c, CI ends, ok | 2.2e-15, 3.6e-15, 0 | 1e-3, 5e-3, 0 | PASS |
| Radon-TOF c, ok | 0, 0 | 1e-3, 0 | PASS |
| XCorr-TOF c, CI ends, ok | 8.9e-16, 1.8e-15, 0 | 1e-3, 5e-3, 0 | PASS |
| forward fields plane / spherical / Kelvin–Voigt FDTD / layered FDTD (max abs) | 0 / 2.2e-16 / 0 / 0 | 1e-6 | PASS |

Section 3 (STM32 protocol):

| check | max diff | tol | result |
|---|---|---|---|
| CRC-16/CCITT-FALSE("123456789") = 0x29B1, CRC(empty) = 0xFFFF | 0 | 0 | PASS |
| header 36 B byte layout and round trip | 0 | 0 | PASS |
| result 58 B round trip (float32 exact), CRC detects a 1-bit error, CRC = u16 LE | 0 | 0 | PASS |
| strain-map dump row-major float32 | 0 | 0 | PASS |
| loopback (te_stm32_send ↔ emulator, mid bank): c, CI, XCorr vs host (float32 header values) | 2.0e-7 m/s | 1e-4 | PASS |
| loopback strain map (rel.) | 6.4e-8 | 1e-5 | PASS |
| loopback ACK count (Nl + 1), CRC ok, M, status | 0 | 0 | PASS |
| NAK on header → error; corrupted CRC → error | 0 | 0 | PASS |

The remaining differences are rounding (summation order, FFT) and, for the jackknife replicates, the
termination rule of `fminbnd` versus scipy's bounded Brent (≤ 5e-6 m/s).

### Run times (Octave 11.3, i9-13900K)

| stage | 160 lines | 120 lines |
|---|---|---|
| RF → strain map (`te_strain_map`) | 0.63 s | 0.47 s |
| estimate, bank full (M 555/375) | 1.2 s | 0.5 s |
| estimate, bank mid (M 225/150) | ≈ 0.2 s | ≈ 0.15 s |
| estimate, bank compact (M 90/60) | 0.08 s | 0.05 s |
| `run_tests` (all 180 checks) | 12 s (P-cores) / 31 s (E-cores only) | |

Paper scripts via `run_papers` (E-cores only, with other jobs running): P1 25 s, P2 142 s (10 maps,
all estimators), P3 51 s, P4 127 s, P5 12 s.

### Monte Carlo (`mc_check`, 10 reps × 1, 2, 4 m/s × 160/120 lines, plane wave, random speckle, shear amplitude 15–40 µm, probe motion 0–2 mm, RF SNR 15–35 dB)

```
--- plane, 160 lines (N = 30)
  W1-CUE full     RMSE  0.58%  bias +0.04%  95% CI coverage 100%  median width  4.3% of c
  W1-CUE mid      RMSE  0.67%  bias +0.06%  95% CI coverage  97%  median width  4.9% of c
  W1-CUE compact  RMSE  2.08%  bias +0.34%  95% CI coverage  93%  median width 10.9% of c
  XCorr-TOF       RMSE  6.50%  bias +3.61%
    XCorr valid (window check) in 20 / 30
  XCorr (valid)   RMSE  0.25%  bias +0.04%
    W1 full RMSE by speed:  1: 0.7%  2: 0.4%  4: 0.6%
--- plane, 120 lines (N = 30)
  W1-CUE full     RMSE  1.31%  bias -0.32%  95% CI coverage  97%  median width  8.6% of c
  W1-CUE mid      RMSE  1.73%  bias -0.47%  95% CI coverage  87%  median width  8.6% of c
  W1-CUE compact  RMSE  1.97%  bias -0.20%  95% CI coverage 100%  median width 16.8% of c
  XCorr-TOF       RMSE 32.72%  bias +17.63%
    XCorr valid (window check) in 10 / 30
  XCorr (valid)   RMSE  0.27%  bias +0.01%
    W1 full RMSE by speed:  1: 1.8%  2: 0.7%  4: 1.2%
timing: 60 acquisitions, simulate 0.27 s/acq, process (3 banks) 4.05 s/acq (E-cores only), total 259 s
```

Re-run after the jackknife fix (empty depth groups are now skipped).
- Only the compact rows changed: n_jk is 3 instead of 5, so the intervals are wider (previously 8.6 % / 13.0 % of c).
- With 30 acquisitions per row, the coverage estimates have a binomial s.d. of about 4 percentage points.
- Mid at 120 lines (87 %) is the one row below nominal; check it on real data before relying on the board CI.
XCorr-TOF over all records is unusable for slow waves (no window), but on the records that pass its
window check (c = 2, 4 m/s with 160 lines; c = 4 m/s with 120 lines) it is more accurate than W1-CUE on
this clean plane-wave simulation (0.25 % vs 0.4–0.6 %). W1-CUE is the only estimator that is valid on
every record and carries a calibrated CI; the XCorr value is kept as the secondary check.

### P4 benchmark (`P4_benchmark_demo`, 3 replicates per condition, E-cores)

```
    c lines   probe |   Peak-TOF RANSAC-TOF  Radon-TOF  XCorr-TOF Phase-50Hz     W1-CUE
     all conditions |       9.03       3.75      11.42      18.09      49.48       0.73
     failures (NaN) |          6          0          0          0          1          0
 mean run time (ms) |        1.4       22.6       56.5        2.8        0.9     1702.5
     RMSE 160 lines |      11.41       2.11       7.34       6.62       1.01       0.48
     RMSE 120 lines |       2.93       4.86      14.39      24.71      70.99       0.91
```

Relative RMSE (%) over finite estimates; Peak-TOF fails (NaN) for c = 1 m/s with 120 lines (the
wave does not cross the ROI within 49.5 ms), and Phase-50Hz breaks down there as well. The per-condition
table (speed × lines × probe motion) is printed by the script. Comparator times exclude the strain map;
W1-CUE time is the full-bank estimate including the jackknife.

### Note on the development machine (crashes)

On the i9-13900K used for development, Octave intermittently died (heap corruption 0xC0000374,
segmentation faults, spurious "out of memory" / indexing errors) in code paths that pass on other runs;
the Windows event log shows the same pattern for `python.exe` (`python312.dll`, `_multiarray_umath`).
Runs pinned to the efficiency cores were stable in every attempt (4/4 full test runs, all script runs):

```
cmd /c start /b /wait /affinity FFFF0000 "" octave-cli.exe --no-gui --eval "cd('rf_modulus/matlab/tests'); run_tests"
```

This points to the known 13th/14th-generation P-core instability rather than to the software.

## Paper scripts (`papers/`)

| script | paper | what it shows |
|---|---|---|
| `P1_methods_demo.m` | P1 – weak-form CUE estimator | W1-CUE on a simulated 2048 × 160 RF acquisition and on a displacement map with correlated N3 noise: moments, Matérn noise fit, CUE estimate, sandwich and jackknife CI, objective curves Q(c) |
| `P2_dataset_demo.m` | P2 – data article (1,890 simulated maps) | `tools/npz_to_mat.py` converts selected `.npz` maps (+ metadata and stored estimates) to `.mat`; W1-CUE (bank full) and the deterministic comparators are re-run and compared with `estimates.csv` |
| `P3_software_demo.m` | P3 – software paper | quick start: config → process 10 acquisitions → `te_combine` (median E, IQR/M); the same acquisition through the STM32 protocol (`te_stm32_send`; board emulator when no hardware), bank mid on the board; 120-line example |
| `P4_benchmark_demo.m` | P4 – estimator benchmark | `te_compare_estimators` on simulated RF for speed × record length (160/120) × probe motion → RMSE table and bar chart |
| `P5_review_tutorial.m` | P5 – review | one figure RF → IQ → probe tracking/displacement → strain → CUE objective → E |

P2 agreement on the default selection (E1_snr, 20 dB, 5 speeds × 2 replicates): W1-CUE max |Δc| = 4.5e-6 m/s
and sandwich-CI ends 4.6e-6 m/s; Peak, Phase, Radon and XCorr ≤ 4.9e-6 m/s — the rounding of
`estimates.csv` (6 significant digits) and of the float32 maps. The dataset stores the noise-only sandwich
interval for W1-CUE; the RF pipeline's final CI is the jackknife interval (printed as well).

P2 converter (project venv; sets `NPY_DISABLE_CPU_FEATURES=X86_V3` itself, see SPEC):

```
<repo>/.venv/Scripts/python rf_modulus/matlab/tools/npz_to_mat.py            # default selection
<repo>/.venv/Scripts/python rf_modulus/matlab/tools/npz_to_mat.py --experiment E3_mismatch --snr 15 --reps 0
```

## Deviations from the Python reference

* **Brent refinement:** `fminbnd` (as required) instead of `scipy.optimize.minimize_scalar(method='bounded')`.
  Same algorithm and `TolX = 1e-6·(|lo|+|hi|)`, but slightly different termination/tie rules
  (Octave uses 2·eps·|x| + TolX/3, scipy and MATLAB √eps·|x| + TolX/3; scipy accepts f(u) ≤ f(x)):
  ≤ 1e-13 m/s on the main estimates, ≤ 5e-6 m/s on jackknife replicates.
* **Random numbers:** `te_simulate_rf` uses the MATLAB/Octave generator (`rng(seed)`), RANSAC a portable
  Park–Miller generator (identical in MATLAB and Octave). Realisations therefore differ from numpy's;
  statistics are the same. Deterministic code paths are bit-for-bit ports (e.g. numpy `linspace`, `rint`
  half-to-even, `unwrap`, `searchsorted`, row-major `argmax`, `percentile` are replicated).
* **Robustness:** if the shrunk Cov g(θ̂) is not positive definite, `te_cue` returns NaN for the variance
  (the Python `_weight` would raise `LinAlgError`).
* **Additional outputs/options** not in the reference: `te_estimate` returns the CUE objective (`cue`,
  `fval`); `cfg.noise_model` selects the noise model in `te_estimate` (reference: separable only);
  `te_process` accepts several banks; `te_wave_field('layered')` uses the FDTD step 0.1 mm of
  `experiment.py`.
