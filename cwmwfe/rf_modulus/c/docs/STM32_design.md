# RF → shear-wave speed → elastic modulus on the STM32H743ZI: design

C99 port of `python_ref/te_ref.py` (normative) for the NUCLEO-H743ZI2 (STM32H743ZI rev V, Cortex-M7 at
480 MHz, 1 MB SRAM, 2 MB flash, ST-LINK V3E). The same core (`core/te_core.[ch]`) runs on the host
(harness, CLI) and on the MCU (`stm32/app_main.c`).

Contents: 1 requirements and assumptions · 2 architecture · 3 algorithms and deviations · 4 memory map ·
5 timing budget · 6 protocol · 7 CubeMX / CubeIDE setup · 8 flashing and debugging · 9 validation ·
10 limitations and next steps · 11 problems found in the spec or reference · 12 files.

---------------------------------------------------------------------------------------------------------

## 1. Requirements and assumptions

| # | requirement | how it is met |
|---|---|---|
| R1 | Input: an Ns × Nl int16 RF frame, Ns = 2048 and Nl = 160 or 120, streamed line by line (SPEC §1) | `te_push_line()` processes each line as it arrives. No RF frame is stored. |
| R2 | Output: c (m/s), 95 % CI, E = 3ρc² (kPa) with CI, XCorr-TOF c, status (SPEC §3.7) | `te_finish()` → `te_result_t`; 52-byte result packet (SPEC §4) |
| R3 | Agree with the Python reference within SPEC §6 | Host harness: 440/440 checks PASS on all 4 cases × 3 banks (§9) |
| R4 | Fit the 1 MB SRAM of the STM32H743. Mid bank recommended, compact as the fast option, full on the host. | mid (Nl = 160) needs 520 KB of working memory. Static RAM is 539 KiB plus 24 KB of stack and heap (§4). |
| R5 | No malloc on the MCU | The caller provides three memory regions (`te_mem_t`); bump allocation inside them. `te_mem_required()` returns the sizes. |
| R6 | float32 maps; double for the GMM / Cholesky | `te_real` = float (override with `-DTE_MAP_DOUBLE`). The estimator is double. `-DTE_CHOL_F32` is an option (§3.3). |
| R7 | SPEC §4 UART protocol, DWT timing, HAL, ST-LINK VCP | `stm32/app_main.c`, `tools/te_send.py` |

**Assumptions** (all are runtime parameters from the header, not compile-time constants):
- fs = 20 MHz, f0 = 3.5 MHz, PRF = 2 kHz, c = 1.54 mm/µs, z0 = 0, n_pre = 20, ρ = 1000 kg/m³.
- The output grid z = 20:0.5:70 mm must lie inside the RF depth range. Otherwise the header is NAKed (`TE_ERR_GRID`).
- `APP_MAX_NS` = 2048 (it sizes the RX buffers). Nl is limited only by memory: with mid, Nl ≤ 160 fits the 330 KB estimation arena.
- The algorithm parameters (dec 4, 31-tap LPF, Loupas ±1 mm, strain ±2.5 mm, λ = 0.1, q = 6, J = 5) are the
  `te_ref.DEFAULT` values in `te_cfg_default()`.

## 2. Architecture

```
  PC (te_send.py / MATLAB)                         NUCLEO-H743ZI2 (STM32H743ZI, 480 MHz)
 +-------------------------+   ST-LINK V3E VCP   +-----------------------------------------------------------+
 | rf_<case>.bin           |   USART3 PD8/PD9    |  app_main.c (protocol, DWT timing, buffers)               |
 | header "TERF" (36 B) ---+---- 2 Mbaud 8N1 --->|  header -> te_init(cfg, Ns, Nl, arenas) -> ACK/NAK        |
 | Nl x (Ns int16) lines --+-------------------->|  DMA RX (double buffer, D2 SRAM, non-cacheable)           |
 |   wait ACK per line  <--+---------------------|    | each line                                            |
 |                         |                     |    v                                                      |
 |                         |                     |  te_push_line()  [DTCM working set, float32]              |
 |                         |                     |    IQ demod (31-tap complex LPF, full rate)               |
 |                         |                     |    rigid-motion alignment (5 cand. x 3 Keys shifts)       |
 |                         |                     |    Loupas phase vs line 0, unwrap, fc sums  -> phase map  |
 |                         |                     |                                             [D2 SRAM]     |
 |                         |                     |  te_finish()                                              |
 |                         |                     |    maps: fc, u, LS strain, baseline median [D2 SRAM]      |
 |                         |                     |    estimate: bank, moments, Matern noise model,           |
 |                         |                     |      1-D Gram matrices, W1-CUE (grid + Brent),            |
 |                         |                     |      jackknife CI, XCorr-TOF, E        [AXI SRAM, double] |
 | result + CRC check   <--+--- "TERS" + 52 B + CRC16 ---------|                                          |
 | 'D' -> strain map    <--+--- u16 Nz, u16 Nl, f32 map -------|                                          |
 +-------------------------+                     |  printf -> ITM port 0 -> SWO (PB3) -> CubeIDE SWV console |
                                                 +-----------------------------------------------------------+
```

**Per-line data flow** (`te_push_line`, `core/te_rf.c`): int16 line → float `rff` → full-rate complex IQ `Y`
(2048 complex) → line 0: decimated copy `A0`, fbar from the lag-1 autocorrelation. Line n ≥ 1: predict P(n)
by constant velocity, then try 5 candidates P + j·λ/2. Each candidate gets 2 phase-refinement steps
(Keys-cubic shift of `Y` and a correlation with the previous aligned line `Aprev`). The best candidate is
rotated by exp(j2πf0·2P/c) into `Cb`. Then for each of the 101 output depths, Loupas R = Σ X·conj(A0) over
±6 samples. Its angle is unwrapped against the previous line (numpy `unwrap` semantics) and stored in
`ph[i][n]`, and the lag-1 sums for fc accumulate. `Cb` then becomes `Aprev`. Nothing else is kept per line.

**Finish data flow** (`te_finish` = `te_finish_maps` + `te_estimate`):
1. fc(i) → u = −c·ph/(4π fc) − u(:,0), written in place over `ph`.
2. LS strain slope (±5 output samples = ±2.5 mm, clamped at the edges), then baseline median subtraction over t < 0.
3. Estimation on the strain map `e`: test-function banks, then moments A, B.
4. Noise model: robust variograms, separable Matérn fit, quadratic variance profile.
5. Gram matrices Gz_XY (kz×kz) and Gt_XY (kt×kt).
6. CUE: 20-point grid, then bounded Brent; every Q(θ) evaluation forms Cov g(θ) and factorises it.
7. Five jackknife refits on subsets, then XCorr-TOF, then E.

