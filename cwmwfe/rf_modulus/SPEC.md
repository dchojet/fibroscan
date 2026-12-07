# RF → elastic modulus: algorithm and interface specification (v1)

The normative definition is the Python reference `python_ref/te_ref.py` (which calls `../core.py`
and `../comparators.py`). The MATLAB toolbox (`matlab/`) and the C/STM32 implementation (`c/`) must
reproduce it within the tolerances in §6. Test vectors are in `testdata/` (see `manifest.json`).

## 1. Input
* One acquisition = RF matrix **Ns × Nl** (Ns = 2048 fast-time samples per A-line; Nl = 160 or 120 A-lines).
* Line n is acquired at slow time t_n = (n − n_pre)/prf (ms); the vibrator push starts at t = 0.
* Binary test files `rf_<case>.bin`: int16 little-endian, **line-major** (all samples of line 0, then line 1, …).

## 2. Configuration (defaults; the acquisition values are ASSUMPTIONS to be replaced by the device values)
| key | default | meaning |
|---|---|---|
| fs_mhz | 20.0 | RF sampling rate (2048 samples → 78.8 mm) |
| f0_mhz | 3.5 | transducer centre frequency |
| c_us | 1.54 | speed of sound (mm/µs) |
| prf_khz | 2.0 | A-line rate (160 lines → 80 ms, 120 → 60 ms) |
| z0_mm | 0.0 | depth of sample 0 |
| n_pre | 20 | lines before the push (noise baseline, t < 0) |
| dec | 4 | IQ decimation |
| lpf_taps / lpf_cut_mhz | 31 / 2.0 | IQ low-pass (Hann-windowed sinc, unit DC gain) |
| loupas_half_mm | 1.0 | Loupas depth half-window |
| strain_half_mm | 2.5 | strain (LS slope) half-window |
| z_out | 20:0.5:70 mm | output depth grid (101 depths) |
| roi_z | 25–65 mm | estimation ROI; time ROI = [0, min(90, t_end)] ms |
| bank | full (MATLAB/PC) / **mid (MCU, recommended)** / compact (MCU, fast) | full: hz (4,7,12) mm × ht (3,6,10) ms (M = 555/375 for 160/120 lines); **mid: hz (4,7,12) × ht (6,10) (M = 225/150)**; compact: hz (7,12) × ht (6,10) (M = 90/60) |
| lam, q | 0.1, 6 | CUE shrinkage, test-function order |
| jk_groups | 5 | depth groups for the jackknife CI |
| rho | 1000 kg/m³ | density; E (kPa) = 3·rho·c²/1000 |

## 3. Stages
1. **IQ (full rate):** Y[k] = 2·LPF{ rf[k]·exp(−j2π f0 k/fs) } (zero-padded 'same' convolution).
2. **Rigid (probe) motion tracking & alignment** (`align`): fbar from line 0 (lag-1 depth autocorrelation of
   the decimated IQ); for n ≥ 1 predict P by constant-velocity extrapolation; candidates P + j·λ/2
   (j = −2..2, λ/2 = c/(2·fbar)); each refined by 2 phase steps δ = −c·angle(Σ_K C·conj(ref))/(4π fbar)
   where C = shifted line, ref = previous aligned line, K = decimated samples excluding a 1.5 mm margin;
   keep the candidate with the largest |Σ_K C·conj(ref)|. Shift = Keys cubic (a = −0.5) interpolation of the
   full-rate IQ at k·dec + P/dz_rf, times exp(j2π f0·2P/c) (`shift_line`).
3. **Displacement** (`displacement`, disp = 'ref'): for each output depth, R(n) = Σ_window A_n·conj(A_0);
   phase unwrapped along n; local centre frequency fc(i) = f0 + angle(Σ_{lines, window} A[k+1]conj(A[k]))·(fs/dec)/(2π);
   u = −c·phase/(4π fc), u(:,0) = 0.
4. **Strain:** least-squares slope of u over ±2.5 mm (window clamped at grid edges).
5. **Baseline:** subtract the per-depth median over lines with t < 0 (from strain and displacement).
6. **Estimation on the strain map** (`estimate`):
   * noise covariance: `core.estimate_noise_cov(e[:, t<0], Nt, 'separable')` (Matérn fit);
   * W1 moments `core.moments(e, bank, 'wave1')`, covariance `core.propagate_cov`;
   * **W1-CUE**: 20 log-spaced speeds 0.5–6 m/s (θ = −c) + bounded Brent refinement (`core.gmm_cue`, λ = 0.1);
   * **95 % CI**: delete-one-group jackknife over 5 equal depth groups of moments (by test-function centre),
     se² = (J−1)/J·Σ(c_j − c̄)², CI = c ± t_{0.975,J−1}·se;
   * XCorr-TOF (`comparators.xcorr_tof`) as a secondary estimate, flagged invalid when roi_z_max/c + 20 ms > t_end.
7. **Output:** c (m/s), 95 % CI, E = 3ρc² (kPa) with CI, xcorr c, status flags. Over ≥10 acquisitions:
   median E, IQR/median (`combine`).

