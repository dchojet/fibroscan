/* te_internal.h - internal helpers shared by the te_*.c files (not part of the public API). */
#ifndef TE_INTERNAL_H
#define TE_INTERNAL_H

#include "te_core.h"
#include <math.h>
#include <string.h>

#define TE_PI     3.14159265358979323846
#define TE_NAN    ((double)NAN)       /* NAN / INFINITY are float constants in C99 */
#define TE_INF    ((double)INFINITY)
#define TE_ALIGN  32u                 /* region sub-allocation alignment (cache line) */

#ifdef TE_PROFILE
#define TE_T0(v)          uint32_t v = te_prof_now()
#define TE_T1(ctx, st, v) ((ctx)->prof.ticks[st] += (uint32_t)(te_prof_now() - (v)))
#else
#define TE_T0(v)          (void)0
#define TE_T1(ctx, st, v) (void)0
#endif

#ifdef TE_MAP_DOUBLE
#define TE_ATAN2(y, x) atan2((y), (x))
#else
#define TE_ATAN2(y, x) atan2f((y), (x))
#endif

/* bump allocator over a caller-provided region; base == NULL -> dry run (size counting only) */
typedef struct {
    unsigned char *base;
    size_t cap, off;
    int fail;
} te_arena_t;

void *te_take(te_arena_t *a, size_t bytes);
#define TE_TAKE(a, type, n) ((type *)te_take((a), sizeof(type) * (size_t)(n)))

/* utilities (te_util.c) */
double te_kth(double *a, int n, int k);            /* k-th smallest, partially reorders a      */
double te_median(double *a, int n);                /* numpy.median semantics (NaN -> NaN)      */
double te_np_mod(double a, double b);              /* numpy floating mod (sign of divisor)     */
double te_unwrap_corr(double dd);                  /* numpy.unwrap correction for one step     */
int    te_support_centers(double lo, double hi, double h, double step_frac, double *out);
void   te_linspace(double a, double b, int n, double *out);

/* layout (te_cfg.c) */
typedef struct {
    int nz, kz, kt, M, nhz, nht;
    double hz[TE_MAX_H], ht[TE_MAX_H];
    double roi_t1;
} te_bankdim_t;
int  te_out_grid(const te_cfg_t *cfg, double *z);  /* returns count, writes z if non-NULL */
int  te_bank_dims(const te_cfg_t *cfg, int bank, int nl, const double *t, te_bankdim_t *bd);
size_t te_est_bytes(const te_cfg_t *cfg, int nz, int nl, int nb, const te_bankdim_t *bd);

/* stages */
void te_rf_line(te_ctx_t *c, const int16_t *line);                   /* te_rf.c   */
void te_maps(te_ctx_t *c);                                           /* te_map.c  */
int  te_est_run(te_ctx_t *c, int bank, te_result_t *res);            /* te_est.c  */
void te_xcorr(const te_ctx_t *c, double roi_t1, double *tmp,         /* te_xcorr.c */
              double *cc, double *lo, double *hi, int *ok);

#endif