Module map:

| file | content |
|---|---|
| `core/te_core.h` | public API, `te_cfg_t`, `te_result_t`, `te_ctx_t`, error codes, profiling hooks |
| `core/te_cfg.c` | defaults, bank geometry, memory layout / `te_mem_required`, `te_init`, LPF/mixer tables, API wrappers |
| `core/te_rf.c` | IQ, Keys-cubic shift, alignment, streaming displacement (per line) |
| `core/te_map.c` | fc, u, strain, baseline |
| `core/te_est.c` | bank, moments, noise model, Gram matrices, packed Cov g + Cholesky, CUE/Brent, jackknife, noise-only CI |
| `core/te_xcorr.c` | XCorr-TOF comparator |
| `core/te_util.c` | numpy-semantics median / mod / unwrap, arena, `te_f32_decimal`, `te_strerror` |

## 3. Algorithms and deviations from the reference

### 3.1 Mirrored exactly (same formulas, same order of operations where it matters)
- Configuration-derived constants follow the Python expression order. Examples: dz, the `z_out` grid
  (`rint(x·1e10)/1e10`), the window half-widths, and the 1e-20 in numpy `sinc` at 0 used for the Hann-sinc LPF.
- numpy semantics are reproduced for `median` (even-length averaging, NaN propagation), floating `mod`
  (the sign follows the divisor), `unwrap`, and `searchsorted(side='right')`.
- Test-function bank: (1−s²)^q × trapezoid weights, support centres, and the `iz`/`it` ordering
  m = iz·kt + it. Moments are A = Pz1ᵀ·e·Pt0 and B = Pz0ᵀ·e·Pt1.
- Noise model (`core.estimate_noise_cov`, 'separable'): robust MAD variograms, the Matérn grid
  ν ∈ {0.5, 1.5, 2.5, ∞} × 160 log-spaced ℓ ∈ [0.05, 60], and the quadratic variance profile.
  White fallback when there are fewer than 8 baseline lines.
- W1-CUE: 20-point grid over −C_GRID, then an exact port of scipy `minimize_scalar(method='bounded')`
  (xatol = 1e-6·(|lo|+|hi|), maxiter 500, the same parabolic / golden-section logic). Q = gᵀ·Cov g(θ)⁻¹·g with
  shrinkage (1−λ) off the diagonal. A failed Cholesky gives Q = +inf, as with LAPACK potrf.
- Jackknife: 5 depth groups (`linspace(roi_z, 6)`, `searchsorted` right, clipped), a group is used when
  ≥ 4 moments remain, se² = (J−1)/J·Σ(c_j − c̄)², and the t₀.₉₇₅ table.
- E = 3ρc²/1000 kPa. The XCorr window flag is set from roi_z_max/c + 20 ms > t_end.

### 3.2 Deviations (all at rounding level; checked against SPEC §6 tolerances)

| # | deviation | why | effect |
|---|---|---|---|
| D1 | The RF stage (IQ, alignment, Loupas) runs in float32 (`te_real`), with the long sums in double. | Half the memory, the single-precision FPU path, and SPEC §6 allows float32 maps. | strain map ≤ 1.0e-6·max\|e\| (tol 1e-3) |
| D2 | Keys-cubic weights are computed once per shift: frac(k·dec + s) = frac(s) because k·dec is an integer. | 4 weight evaluations instead of 4 per sample. | identical up to rounding |
| D3 | The alignment correlation is computed on the unrotated shifted line, and exp(j2πf0·2P/c) is applied to the sum. | One complex multiply per candidate instead of one per sample. | exact identity |
| D4 | XCorr-TOF uses direct time-domain correlation, not FFT. | No FFT code or buffers needed. | ≤ 3e-8 m/s |
| D5 | S_AA, S_BB, S_AB (M×M) are never formed. Their entries are generated from the 1-D Gram matrices, S_XY[m][n] = Gz_XY[iz_m][iz_n]·Gt_XY[it_m][it_n], directly into one packed lower-triangular work matrix (M(M+1)/2 doubles) that is factorised in place. | Lead's requirement. 203 KB instead of 3 × 405 KB for mid. | Cz ≤ 1.1e-6, Ct ≤ 2e-16 (rel. Frobenius) |
| D6 | Cholesky–Banachiewicz scales by the reciprocal pivot, as LAPACK `dpotf2` does (DSCAL by 1/a_jj). | M divides per factorisation instead of M²/2. VDIV.F64 is iterative on the M7 (about 30 cycles). | rounding only |
| D7 | The quadratic variance fit (`np.polyfit` deg 2) uses normal equations with a 3×3 Cholesky. | No QR / lstsq code. | rounding only |
| D8 | The f32 header fields are converted to the shortest round-tripping decimal (1.54f → 1.54, `te_f32_decimal`). | The MCU then uses the same doubles as the Python reference reading the config. | needed for bit-level agreement of the grids |
| D9 | The noise-only (sandwich) CI is optional (`want_noise_ci`) and off on the MCU. | It is not in the result packet and needs an extra M×M double buffer (mid: +405 KB). | none on the reported outputs |
| D10 | Packed Cov g in double needs 203 KB for M = 225. That is already the size the lead quoted for float32, so float32 is not needed to fit. | – | – |

### 3.3 Option `TE_CHOL_F32` (float32 work matrix, not the default)
- **What it does:** with `-DTE_CHOL_F32`, Cov g(θ) is stored and factorised in float32.
  - It is normalised to a unit mean diagonal, with g scaled by √s so Q is unchanged. Without that scaling,
    the strain-moment covariances (about 1e-20) underflow into subnormal floats.
  - The triangular solve and Q stay in double.
  - The noise-only CI is not available in this mode.
- **Memory:** est arena for mid Nl = 160 is 221,220 B (double: 323,812 B); for full Nl = 120 it is 435,164 B,
  which would fit in AXI SRAM.
- **Accuracy vs the reference** (host harness `te_host_cf32.exe`, 392/392 PASS):

  | quantity | max diff | SPEC §6 tolerance |
  |---|---|---|
  | c | 3.7e-5 m/s | 1e-3 m/s |
  | CI ends | 1.8e-4 m/s | 5e-3 m/s |
  | se_jk | 6.1e-5 m/s | – |
  | c_jk | 7.6e-5 m/s | – |
  | E | 9e-4 kPa | – |

  The objective is noisier in float32, so Brent needs about 15 % more evaluations (mid: 198–216 Cholesky
  factorisations instead of 172–174).
