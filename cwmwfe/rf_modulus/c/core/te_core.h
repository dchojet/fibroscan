/*
 * te_core.h - RF -> shear-wave speed -> Young's modulus (transient elastography), portable C99.
 *
 * Normative reference: rf_modulus/python_ref/te_ref.py (+ core.py, comparators.py). See SPEC.md.
 *
 * Streaming use (no RF frame is stored):
 *     te_cfg_t cfg;  te_cfg_default(&cfg);  cfg.bank = TE_BANK_MID;
 *     te_mem_req_t rq;  te_mem_required(&cfg, ns, nl, &rq);      -> bytes for the 3 memory regions
 *     te_mem_t mem = { line_buf, rq.line_bytes, map_buf, rq.map_bytes, est_buf, rq.est_bytes };
 *     te_init(&ctx, &cfg, ns, nl, &mem);
 *     for (n = 0; n < nl; n++) te_push_line(&ctx, rf_line_n);   (IQ, alignment, phase map, fc sums)
 *     te_finish(&ctx, &res);                                     (u, strain, baseline, W1-CUE, xcorr, E)
 *
 * Memory is always caller-provided (no malloc). Three regions so that they can be placed in different
 * RAMs on the MCU:
 *   line : per-line working set (full-rate IQ of the current line, reference/previous aligned lines,
 *          mixer table). Hot during streaming, dead after the last te_push_line.     (DTCM on STM32H7)
 *   map  : phase/displacement map and strain map (nz x nl), probe track, small per-depth state.
 *   est  : estimation workspace (test-function bank, moments, Gram matrices, packed Cholesky).
 *          Only used inside te_estimate(); may alias the 'line' region (line data is dead by then).
 *          S_AA/S_BB/S_AB (M x M) are never stored: Cov g(theta) is formed entry by entry from the
 *          1-D Gram matrices into ONE packed lower-triangular work matrix (M(M+1)/2 doubles,
 *          Cholesky in place; jackknife subsets reuse it). M = 225 (mid, 160 lines) -> 203 KB.
 *
 * Precision: maps and the per-line RF stage in te_real (float32; define TE_MAP_DOUBLE for a float64
 * diagnostic build), estimation (bank, moments, noise model, GMM/Cholesky, Brent) in double.
 * Option TE_CHOL_F32: Cov g work matrix + Cholesky in float32 (half the memory, faster on the M7;
 * |dc| <= 4e-5 m/s vs the reference on testdata; the optional noise-only CI is then unavailable).
 */
#ifndef TE_CORE_H
#define TE_CORE_H

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define TE_CORE_VERSION "1.0.0"

#ifdef TE_MAP_DOUBLE
typedef double te_real;
#else
typedef float te_real;
#endif

/* return codes */
enum {
    TE_OK = 0,
    TE_ERR_ARG = -1,      /* invalid argument / configuration */
    TE_ERR_MEM = -2,      /* caller-provided region too small */
    TE_ERR_GRID = -3,     /* output depth grid + Loupas window exceeds the RF depth range */
    TE_ERR_STATE = -4,    /* call out of sequence */
    TE_ERR_BANK = -5      /* empty test-function bank (ROI too small) */
};

/* test-function banks (te_ref.BANKS):  full    hz (4,7,12) x ht (3,6,10)   M = 555 / 375 (160 / 120 lines)
                                         mid     hz (4,7,12) x ht (6,10)     M = 225 / 150  (MCU, recommended)
                                         compact hz (7,12)   x ht (6,10)     M =  90 /  60  (MCU, fast)      */
enum { TE_BANK_CFG = -1, TE_BANK_FULL = 0, TE_BANK_COMPACT = 1, TE_BANK_MID = 2 };
enum { TE_DISP_REF = 0, TE_DISP_INCREMENTAL = 1 };

/* status word (protocol bits 0..3 as in SPEC section 4; bits 4.. are extensions) */
#define TE_ST_W1_OK      0x0001u  /* W1-CUE minimum strictly inside the speed grid             */
#define TE_ST_XCORR_OK   0x0002u  /* xcorr estimate valid and record long enough               */
#define TE_ST_CI_OK      0x0004u  /* jackknife CI valid (>= 3 finite delete-one-group fits)     */
#define TE_ST_BASELINE   0x0008u  /* pre-push baseline present (>= 4 lines with t < 0, median   */
                                  /* subtraction applied)                                       */