## 4. STM32 ↔ PC protocol (ST-LINK V3 virtual COM port, 8N1, default 2 000 000 baud)
* Host → board, header (36 bytes, little-endian): `"TERF"`, u16 version = 1, u16 Ns, u16 Nl, u16 n_pre,
  f32 fs_mhz, f32 f0_mhz, f32 prf_khz, f32 z0_mm, f32 c_us, f32 rho. Board answers 1 byte 0x06 (ACK) or 0x15 (NAK).
* Then Nl lines, each Ns × int16 LE; the board processes each line on arrival and answers 0x06 per line.
* Board → host result, 58 bytes: `"TERS"` + 52-byte payload + 2-byte CRC. Payload, little-endian:
  u16 status, u16 M,
  f32 c, c_lo, c_hi, E, E_lo, E_hi, c_xcorr, se_jk, fbar, probe_max_mm, f32 ms_rf_stage, f32 ms_estimation.
  Failed run: status 0, M 0, NaN in the result fields (fbar and timings still sent).
* CRC: CRC-16/CCITT-FALSE (poly 0x1021, init 0xFFFF, no reflection, xorout 0; check "123456789" = 0x29B1),
  computed over the 52 payload bytes only (not over `"TERS"`), sent as u16 **little-endian**.
* Status bits: bit0 W1-CUE minimum inside the speed grid; bit1 XCorr valid and record long enough;
  bit2 jackknife CI valid (≥ 3 finite delete-one-group fits); bit3 baseline present (≥ 4 lines with t < 0).
  Optional (firmware `APP_STATUS_EXT_BITS` = 1, masked by default): bit4 separable noise model
  (≥ 8 baseline lines), bit5 XCorr window ok (roi_z_max/c + 20 ms ≤ t_end).
* Optional: host sends `'D'` after the result to receive the strain map (u16 Nz, u16 Nl, Nz·Nl f32 row-major).
* Cross-checked: header and lines packed by `matlab/te_stm32_pack` → `c/build/fw_sim.exe` → result decoded by
  `matlab/te_stm32_unpack` (CRC ok; n120_c2 mid c = 2.0085 m/s, CI [1.9796, 2.0373], identical to manifest.json).

## 5. Memory targets (STM32H743, 1 MB SRAM)
No RF frame is stored: lines are processed as they stream. Stored: full-rate IQ of the current line,
aligned decimated reference line 0 and previous line, phase map (Nz × Nl), strain map (Nz × Nl), and the
moment covariance Cov g. Cov g is never stored as three M × M matrices: it is built from the 1-D Gram matrices
into one packed lower triangle (M(M+1)/2 doubles; mid M = 225 → 203 KB) and factorised in place.
Measured C build (`c/docs/STM32_design.md`): static RAM 551,798 B (+24 KB stack/heap) for mid and compact;
line arena 60 KB in DTCM, map arena 140 KB in D2 SRAM, estimation arena 330 KB in AXI SRAM. The full bank
(1.48 MB) is host-only.

### Bank choice (bank_select.py, 15 reps × 5 speeds, speed RMSE)
| bank | plane 160 | plane 120 | spherical 160 | spherical 120 |
|---|---|---|---|---|
| full | 0.69 % | 1.09 % | 2.78 % | 3.80 % |
| mid | 0.77 % | 1.36 % | 2.66 % | 5.78 % |
| compact | 1.29 % | 1.78 % | 4.34 % | 9.20 % |

MCU memory for mid: do not store S_AA/S_BB/S_AB (3·M² doubles). Store the small 1-D Gram matrices
(Pz_X' Cz Pz_Y and Pt_X' Ct Pt_Y for X,Y ∈ {A,B}) and form Cov g(θ) = S_BB − θ(S_AB+S_AB') + θ²S_AA entry by entry
into ONE M×M working matrix (Cholesky in place): M = 225 → 405 KB double (or 203 KB float32).

**Machine stability note (development PC):** on 6 Dec 2026 Python and Octave crashed at random on unchanged,
deterministic code (access violations, heap corruption). The PC has an Intel i9-13900K on Dell BIOS 2.3.0
(Dec 2023) with microcode 0x11E, which predates Intel's 2024 fixes (0x129/0x12B and later) for the 13th/14th-gen
Vmin-shift instability. Work pinned to the E-cores (`start /affinity FFFF0000`) or with lighter SIMD load
(`NPY_DISABLE_CPU_FEATURES=X86_V3`) completed. This is a hardware/firmware issue, not a software bug.
Update the BIOS before relying on long runs; all reported results were cross-checked between independent
implementations (Python, MATLAB/Octave, C), which agree to ≤ 1e-12 on the test vectors.

## 6. Tolerances for ports (vs the Python reference on `testdata/`)
* probe track P: max abs diff ≤ 1e-4 mm; strain map: max abs diff ≤ 1e-3 × max|e| (float32 allowed);
* moments A, B (compact): relative L2 diff ≤ 1e-3; Cz, Ct: relative Frobenius diff ≤ 1e-3;
* c (W1-CUE, compact and, where supported, full): |Δc| ≤ 1e-3 m/s; CI ends ≤ 5e-3 m/s; xcorr c ≤ 1e-3 m/s.