- **Speed:** estimated about 2× faster on the M7 (§5).
- **x86 caution:** subnormal float32 operands cost about 100 cycles on x86. The host build therefore sets FTZ/DAZ
  (`-DTE_HOST_FTZ`), which gives identical results. The Cortex-M7 FPU handles subnormals in hardware; FPSCR.FZ
  may also be set.

## 4. Memory map

All sizes are for Ns = 2048, from `te_host --mem` and the cortex-m7 objects (`build_stm32_check.ps1`).
The arenas are fixed-size static buffers. `te_init()` checks the requirement for the requested bank. If mid
does not fit, `app_main.c` falls back to compact; if neither fits, it NAKs.

| region (H743) | buffer / section | reserved | used, Nl = 160 | used, Nl = 120 | content |
|---|---|---|---|---|---|
| DTCM 128 KB @0x20000000 (0 WS, not cached, not DMA1/2-accessible) | `g_line_arena` (.bss) | 61,440 | 57,632 | 57,632 | `rff` 8 KB, mixer table 16 KB, `Y` 16 KB, `A0`/`Aprev`/`Cb`/`Ct` 4 × 4 KB, LPF 248 B |
| | `g_ctx`, `g_res`, protocol state (.bss) | ~920 | | | `te_ctx_t` is 616 B |
| | stack + heap (`._user_heap_stack`) | 16 K + 8 K | | | The deepest call chain needs about 3 KB (from the M7 assembly). The largest frames are `te_init` 2.1 KB and `te_est_run` 1.1 KB. The heap is only for newlib's stdout buffer; te_core never allocates. |
| AXI SRAM 512 KB @0x24000000 (cacheable) | `g_est_arena` (.axisram_bss) | 337,920 | mid 323,812 / compact 127,368 | mid 184,696 / compact 85,104 | see breakdown below |
| D2 SRAM1-3 288 KB @0x30000000 | `g_rx` (.dma_buffer, first, MPU non-cacheable 8 KB) | 8,192 | 4,096 × 2 | 4,096 × 2 | UART RX double buffer (2 × Ns int16) |
| | `g_map_arena` (.sram_d2_bss, cacheable) | 143,360 | 138,516 | 105,236 | phase/u map 64,640 (48,480) + strain map 64,640 (48,480) float32 Nz×Nl, P, z, t, fc sums, unwrap state |
| **total static** | | **551,798 B (538.9 KiB)** | 519,960 used (mid) | 347,564 used (mid) | + 24 KB stack/heap. Free: AXI 182 KiB, D2 140 KiB, DTCM 43 KiB, SRAM4 64 KiB |
| FLASH 2 MB | .text + .rodata | 54,212 B | | | te_core 48.7 KB + app 4.3 KB (cortex-m7 -O2). HAL + newlib + libm add an estimated 30–50 KB. |

**Estimation arena breakdown, mid, Nl = 160 (M = 225, kz = kt = 15):**
- Cov g work matrix (packed lower, double): 203,400 B (float32 with `TE_CHOL_F32`: 101,700)
- test functions Pz0/Pz1 (15 × 101) and Pt0/Pt1 (15 × 160): 62,640
- scratch (variograms, products): 32,320
- 6 Gram matrices: 10,800
- moments, noise vectors, index lists and 1/L_ii: about 14,700

**Full memory table (bytes):**

| Nl | bank | M | line | map | est | total | est + noise CI |
|---|---|---|---|---|---|---|---|
| 160 | compact | 90 | 57,632 | 138,516 | 127,368 | 323,516 | 192,912 |
| 160 | mid | 225 | 57,632 | 138,516 | 323,812 | 519,960 | 730,664 |
| 160 | full | 555 | 57,632 | 138,516 | 1,482,124 | 1,678,272 | 3,950,808 |
| 120 | compact | 60 | 57,632 | 105,236 | 85,104 | 247,972 | 114,400 |
| 120 | mid | 150 | 57,632 | 105,236 | 184,696 | 347,564 | 365,904 |
| 120 | full | 375 | 57,632 | 105,236 | 718,652 | 881,520 | 1,846,680 |

Full does not fit on the MCU (est > 512 KB AXI); it is host-only. With `TE_CHOL_F32`, full at Nl = 120 would fit.

**Cache notes**
- **I-cache:** on. Code runs from flash (4 wait states at 240 MHz AXI). The hot loops (`iq_line`,
  `shift_eval`, `dotp`) are small and stay in the 16 KB I-cache.
- **D-cache:** on for AXI and D2 (the estimation and map arenas). DTCM is never cached.
- **DMA RX buffers** (`.dma_buffer`, D2): covered by an 8 KB MPU region at 0x30000000, normal memory,
  non-cacheable, shareable.
  - As a belt-and-braces measure, `rx_line()` also calls `SCB_InvalidateDCache_by_Addr()` on the received
    buffer (`APP_DCACHE_MAINT`, 32-byte aligned). That alone makes it safe even without the MPU region.
  - The buffer is never written by the CPU while DMA is active.
- **TX:** blocking `HAL_UART_Transmit` (CPU writes TDR), so no cache maintenance is needed. If you switch to TX
  DMA, clean the D-cache (`SCB_CleanDCache_by_Addr`) before starting it.
- **D2 SRAM clocks:** `app_init()` sets RCC_AHB2ENR.SRAM1/2/3EN, as CMSIS `SystemInit` does for `DATA_IN_D2_SRAM`.
- **Linker:** `stm32/linker_fragment.ld` uses NOLOAD sections. They are not zeroed, and they don't need to be:
  `te_init` initialises what it reads, and the RX buffers are DMA-written before use. The fragment was
  test-linked with ld.lld using a CubeIDE-like MEMORY block (`build/m7/link_test.elf`):
  - `.axisram_bss` @0x24000000
  - `.dma_buffer` @0x30000000
  - `.sram_d2_bss` @0x30002000
  - `.bss` @0x20000000, with heap/stack ending at 0x20015398

## 5. Timing budget

### 5.1 Operation counts (exact counts from the code and the `TE_PROFILE` counters)

**Per line** (Ns = 2048, dec = 4, nd = 512, 101 depths):