#define TE_ST_NOISE_SEP  0x0010u  /* separable (Matern) noise model from >= 8 baseline lines    */
#define TE_ST_XC_WINDOW  0x0020u  /* xcorr: roi_z_max / c + 20 ms <= t_end                      */

#define TE_MAX_H   4              /* max test-function scales per axis                          */
#define TE_MAX_JK  10             /* max jackknife groups (t table up to 9 dof)                 */
#define TE_NGRID   20             /* CUE speed grid size                                        */

typedef struct {
    /* acquisition (ASSUMPTIONS: replace by the device values) */
    double fs_mhz;          /* RF sampling rate                          20.0  */
    double f0_mhz;          /* transducer centre frequency               3.5   */
    double c_us;            /* speed of sound, mm/us                     1.54  */
    double prf_khz;         /* A-line rate                               2.0   */
    double z0_mm;           /* depth of RF sample 0                      0.0   */
    int    n_pre;           /* lines before the push (t < 0)             20    */
    /* processing */
    int    dec;             /* IQ decimation                             4     */
    int    lpf_taps;        /* IQ low-pass length (odd)                  31    */
    double lpf_cut_mhz;     /* IQ low-pass cut-off                       2.0   */
    double loupas_half_mm;  /* Loupas depth half-window                  1.0   */
    double strain_half_mm;  /* strain LS half-window                     2.5   */
    double z_out[3];        /* output grid start, stop, step (mm)        20,70,0.5 */
    double roi_z[2];        /* estimation ROI (mm)                       25,65 */
    double roi_t_max;       /* time ROI = [0, min(roi_t_max, t_end)] ms  90    */
    int    bank;            /* TE_BANK_FULL / TE_BANK_MID / TE_BANK_COMPACT    */
    int    disp;            /* TE_DISP_REF (default) / TE_DISP_INCREMENTAL     */
    double lam;             /* CUE shrinkage                             0.1   */
    int    q;               /* test-function order                       6     */
    double rho;             /* density kg/m^3                            1000  */
    int    jk_groups;       /* jackknife depth groups                    5     */
    /* rigid-motion alignment */
    int    n_cand;          /* candidates P + j*lambda/2, j = -n_cand..n_cand   2   */
    int    n_fine;          /* phase refinement steps per candidate             2   */
    double margin_mm;       /* depth margin excluded from the correlation       1.5 */
    /* optional outputs */
    int    want_noise_ci;   /* also compute the noise-only (many-moment sandwich) CI (lo_noise,
                               hi_noise); needs M*M extra doubles in the est region            */
} te_cfg_t;

typedef struct {
    size_t line_bytes, map_bytes, est_bytes;
    int nd, nz, kz, kt, M;   /* decimated samples, output depths, z/t functions, moments */
} te_mem_req_t;

typedef struct {
    void  *line; size_t line_bytes;
    void  *map;  size_t map_bytes;
    void  *est;  size_t est_bytes;
} te_mem_t;

/* profiling (only filled when compiled with -DTE_PROFILE; the integrator supplies te_prof_now()) */
enum { TE_P_IQ, TE_P_ALIGN, TE_P_DISP, TE_P_MAPS, TE_P_BANK, TE_P_NOISE, TE_P_GRAM, TE_P_CUE,
       TE_P_NCI, TE_P_JK, TE_P_XCORR, TE_P_N };
typedef struct {
    uint64_t ticks[TE_P_N];
    uint32_t q_evals;        /* CUE objective evaluations (Cholesky factorisations) */
    uint64_t q_entries;      /* Cov g(theta) entries formed in those evaluations (op count)        */
    uint64_t q_fma;          /* double multiply-adds of their Cholesky + triangular solve (op count) */
} te_prof_t;
#ifdef TE_PROFILE
extern uint32_t te_prof_now(void);    /* free-running counter (e.g. DWT->CYCCNT, QPC) */
#endif