| stage | operation | count per line |
|---|---|---|
| IQ | 31-tap complex filter at full rate: 2048 × 31 × 2 float multiply-adds + 2048 complex mixes | ≈ 135 k |
| alignment | 5 candidates × (2 refinement evaluations over K ≈ 492 samples + 1 full evaluation over 512) × (8 MAC Keys interpolation + 4 MAC correlation) | ≈ 90 k MAC + 10 atan2 + 15 sin/cos (double) |
| displacement | 101 depths × 13 samples × 8 MAC | ≈ 10.5 k MAC + 101 atan2f |
| **total** | | **≈ 237 k single-precision MAC per line** |

**Finish:**
- maps: about 0.2 M MAC (LS strain) + 16 k divides + 202 medians of 20.
- estimation: dominated by the Q(θ) evaluations. Each one forms ms(ms+1)/2 Cov g entries and does
  (ms³ − ms)/6 + ms(ms−1)/2 double multiply-adds (Cholesky + solve). Counted by `te_host --test`:

| case | bank (M) | Q evaluations (Cholesky) | Cholesky + solve MAC | Cov g entries |
|---|---|---|---|---|
| Nl 160 | compact (90) | 115–117 | 6.9–7.0 M | 0.28 M |
| Nl 160 | mid (225) | 172–174 | 202–204 M | 3.1 M |
| Nl 160 | full (555) | 173 | 3009 M | 18.8 M |
| Nl 120 | compact (60) | 116–117 | 2.1 M | 0.12 M |
| Nl 120 | mid (150) | 173–174 | 61 M | 1.4 M |
| Nl 120 | full (375) | 170–174 | 917–938 M | 8.5 M |
| Nl 160 | mid, `TE_CHOL_F32` | 198–200 | 232 M (float) | 3.6 M |

The other estimation stages take about 1 ms on the host. That covers the Matérn noise fit (4 × 160 models
× ≤ 60 lags, exp/pow), banks and moments (about 0.5 M MAC), Gram matrices (about 0.6 M MAC) and XCorr.

### 5.2 Cortex-M7 cycle estimates (ESTIMATES, not measured; 480 MHz, -O2, caches on)

These assumptions come from instruction counts, the M7 pipeline (in-order dual issue, one 64-bit load per
cycle, VFMA latency limiting the single-accumulator IQ loop) and memory placement. **They are not
measurements.**

**Assumed cycles per operation:**

| operation | cycles |
|---|---|
| IQ tap (2 float MACs on a dependent accumulator pair, DTCM operands) | 3–4 per tap |
| Keys-shift + correlation sample | 14–20 |
| DP Cholesky multiply-add | 2.5 (operands in L1) to 6 (streaming the 203 KB packed triangle from AXI SRAM; 16 KB D-cache, 32-B lines) |
| float32 Cholesky multiply-add | 1.2–3 |
| Cov g entry (7 DP operations, Gram lookups from cache) | 20–30 |
| noise model + bank + Gram + XCorr | 30–60 ms total (host time × 30–60) |

**Estimated MCU time:**

| item | estimate |
|---|---|
| RF stage per line | 0.32–0.43 M cycles → **≈ 0.7–0.9 ms/line**; 0.11–0.14 s for 160 lines |
| maps | ≈ 2–4 ms |
| estimation, compact, Nl = 160 | 38–73 M cycles → **≈ 0.08–0.15 s** |
| estimation, compact, Nl = 120 | 23–41 M cycles → **≈ 0.05–0.09 s** |
| estimation, mid, Nl = 160 | 0.58–1.33 G cycles → **≈ 1.2–2.8 s** |
| estimation, mid, Nl = 120 | 0.19–0.43 G cycles → **≈ 0.4–0.9 s** |
| estimation, mid, Nl = 160, `TE_CHOL_F32` | 0.37–0.84 G cycles → **≈ 0.8–1.8 s** |
| estimation, mid, Nl = 120, `TE_CHOL_F32` | ≈ 0.3–0.6 s |
| UART transfer at 2 Mbaud (4096 B per line = 20.5 ms) | **3.3 s** (Nl 160) / **2.5 s** (Nl 120). The per-line ACK is sent after processing, so processing adds about 0.8 ms per line. |
| total per acquisition, mid, Nl = 160 | ≈ 4.6–6.2 s (link-bound) |
| total per acquisition, compact, Nl = 160 | ≈ 3.5 s |

Real-time streaming at PRF 2 kHz (0.5 ms per line) needs the RF stage below 0.5 ms/line; see §10.

**The board measures itself:** the result packet carries `ms_rf_stage` and `ms_estimation` (DWT CYCCNT).
With `TE_PROFILE` defined, the SWV console also prints the per-stage µs (IQ, alignment, displacement, maps,
bank, noise, Gram, CUE, jackknife, XCorr) and the number of Cholesky factorisations. The first hardware run
therefore replaces the estimates above with measurements.

### 5.3 Measured host times (i9-13900K P-core, zig cc -O2, native AVX2; not representative of the M7)

| case | RF µs/line (IQ / align / disp) | maps | est compact* | est mid* | est full* | fw_sim est mid (no noise CI) |
|---|---|---|---|---|---|---|
| n160_c2 | 35.8 (23.8 / 10.2 / 1.9) | 0.11 ms | 4.8 ms | 61 ms | 710 ms | 53.4 ms |
| n120_c2 | 37.0 | 0.10 ms | 1.9 ms | 21 ms | 225 ms | 19.0 ms |
| n160_c1 | 36.9 | 0.10 ms | 2.8 ms | 37 ms | 523 ms | 32.0 ms |
| n120_c4 | 37.9 | 0.08 ms | 1.6 ms | 13 ms | 186 ms | 11.5 ms |

\* The harness runs with the noise-only CI on (mid: +1.5–8 ms).

On the E-cores (used for the stability check in §9), everything is about 2–3.5× slower.

## 6. Protocol (SPEC §4; implemented by `stm32/app_main.c` and `tools/te_send.py`)

All multi-byte fields are little-endian. 8N1 at 2,000,000 baud.

| step | direction | bytes | content |
|---|---|---|---|
| 1 | PC → board | 36 | `"TERF"`, u16 version = 1, u16 Ns, u16 Nl, u16 n_pre, f32 fs_mhz, f32 f0_mhz, f32 prf_khz, f32 z0_mm, f32 c_us, f32 rho |
| 2 | board → PC | 1 | 0x06 ACK, or 0x15 NAK |
| 3 | PC → board, Nl times | 2·Ns | one A-line, int16. The board processes it, then answers 0x06. On a timeout (3 s) or UART error it answers 0x15 and returns to idle. |
| 4 | board → PC | 4 + 52 + 2 | `"TERS"`, then the payload (below), then CRC-16 |
| 5 (optional) | PC → board | 1 | `'D'` |
| 6 | board → PC | 4 + 4·Nz·Nl | u16 Nz, u16 Nl, float32 strain map row-major (depth i, line n at i·Nl + n). (0, 0) if no map is available. |

**Payload (52 bytes):**

| offset | type | field |
|---|---|---|
| 0 | u16 | status |
| 2 | u16 | M |
| 4 | f32 | c |
| 8 | f32 | c_lo |
| 12 | f32 | c_hi |
| 16 | f32 | E |
| 20 | f32 | E_lo |
| 24 | f32 | E_hi |
| 28 | f32 | c_xcorr |
| 32 | f32 | se_jk |
| 36 | f32 | fbar (MHz) |
| 40 | f32 | probe_max_mm |
| 44 | f32 | ms_rf_stage |
| 48 | f32 | ms_estimation |

If `te_finish` fails, status = 0, M = 0 and the floats are NaN.

**Status bits:**
- bit 0: W1 ok (CUE minimum inside the grid)
- bit 1: XCorr ok
- bit 2: CI valid
- bit 3: baseline present (≥ 4 lines with t < 0)

The core also has bit 4 (separable noise model) and bit 5 (XCorr window ok). These are masked off unless
`APP_STATUS_EXT_BITS` = 1, because SPEC defines bits 0..3 only.

**CRC-16/CCITT-FALSE:**
- poly 0x1021, init 0xFFFF, no reflection, xorout 0. The check value for "123456789" is 0x29B1
  (`te_send.py --crc-selftest`).
- Computed over the 52 payload bytes only.
- Sent as **u16 little-endian** after the payload. SPEC does not state the byte order (see §11).

**NAK on the header when:**
- the magic or version is wrong;
- Ns < 16, Ns > 2048 or Nl < 3;
- `te_init` fails. For example, Ns = 1024 at 20 MHz does not reach 70 mm (`TE_ERR_GRID`).
- neither mid nor compact fits the arenas.

**Re-synchronisation:** when idle, the board slides a 4-byte window over the input looking for `"TERF"`, so
any garbage is skipped. A second `'D'` resends the map.

**Host tool:** `tools/te_send.py`. It requires `pip install pyserial` in the venv used.

```
python tools/te_send.py ..\testdata\rf_n160_c2.bin --nl 160 --port COM5 [--baud 2000000]
       [--n-pre 20 --fs 20 --f0 3.5 --prf 2 --z0 0 --c 1.54 --rho 1000]
       [--dump e.f32] [--json] [--check ..\testdata]
python tools/te_send.py ... --emulate build\fw_sim.exe      # same protocol against the host-compiled firmware
python tools/te_send.py --crc-selftest
```

`--check` compares the board result with `manifest.json`, choosing the reference bank by M, and compares the
'D' map with `<case>_e.bin`.

## 7. CubeMX / CubeIDE setup (step by step)

The project is a normal STM32CubeIDE project. HAL/CMSIS come from CubeMX and are not vendored here.

**1. New project**
- STM32CubeIDE → File → New → STM32 Project → Board Selector → `NUCLEO-H743ZI2`.
- Answer **No** to "initialize all peripherals with their default mode". This avoids ETH, USB and the
  default USART3 setup.
- Targeted language C, binary type Executable, project type STM32Cube.

**2. Pinout & Configuration → System Core**
- **RCC:** High Speed Clock (HSE) = **BYPASS Clock Source**. It is the 8 MHz MCO from the ST-LINK V3E (board default).
- **SYS:** Debug = **Trace Asynchronous Sw**. This gives SWDIO/SWCLK plus SWO on PB3. Timebase source = SysTick.
- **CORTEX_M7:**
  - CPU ICache **Enabled**, CPU DCache **Enabled**.
  - MPU Control Mode = "Background Region Privileged accesses only + MPU Disabled during hard fault, NMI and
    FAULTMASK handlers".
  - MPU Region (use the next free number; newer CubeMX versions create Region 0 as the 4 GB "no access"
    background region, so use Region 1):
    - Enable = Enabled
    - Base Address = 0x30000000
    - Size = 8KB
    - SubRegion Disable = 0x0
    - TEX = level 1
    - Access Permission = ALL ACCESS PERMITTED
    - Instruction Access = DISABLE
    - Shareable = ENABLE
    - Cacheable = DISABLE
    - Bufferable = DISABLE
  - The result is normal, non-cacheable memory for `.dma_buffer`.
- **DMA → DMA1 → Add:**
  - Request USART3_RX, Stream 0, Direction Peripheral To Memory, Priority High.
  - Mode **Normal** (not circular).
  - Increment Address: Memory; data width Byte / Byte; FIFO disabled.
- **NVIC:** USART3 global interrupt **Enabled**. DMA1 stream0 global interrupt Enabled (CubeMX does this automatically).

**3. Connectivity → USART3**
- Mode **Asynchronous**. Then on the pinout view, make sure TX = **PD8** and RX = **PD9**. CubeMX may propose
  PB10/PB11; click PD8 → USART3_TX and PD9 → USART3_RX.
- Baud Rate **2000000**, Word Length 8 Bits, Parity None, Stop Bits 1, Data Direction Receive and Transmit,
  Over Sampling 16 Samples, Hardware Flow Control None, FIFO mode Disable.

**4. Clock Configuration (480 MHz; needs silicon revision V, which the NUCLEO-H743ZI2 has; rev Y is limited to 400 MHz)**
- **PLL1:**
  - Input HSE 8 MHz; PLL Source Mux = HSE.
  - DIVM1 = 1 → 8 MHz reference (PLL1RGE 8–16 MHz), DIVN1 = 120 → VCO 960 MHz (wide VCO range).
  - DIVP1 = 2 → **480 MHz**, DIVQ1 = 4, DIVR1 = 2.
- **System:**
  - System Clock Mux = PLLCLK, D1CPRE = /1 → **CPU 480 MHz**.
  - HPRE = /2 → **AXI/AHB 240 MHz**.
  - D1PPRE, D2PPRE1, D2PPRE2, D3PPRE = /2 → **APB1..4 at 120 MHz**.
- **USART3 clock mux:** PCLK1 at 120 MHz. Then BRR = 120 MHz / 2 Mbaud = 60, so 2 Mbaud is exact.
- **Power:**
  - Supply source = **PWR_LDO_SUPPLY** (the H743 has no SMPS).
  - Voltage scaling **VOS0**. CubeMX selects it when 480 MHz is entered; the generated code enables ODEN/VOS0.