typedef struct {
    unsigned status;         /* TE_ST_* */
    int    n_samples, n_lines, n_depths, n_base, bank, M;
    double fbar_mhz;         /* mean RF frequency of line 0 */
    double probe_max_mm;     /* max |P| */
    double roi_t[2];
    /* W1-CUE (final estimate) */
    int    w1_ok;
    double c, lo, hi;        /* m/s ; lo/hi = jackknife 95 % CI */
    double se_jk;
    int    n_jk;
    double c_jk[TE_MAX_JK];
    int    ci_ok;
    double lo_noise, hi_noise;   /* NaN unless cfg.want_noise_ci */
    int    noise_white;          /* 1: white-noise fallback (fewer than 8 baseline lines) */
    double E, E_lo, E_hi;        /* kPa */
    int    k_grid;               /* index of the best grid speed */
    /* noise model (separable Matern fit) */
    double ell_z, nu_z, ell_t, nu_t;   /* nu = INFINITY for the Gaussian member */
    /* XCorr-TOF */
    double xc_c, xc_lo, xc_hi, xc_E, xc_E_lo, xc_E_hi;
    int    xc_ok, xc_window_ok;
} te_result_t;

typedef struct {
    te_cfg_t cfg;
    int ns, nl, nd, nz, nb;  /* samples/line, lines, decimated samples, output depths, baseline lines */
    int n_in;                /* lines pushed so far */
    int state;               /* 1 streaming, 2 maps ready */
    /* derived constants */
    double dz_rf, fbar, half_wl, k_ph, fdec;
    int k_lo, k_hi;          /* alignment correlation range [k_lo, k_hi) of decimated samples */
    int hw_l, hw_s;          /* Loupas / strain half windows (samples) */
    /* line region */
    te_real *rff, *mix, *hc, *Y, *A0, *Aprev, *Cb, *Ct;
    /* map region */
    te_real *ph;             /* nz x nl row-major: unwrapped phase while streaming, displacement u (mm)
                                after te_finish_maps */
    te_real *e;              /* nz x nl row-major: strain (after baseline subtraction) */
    double *P;               /* probe (rigid) displacement per line, mm */
    double *z, *t;           /* output depths (mm), slow time (ms) */
    double *fcacc;           /* nz complex: lag-1 depth autocorrelation sums (local centre freq.) */
    double *unw_prev, *unw_cum;  /* nz: previous wrapped angle, cumulative unwrap correction */
    double *fc;              /* nz: local centre frequency (MHz), set by te_finish_maps */
    double *scr;             /* nl: scratch (baseline medians) */
    int *ki;                 /* nz: decimated sample index of each output depth */
    /* est region */
    unsigned char *est; size_t est_cap;
    /* outputs of the last te_estimate (pointers into est; valid until the next call) */
    const double *A, *B;     /* W1 moments (M) */
    int M, kz, kt;
    const double *noise_s;   /* nz: depth scale s_i (Cz = s_i s_j rho_z(|i-j|)) */
    const double *noise_rz;  /* nz: depth correlation by lag */
    const double *noise_rt;  /* nl: time correlation by lag  (Ct = toeplitz(noise_rt)) */
    te_prof_t prof;
} te_ctx_t;

/* defaults of te_ref.DEFAULT (bank = full); the MCU firmware sets bank = TE_BANK_MID (or COMPACT) */
void te_cfg_default(te_cfg_t *cfg);

/* bytes needed in each region for cfg.bank (call twice and take the max to allow both banks) */
int te_mem_required(const te_cfg_t *cfg, int ns, int nl, te_mem_req_t *req);

int te_init(te_ctx_t *ctx, const te_cfg_t *cfg, int ns, int nl, const te_mem_t *mem);
int te_push_line(te_ctx_t *ctx, const int16_t *line);      /* ns samples of the next A-line */
int te_finish_maps(te_ctx_t *ctx);                         /* u, strain, baseline subtraction */
int te_estimate(te_ctx_t *ctx, int bank, te_result_t *res);/* bank: TE_BANK_CFG or explicit */
int te_finish(te_ctx_t *ctx, te_result_t *res);            /* te_finish_maps + te_estimate(cfg) */

/* test hook: replace the strain map (row-major nz x nl, float64) before te_estimate */
int te_load_strain(te_ctx_t *ctx, const double *e);

/* shortest decimal (<= 9 significant digits) that rounds to f, as a double
   (the protocol header carries float32; 1.54f -> 1.54 exactly as the PC-side double) */
double te_f32_decimal(float f);

const char *te_strerror(int err);

#ifdef __cplusplus
}
#endif
#endif /* TE_CORE_H */