- **Flash latency:** CubeMX sets FLASH_LATENCY_4 (WRHIGHFREQ = 2) for 240 MHz AXI at VOS0. Keep it.

**5. Project Manager**
- Toolchain/IDE = STM32CubeIDE.
- Linker Settings: **Minimum Heap Size 0x2000**, **Minimum Stack Size 0x4000**.
- Code Generator: "Generate peripheral initialization as a pair of .c/.h files" is optional.
- Generate the code.

**6. Add the sources**
- Project → Properties → C/C++ General → Paths and Symbols → Source Location → **Link Folder**:
  - `rf_modulus/c/core`
  - `rf_modulus/c/stm32`. Exclude `stm32/sim` and `stm32/stub` from the build: right-click → Resource
    Configurations → Exclude from Build.
- Includes (GNU C): add `rf_modulus/c/core` and `rf_modulus/c/stm32`. **Do not** add `stm32/stub`: its
  `main.h` would shadow the CubeMX `main.h`.
- Symbols: `TE_PROFILE` (per-stage DWT timing on SWV; optional). `TE_CHOL_F32` is the optional fast mode (§3.3).
- C/C++ Build → Settings → MCU GCC Compiler → Optimization: **-O2** (Optimize more). Do not use -Ofast or
  -ffast-math: NaN/inf checks and the reference rounding depend on IEEE semantics.
- Floating-point: CubeIDE's default for the H7 is `-mfpu=fpv5-d16 -mfloat-abi=hard`. Keep it; the double
  precision FPU is needed by the estimator. Runtime library: newlib-nano without float printf (the logs use
  integers). `libm` is linked by default.
- In `stm32/app_config.h`, check `APP_UART` (`huart3`), `APP_BANK` (`TE_BANK_MID`), `APP_SWO_HZ` (2 MHz) and
  `APP_ITM_LOG`.

**7. `main.c`** (CubeMX user sections only, so code generation keeps them):

```c
/* USER CODE BEGIN Includes */
#include "app_main.h"
/* USER CODE END Includes */
...
  /* USER CODE BEGIN 2 */
  app_init();                 /* D2 SRAM clocks, DWT cycle counter, SWO, banner */
  /* USER CODE END 2 */
  /* USER CODE BEGIN WHILE */
  app_run();                  /* protocol loop, never returns */
  while (1)
  {
```

**8. Linker script**
- Open `STM32H743ZITX_FLASH.ld` and paste the three output sections from `stm32/linker_fragment.ld` inside
  `SECTIONS { }`, after `.bss`.
- Prefer `.data`, `.bss` and `._user_heap_stack` in **DTCMRAM**. Older CubeIDE versions do this by default;
  newer ones use `RAM_D1`. In that case change `>RAM_D1` to `>DTCMRAM` for these three sections (`.data`:
  `>DTCMRAM AT> FLASH`) and set `_estack = ORIGIN(DTCMRAM) + LENGTH(DTCMRAM);`.
- Leaving them in RAM_D1 also links, but the per-line working set then goes through the D-cache.
- After building, Build Analyzer (or `arm-none-eabi-size -A`) must show:
  - `.axisram_bss` @0x24000000
  - `.dma_buffer` @0x30000000
  - `.sram_d2_bss` @0x30002000
  - `.bss` in DTCM

## 8. Flashing and debugging (ST-LINK V3E)

- **CubeIDE:** Run → Debug As → STM32 C/C++ Application. The defaults (ST-LINK GDB server, SWD) are fine.
  Run → Run As flashes and starts the program.
- **Command line** (STM32CubeProgrammer, `...\STM32CubeProgrammer\bin` on PATH):
  ```
  STM32_Programmer_CLI -c port=SWD -w Debug\<project>.elf -v -rst
  ```
  `-w` writes, `-v` verifies and `-rst` resets. If the core sleeps or the option bytes are odd, add `mode=UR`
  (connect under reset).
- **SWV/ITM printf:**
  - Debug Configuration → Debugger tab: Serial Wire Viewer **Enable**, Core Clock **480.0 MHz**, SWO Clock
    **2000 kHz** (= `APP_SWO_HZ`).
  - Start debugging, then Window → Show View → SWV → **SWV ITM Data Console** → Configure Trace: tick ITM
    stimulus port 0 → **Start Trace** → Resume.
  - `__io_putchar` → `ITM_SendChar` is defined in `app_main.c`. CubeIDE's `syscalls.c` `_write` calls it.
  - `app_swo_init()` also programs the H7 SWO path itself (DBGMCU trace clock, SWTF funnel, SWO prescaler
    and NRZ, PB3 AF0), so SWV also works with CubeProgrammer's SWV window.
  - Without a debugger attached, `ITM_SendChar` returns immediately.
- **Typical SWV output after an acquisition:**
  ```
  TE firmware (te_core 1.0.0): 480 MHz, bank 2, arenas line 61440 / map 143360 / est 337920 bytes
  TE: err 0  M 225  c 1989 mm/s [1964, 2014]  E 11870 Pa  xcorr 2004 mm/s  status 0x3f
  TE: RF stage ... us (... us/line), estimation ... us
  TE: [us] IQ .. align .. disp .. maps .. bank .. noise .. gram .. cue .. jk .. xcorr .. (chol 172)
  ```
- **Then on the PC:** `python tools\te_send.py ..\testdata\rf_n160_c2.bin --nl 160 --port COMx --check ..\testdata --dump e.f32`
  The ST-LINK VCP appears as "STMicroelectronics STLink Virtual COM Port (COMx)".

## 9. Validation

**Host harness** (`host\build_host.ps1 -Test`, i.e. `build\te_host.exe --test ..\testdata`):
- For every case, it runs the C RF pipeline end to end (`e2e`). It also runs the estimator alone on the
  reference strain map (`est(ref e)`), which separates RF-stage differences from estimator differences.
- It checks every intermediate against the reference files: P, u, e, z, t, fbar; A and B per bank; Cz and Ct;
  and c / CI / jackknife / noise-CI / E / XCorr per bank.
- Tolerances are from SPEC §6. For E, the tolerance is propagated from c: 2·3ρc·tol/1000.

Result, **float32 maps (as on the MCU): 440 PASS, 0 FAIL.** The f64 diagnostic build also gives 440 PASS;
its c differences are ≤ 4e-13.

| group | check | metric | max over 4 cases × banks | tolerance |
|---|---|---|---|---|
| RF | fbar | \|Δ\| MHz | 4.7e-9 | 1e-6 |
| RF | z grid, t axis | max \|Δ\| | 0 | 1e-12 |
| RF | probe track P | max \|Δ\| mm | 3.0e-8 | 1e-4 |
| RF | displacement u | max\|Δ\|/max\|u\| | 1.0e-6 | 1e-3 |
| RF | strain e | max\|Δ\|/max\|e\| | 9.9e-7 | 1e-3 |
| e2e | A / B (compact, mid, full) | rel. L2 | 7.6e-7 / 7.5e-8 | 1e-3 |
| e2e | Cz / Ct | rel. Frobenius | 1.1e-6 / 1.6e-16 | 1e-3 |
| e2e | c (W1-CUE, all banks) | \|Δ\| m/s | 1.3e-7 | 1e-3 |
| e2e | CI lo / hi | \|Δ\| m/s | 4.8e-7 / 2.5e-7 | 5e-3 |
| e2e | se_jk / c_jk | \|Δ\| m/s | 1.3e-7 / 2.8e-7 | 5e-3 / 1e-3 |
| e2e | noise-only CI lo / hi | \|Δ\| m/s | 1.3e-7 / 1.4e-7 | 5e-3 |
| e2e | E / E_lo / E_hi | \|Δ\| kPa | 3.3e-6 / 1.1e-5 / 6.3e-6 | ≥ 1.2e-2 |
| e2e | XCorr c / lo / hi | \|Δ\| m/s | 2.6e-8 / 3.2e-8 / 2.1e-8 | 1e-3 / 5e-3 |
| e2e | M, n_jk, w1_ok, xcorr_ok, window_ok | exact | 0 | 0 |
| est(ref e) | A / B | rel. L2 | 1.6e-8 / 6.9e-9 | 1e-3 |
| est(ref e) | c / CI ends | \|Δ\| m/s | 4.0e-9 / 1.4e-8 | 1e-3 / 5e-3 |

**c [95 % CI] in m/s.** The C and Python values agree to the digits shown; |Δc| ≤ 1.3e-7.

| case | c_true | compact | mid | full |
|---|---|---|---|---|
| n160_c2 | 2.0 | 1.9678 [1.9363, 1.9993] | 1.9892 [1.9641, 2.0143] | 1.9907 [1.9671, 2.0143] |
| n120_c2 | 2.0 | 1.9936 [1.8897, 2.0974] | 2.0085 [1.9796, 2.0373] | 2.0123 [1.9970, 2.0277] |
| n160_c1 | 1.0 | 0.9951 [0.9231, 1.0671] | 0.9908 [0.9735, 1.0081] | 0.9933 [0.9814, 1.0051] |
| n120_c4 | 4.0 | 4.1389 [3.8996, 4.3782] | 4.0534 [3.9507, 4.1560] | 4.0457 [3.9245, 4.1669] |

The full per-check table is in `build/harness_table.md` and the log in `build/harness_f32.txt`.

**Firmware emulation.** `build\fw_sim.exe` is `stm32/app_main.c` compiled for the host, with a HAL shim that
maps the UART to stdin/stdout and completes the DMA lazily. `tools\te_send.py --emulate` drives it through
exactly the SPEC §4 byte stream. Mid bank:

| case | c, CI ends, se_jk, E, xcorr, fbar | status | CRC | 'D' strain map vs reference |
|---|---|---|---|---|
| n160_c2 | PASS (\|Δc\| 3.7e-9, f32 packet) | 0x0f | OK | 3.6e-7 rel |
| n120_c2 | PASS (1.1e-7) | 0x0d | OK | 4.2e-7 rel |
| n160_c1 | PASS (3.7e-9) | 0x0d | OK | 3.7e-7 rel |
| n120_c4 | PASS (2.0e-7) | 0x0f | OK | 9.9e-7 rel |

The blocking-RX variant (`fw_sim_blocking.exe`, `APP_RX_DMA` = 0) gives the same results.

Protocol edge cases checked:
- `'D'` before any acquisition → (0, 0).
- Wrong version → NAK.
- Ns = 4096 → NAK.
- Ns = 1024 → NAK (grid outside the RF range).
- After a NAK, garbage bytes followed by a valid header → normal acquisition.

**Cortex-M7 compile** (`stm32\build_stm32_check.ps1`; zig cc / clang, target thumbv7em hard-float,
`-mcpu=cortex_m7+fp_armv8d16` = FPv5-D16):
- All 7 objects, plus `te_est.c` with `-DTE_CHOL_F32`, compile **warning-free** with
  `-std=c99 -O2 -Wall -Wextra -Werror -Wdouble-promotion -Wshadow`.
- There are **no soft-float helper calls** (asserted on the generated assembly). Static instruction counts:
  vfma.f64 595, vmul.f64 312, vdiv.f64 193, vsqrt.f64 19, vfma.f32 50.
- Flash: 54,212 B. Static RAM: 551,798 B.
- Link test of the linker fragment with ld.lld: section addresses as in §4.

This checks the compile only; it is not a firmware build. The real build uses arm-none-eabi-gcc in CubeIDE
with ST's HAL. `app_main.c` is compiled against `stm32/stub/main.h`, which declares the same HAL/CMSIS
subset with the same signatures.

**Machine stability (affected this work).** The development PC is an i9-13900K with old microcode (0x11E,
before the Vmin-shift fixes). It crashes programs at random on its P-cores.
- Here, clang (inside `zig cc`) crashed intermittently with 0xC0000005 / "clang frontend command failed due
  to signal", in up to 4 consecutive attempts on `te_est.c`.
- Both build scripts therefore retry a crashed compile pinned to the E-cores (affinity mask 0xFFFF0000,
  restored afterwards). Real diagnostics fail immediately.
- A failure counts as real only if it reproduces on the E-cores:
  `cmd /c start /b /wait /affinity FFFF0000 "" <exe> <args>`.
- The harness was re-run pinned to the E-cores. It gave **440 PASS and a byte-identical result table**
  (449 lines, 0 differences), so none of the numbers above are affected by the instability.
- No harness run ever failed or differed. Only compiler processes crashed.

## 10. Limitations and next steps

1. **Not yet measured on hardware.** All MCU times in §5.2 are estimates. Flash the board and read
   `ms_rf_stage` and `ms_estimation` from the result packet, and the per-stage times from SWV.
2. **Mid estimation time** (about 1–3 s estimated) is dominated by about 170 Cholesky factorisations of a
   225×225 matrix streamed from AXI SRAM. Options, roughly in order of payoff:
   - `TE_CHOL_F32`: implemented and validated, about 2× faster.
   - A blocked, cache-tiled Cholesky so the 203 KB triangle is not streamed once per row: estimated 1.5–2×.
   - Put the work matrix of mid Nl = 120 (90 KB double / 45 KB float) in DTCM by overlaying it on the line
     arena, which is idle during `te_finish`.
   - Warm-start the jackknife Brent fits from the full-sample θ. That would cut about 60 % of the evaluations
     but no longer mirrors `te_ref` evaluation by evaluation.
3. **Real-time acquisition at 2 kHz PRF** needs the RF stage below 0.5 ms per line (estimated 0.7–0.9 ms).
   Options:
   - mix first, then a real symmetric 31-tap filter (halves the IQ multiply-adds);
   - put `iq_line` and `shift_eval` in ITCM;
   - use CMSIS-DSP `arm_fir_f32` or SIMD;
   - use 2 accumulators per output to break the VFMA latency chain. That changes the summation order
     (rounding level only).
4. **RF front end:** a product needs an ADC front end instead of the UART, e.g. a parallel ADC via
   FMC/DCMI or SPI/SAI with MDMA into D2 SRAM, triggered per A-line. `te_push_line()` is already the
   per-line hook.
5. **Throughput of the validation link:** at 2 Mbaud the link is 3.3 s per 160-line acquisition. The ST-LINK
   V3 VCP supports higher rates if both sides are changed (e.g. 4 Mbaud needs BRR = 30 at PCLK1 120 MHz).
6. **Full bank** is host-only (1.48 MB). The noise-only CI is host-only (it needs an extra M² doubles).
7. **Watchdog / fault handling** is not included (IWDG, HardFault reporting): add them per product rules.
8. **No unit test on target yet.** `te_core` is portable C99, so the same harness could run on the target
   over semihosting or the UART, with test vectors in QSPI or streamed.

## 11. Problems found in the spec or reference (status: all resolved)

Resolution summary:
- Items 1, 2, 4 and 5: SPEC §4, §5 and the machine note were updated.
- Item 3: fixed in all three implementations: `te_ref.py`, `te_estimate.m` and `te_est.c`.
  - The fix skips groups with no moments.
  - `manifest.json` was regenerated by `python_ref/refresh_expected.py`.
  - Only the compact estimates changed (n_jk 5 → 3, wider CI).
- Validation after the fix:
  - C harness: 440/440 PASS, and 392/392 PASS with `TE_CHOL_F32`.
  - MATLAB/Octave `run_tests`: 180/180 PASS.
  - MATLAB pack → `fw_sim.exe` → MATLAB unpack round trip: CRC ok, result identical to the manifest.

1. **CRC byte order is unspecified** in SPEC §4. This implementation sends the CRC-16 as **little-endian**
   u16 after the payload, consistent with the other fields, over the 52 payload bytes only (not `"TERS"`).
   *Resolved: now stated in SPEC §4; MATLAB `te_stm32_unpack` does the same (cross-checked).*
2. **Status bits:** SPEC defines bits 0..3. The reference also reports "noise model separable" and "XCorr
   window ok". They are masked by default (`APP_STATUS_EXT_BITS` = 0).
   *Resolved: SPEC §4 now defines them as optional bits 4 and 5.*
3. **Jackknife with empty groups (compact bank):** *Resolved (see above). Original report:*
   - Groups 0 and 4 contain no moments, because the compact depth centres (h = 7 and 12 mm) don't fall in the
     first and last 8 mm slices of 25–65 mm.
   - `te_ref` only skips a group when fewer than 4 moments would remain, so deleting an empty group refits all
     moments. c_j = c (see `c_jk` in the manifest: the first and last values equal c for every compact case).
   - These two dummy replicates are counted in J = 5. That deflates se_jk and uses t with 4 degrees of
     freedom instead of 2, so the compact CI is too narrow.
   - Mirrored as is. Suggested fix: skip groups with no moments (`(~mk).sum() == 0`).
4. **SPEC §5** still says "compact-bank moment covariances (double, M ≤ 128)" while mid (M = 225) is now
   recommended. The packed in-place scheme needs 203 KB in double for M = 225, the same as the float32 full
   matrix quoted in SPEC. *Resolved: SPEC §5 updated.*
5. **SPEC §5 "Python note"** attributes the crashes to NumPy AVX2 kernels. Per the lead, the cause is the
   CPU (i9-13900K microcode), as described in §9. *Resolved: the SPEC note was corrected.*
6. **Note, not a defect: the XCorr validity flag** is false on two test cases (n120_c2, n160_c1: status
   0x0d). The cause is the window rule roi_z_max/c + 20 ms > t_end, and it is reproduced. With n_pre = 20, the
   comparator can only be valid when
   - c > 2.2 m/s for 120 lines (t_end = 49.5 ms);
   - c > 1.3 m/s for 160 lines (t_end = 69.5 ms).

## 12. Files (rf_modulus/c/)

| path | purpose |
|---|---|
| `core/te_core.h`, `core/te_internal.h` | API, types; internal helpers |
| `core/te_cfg.c`, `te_rf.c`, `te_map.c`, `te_est.c`, `te_xcorr.c`, `te_util.c` | portable C99 core (no malloc) |
| `host/te_host.c` | harness (`--test`), CLI (`te_host rf.bin Nl [options]` → JSON), `--mem` |
| `host/build_host.ps1` | builds te_host.exe (float32 maps), te_host_f64.exe, te_host_cf32.exe, fw_sim.exe, fw_sim_blocking.exe; `-Test` runs the harness |
| `stm32/app_main.c`, `app_main.h`, `app_config.h` | firmware application (HAL), configuration |
| `stm32/linker_fragment.ld` | output sections for AXI SRAM, D2 SRAM, DMA buffer |
| `stm32/build_stm32_check.ps1` | cortex-m7 warning/FPU/size check + linker-fragment link test |
| `stm32/stub/main.h` | HAL/CMSIS declaration subset (compile check and simulation only; not for CubeIDE) |
| `stm32/sim/hal_sim.c` | host HAL shim (UART on stdin/stdout) for fw_sim |
| `tools/te_send.py` | PC side of the protocol (pyserial), `--emulate`, `--check`, `--dump` |
| `tools/elf_size.py` | ELF section/symbol size report and `--map` of a linked image |
| `build/` | outputs: harness logs/tables, m7 objects/asm, link_test.elf |
