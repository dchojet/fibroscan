/* te_est.c - estimation on the strain map (te_ref.estimate):
 *   test-function bank (core.build_bank), W1 moments (core.moments), separable noise covariance with
 *   Matern fits (core.estimate_noise_cov), Kronecker Gram matrices (core.propagate_cov), W1-CUE grid +
 *   bounded Brent (core.gmm_cue / scipy 'bounded'), noise-only CI (core.gmm_variance), delete-one-group
 *   jackknife CI, XCorr-TOF (te_xcorr.c), E = 3 rho c^2.
 *
 * Memory: S_AA, S_BB, S_AB (M x M) are never formed. Cov g(theta) entries are generated from the 1-D Gram
 * matrices  Gz_XY = Pz_X' Cz Pz_Y (kz x kz) and Gt_XY = Pt_X' Ct Pt_Y (kt x kt):
 *     S_XY[m][n] = Gz_XY[iz_m][iz_n] * Gt_XY[it_m][it_n]
 * directly into one packed lower-triangular matrix that is factorised in place. */
#include "te_internal.h"

/* Storage/arithmetic type of the Cov g work matrix and its Cholesky factor. Default double (validated
 * against the reference). -DTE_CHOL_F32: float32 (half the memory, ~3x faster on the Cortex-M7 FPU,
 * accuracy impact reported in docs/STM32_design.md; the optional noise-only CI is not available). */
#ifdef TE_CHOL_F32
typedef float te_lreal;
#define TE_LSQRT(x) sqrtf(x)
#else
typedef double te_lreal;
#define TE_LSQRT(x) sqrt(x)
#endif

static const double T975[10] = {0.0, 12.7062, 4.3027, 3.1824, 2.7764, 2.5706, 2.4469, 2.3646, 2.3060, 2.2622};

#define MAX_LAG_T 40
#define MAX_LAG_Z 20

typedef struct {
    te_ctx_t *c;
    int nz, nt, nb, kz, kt, M, nci;
    double lam, roi_t1;
    double *pz0, *pz1, *pt0, *pt1;      /* [k][n] test functions x quadrature weights */
    int *zlo, *zhi, *tlo, *thi;         /* support [lo, hi) */
    double *zc, *tc;                    /* centres */
    double *A, *B;                      /* moments (M) */
    double *tmp; size_t ntmp;           /* scratch */
    double *gzaa, *gzbb, *gzab, *gtaa, *gtbb, *gtab;
    double *s, *rz, *rt;                /* noise model */
    te_lreal *L, *dinv;                 /* packed lower work matrix M(M+1)/2, 1/L_ii (M) */
    double *r;                          /* solve vector (M) */
    double lsc;                         /* TE_CHOL_F32: scale of the work matrix (1 otherwise) */
    int *idx, *siz, *sit, *grp;         /* subset index list, its z/t function indices, jackknife groups */
    double *F, *v1;                     /* noise CI: M x M, M */
    unsigned nq;
} est_t;

static size_t tmp_doubles(int nz, int nt, int nb, int kz, int kt)
{
    size_t m = (size_t)2 * nz * kt, v;
    v = (size_t)kt * nt;              if (v > m) m = v;
    v = (size_t)kz * nz;              if (v > m) m = v;
    v = (size_t)2 * nz * (nb > 1 ? nb : 1); if (v > m) m = v;
    v = (size_t)4 * nt + nz;          if (v > m) m = v;
    v = (size_t)(nz > nt ? nz : nt);  if (v > m) m = v;
    return m;
}

static void est_layout(te_arena_t *a, est_t *E, int nz, int nt, int nb, int kz, int kt, int nci)
{
    int M = kz * kt;
    E->nz = nz; E->nt = nt; E->nb = nb; E->kz = kz; E->kt = kt; E->M = M; E->nci = nci;
    E->pz0 = TE_TAKE(a, double, (size_t)kz * nz);
    E->pz1 = TE_TAKE(a, double, (size_t)kz * nz);
    E->pt0 = TE_TAKE(a, double, (size_t)kt * nt);
    E->pt1 = TE_TAKE(a, double, (size_t)kt * nt);
    E->zlo = TE_TAKE(a, int, kz); E->zhi = TE_TAKE(a, int, kz);
    E->tlo = TE_TAKE(a, int, kt); E->thi = TE_TAKE(a, int, kt);
    E->zc = TE_TAKE(a, double, kz); E->tc = TE_TAKE(a, double, kt);
    E->A = TE_TAKE(a, double, M); E->B = TE_TAKE(a, double, M);
    E->ntmp = tmp_doubles(nz, nt, nb, kz, kt);
    E->tmp = TE_TAKE(a, double, E->ntmp);
    E->gzaa = TE_TAKE(a, double, kz * kz); E->gzbb = TE_TAKE(a, double, kz * kz);
    E->gzab = TE_TAKE(a, double, kz * kz);
    E->gtaa = TE_TAKE(a, double, kt * kt); E->gtbb = TE_TAKE(a, double, kt * kt);
    E->gtab = TE_TAKE(a, double, kt * kt);
    E->s = TE_TAKE(a, double, nz); E->rz = TE_TAKE(a, double, nz); E->rt = TE_TAKE(a, double, nt);
    E->L = TE_TAKE(a, te_lreal, (size_t)M * (M + 1) / 2);
    E->r = TE_TAKE(a, double, M);
    E->dinv = TE_TAKE(a, te_lreal, M);
    E->idx = TE_TAKE(a, int, M); E->siz = TE_TAKE(a, int, M); E->sit = TE_TAKE(a, int, M);
    E->grp = TE_TAKE(a, int, M);
    if (nci) {
        E->F = TE_TAKE(a, double, (size_t)M * M);
        E->v1 = TE_TAKE(a, double, M);
    } else {
        E->F = NULL; E->v1 = NULL;
    }
}

size_t te_est_bytes(const te_cfg_t *cfg, int nz, int nl, int nb, const te_bankdim_t *bd)
{
    te_arena_t a;
    est_t E;
    a.base = NULL; a.cap = 0; a.off = 0; a.fail = 0;
    est_layout(&a, &E, nz, nl, nb, bd->kz, bd->kt, cfg->want_noise_ci);
    return a.off;
}

/* ------------------------------------------------------------------ bank (core._fun_bank) */
static int fun_bank(const double *x, int n, double lo, double hi, const double *hl, int nh, int q,
                    double *p0, double *p1, int *slo, int *shi, double *cen, double *w)
{
    int i, ih, ic, k = 0;
    for (i = 0; i < n; i++) w[i] = 0.0;                 /* trapezoid weights */
    for (i = 0; i + 1 < n; i++) w[i] += (x[i + 1] - x[i]) / 2.0;
    for (i = 0; i + 1 < n; i++) w[i + 1] += (x[i + 1] - x[i]) / 2.0;
    for (ih = 0; ih < nh; ih++) {
        double h = hl[ih];
        int nc = te_support_centers(lo, hi, h, 1.0, cen + k);
        for (ic = 0; ic < nc; ic++, k++) {
            double cc = cen[k];
            int l = n, u = 0;
            for (i = 0; i < n; i++) {
                double s = (x[i] - cc) / h, b0 = 0.0, b1 = 0.0;
                if (fabs(s) < 1.0) {
                    double y = 1.0 - s * s;
                    b0 = pow(y, (double)q);
                    b1 = (-2.0 * (double)q * s) * pow(y, (double)(q - 1));
                    if (i < l) l = i;
                    u = i + 1;
                }
                p0[(size_t)k * n + i] = b0 * w[i];
                p1[(size_t)k * n + i] = (b1 / h) * w[i];
            }
            if (u <= l) { l = 0; u = 0; }
            slo[k] = l; shi[k] = u;
        }
    }
    return k;
}

/* ------------------------------------------------------------------ moments (core.moments, 'wave1') */
static void moments(est_t *E)
{
    const te_ctx_t *c = E->c;
    const int nz = E->nz, nt = E->nt, kz = E->kz, kt = E->kt;
    double *up0 = E->tmp, *up1 = E->tmp + (size_t)nz * kt;
    int i, k, iz, it, n;
    /* U Pt0, U Pt1  (nz x kt) */
    for (i = 0; i < nz; i++) {
        const te_real *row = c->e + (size_t)i * c->nl;
        for (k = 0; k < kt; k++) {
            double s0 = 0.0, s1 = 0.0;
            const double *a0 = E->pt0 + (size_t)k * nt, *a1 = E->pt1 + (size_t)k * nt;
            for (n = E->tlo[k]; n < E->thi[k]; n++) {
                double u = (double)row[n];
                s0 += u * a0[n];
                s1 += u * a1[n];
            }
            up0[(size_t)i * kt + k] = s0;
            up1[(size_t)i * kt + k] = s1;
        }
    }
    /* A = Pz1' U Pt0 ,  B = Pz0' U Pt1 ; m = iz * kt + it */
    for (iz = 0; iz < kz; iz++) {
        const double *z0 = E->pz0 + (size_t)iz * nz, *z1 = E->pz1 + (size_t)iz * nz;
        for (it = 0; it < kt; it++) {
            double sa = 0.0, sb = 0.0;
            for (i = E->zlo[iz]; i < E->zhi[iz]; i++) {
                sa += z1[i] * up0[(size_t)i * kt + it];
                sb += z0[i] * up1[(size_t)i * kt + it];
            }
            E->A[iz * kt + it] = sa;
            E->B[iz * kt + it] = sb;
        }
    }
}

/* ------------------------------------------------------------------ noise model */
static double matern(double d, double ell, int nu)
{
    double x = fabs(d) / ell;
    switch (nu) {
    case 0: return exp(-x);
    case 1: return (1.0 + sqrt(3.0) * x) * exp(-sqrt(3.0) * x);
    case 2: return (1.0 + sqrt(5.0) * x + 5.0 * x * x / 3.0) * exp(-sqrt(5.0) * x);
    default: return exp(-0.5 * x * x);
    }
}

static const double NU_VAL[4] = {0.5, 1.5, 2.5, TE_INF};

/* core.matern_fit: grid over nu in {1/2, 3/2, 5/2, inf} x 160 log-spaced ranges 0.05..60 samples */
static void matern_fit(const double *r, int L, double *ell_out, int *nu_out)
{
    const double lg0 = log(0.05), lg1 = log(60.0), step = (lg1 - lg0) / 159.0;
    double best = TE_INF;
    int inu, il, k;
    *ell_out = 1.0; *nu_out = 0;
    for (inu = 0; inu < 4; inu++) {
        for (il = 0; il < 160; il++) {
            double ell = exp(il == 159 ? lg1 : (double)il * step + lg0), err = 0.0;
            for (k = 1; k <= L; k++) {
                double d = matern((double)k, ell, inu) - r[k];
                err += d * d;
            }
            if (err < best) { best = err; *ell_out = ell; *nu_out = inu; }
        }
    }
}

static double gamma_med(double *v, int n)
{
    double m = 1.4826 * te_median(v, n);
    return 0.5 * m * m;
}

/* least-squares quadratic fit y ~ c0 x^2 + c1 x + c2 (numpy.polyfit deg 2), evaluated in place */
static void polyfit2_eval(const double *x, double *y, int n)
{
    double Q[3][3] = {{0}}, b[3] = {0}, cf[3];
    int i, j, k;
    /* normal equations on the column-scaled Vandermonde matrix (as polyfit), solved by Cholesky */
    double sc[3] = {0, 0, 0};
    for (i = 0; i < n; i++) {
        double v[3];
        v[0] = x[i] * x[i]; v[1] = x[i]; v[2] = 1.0;
        for (j = 0; j < 3; j++) sc[j] += v[j] * v[j];
    }
    for (j = 0; j < 3; j++) sc[j] = sqrt(sc[j]);
    for (i = 0; i < n; i++) {
        double v[3];
        v[0] = x[i] * x[i] / sc[0]; v[1] = x[i] / sc[1]; v[2] = 1.0 / sc[2];
        for (j = 0; j < 3; j++) {
            b[j] += v[j] * y[i];
            for (k = 0; k < 3; k++) Q[j][k] += v[j] * v[k];
        }
    }
    for (j = 0; j < 3; j++) {               /* Cholesky Q = R'R in place (lower) */
        for (k = 0; k <= j; k++) {
            double s = Q[j][k];
            for (i = 0; i < k; i++) s -= Q[j][i] * Q[k][i];
            Q[j][k] = (j == k) ? sqrt(s) : s / Q[k][k];
        }
    }
    for (j = 0; j < 3; j++) { double s = b[j]; for (i = 0; i < j; i++) s -= Q[j][i] * cf[i]; cf[j] = s / Q[j][j]; }
    for (j = 2; j >= 0; j--) { double s = cf[j]; for (i = j + 1; i < 3; i++) s -= Q[i][j] * cf[i]; cf[j] = s / Q[j][j]; }
    for (j = 0; j < 3; j++) cf[j] /= sc[j];
    for (i = 0; i < n; i++) y[i] = (cf[0] * x[i] + cf[1]) * x[i] + cf[2];   /* numpy.polyval (Horner) */
}

/* core.estimate_noise_cov(S[:, t<0], Nt, model='separable') -> s, rz (depth correlation by lag),
   rt (time correlation by lag); or the white-noise fallback of te_ref.estimate (fewer than 8 lines) */
static void noise_model(est_t *E, te_result_t *res)
{
    const te_ctx_t *c = E->c;
    const int nz = E->nz, nt = E->nt, nl = c->nl, nb = E->nb;
    const te_real *U = c->e;
    double *s = E->s, *sel, rt_e[MAX_LAG_T + 1], rz_e[MAX_LAG_Z + 1], ell;
    int i, j, k, cnt, nu;

    if (nb < 8) {                                       /* white fallback */
        sel = E->tmp;
        for (i = 0; i < nz; i++) {
            const te_real *row = U + (size_t)i * nl;
            double m;
            for (j = 0; j + 2 < nt; j++)
                sel[j] = fabs(((double)row[j + 2] - 2.0 * (double)row[j + 1]) + (double)row[j]);
            m = 1.4826 * te_median(sel, nt - 2);
            s[i] = sqrt(m * m / 6.0);
        }
        for (i = 0; i < nz; i++) E->rz[i] = (i == 0) ? 1.0 : 0.0;
        for (i = 0; i < nt; i++) E->rt[i] = (i == 0) ? 1.0 : 0.0;
        res->noise_white = 1;
        res->ell_z = res->ell_t = 0.0;
        res->nu_z = res->nu_t = TE_NAN;
        return;
    }
    {
        const int K = nb / 2, nk = nb - K;
        double *D = E->tmp, sg, thr, vmax, *zi;
        sel = E->tmp + (size_t)nz * nk;
        /* D = Ub[:, K:] - Ub[:, :-K] */
        for (i = 0; i < nz; i++)
            for (j = 0; j < nk; j++)
                D[i * nk + j] = (double)U[(size_t)i * nl + K + j] - (double)U[(size_t)i * nl + j];
        for (i = 0; i < nz * nk; i++) sel[i] = fabs(D[i]);
        sg = 1.4826 * te_median(sel, nz * nk) / sqrt(2.0);
        thr = (5.0 * sqrt(2.0) * sg);
        thr = thr * thr;
        for (i = 0; i < nz; i++) {
            double acc = 0.0;
            for (j = 0; j < nk; j++) { double d2 = D[i * nk + j] * D[i * nk + j]; acc += d2 < thr ? d2 : thr; }
            s[i] = 0.5 * (acc / (double)nk);                   /* v (variance profile) */
        }
        zi = sel;                                              /* np.linspace(-1, 1, Nz) */
        te_linspace(-1.0, 1.0, nz, zi);
        polyfit2_eval(zi, s, nz);
        vmax = s[0];
        for (i = 1; i < nz; i++) if (s[i] > vmax) vmax = s[i];
        for (i = 0; i < nz; i++) { double v = s[i] < 1e-3 * vmax ? 1e-3 * vmax : s[i]; s[i] = sqrt(v); }
        /* temporal correlation: robust variogram of Xs = Ub / s */
        {
            int Lt = MAX_LAG_T < nb - 2 ? MAX_LAG_T : nb - 2;
            rt_e[0] = 1.0;
            for (k = 1; k <= Lt; k++) {
                cnt = 0;
                for (i = 0; i < nz; i++) {
                    const te_real *row = U + (size_t)i * nl;
                    for (j = 0; j + k < nb; j++) sel[cnt++] = fabs((double)row[j + k] / s[i] - (double)row[j] / s[i]);
                }
                rt_e[k] = 1.0 - gamma_med(sel, cnt);
            }
            matern_fit(rt_e, Lt, &ell, &nu);
            res->ell_t = ell; res->nu_t = NU_VAL[nu];
            for (i = 0; i < nt; i++) E->rt[i] = matern((double)i, ell, nu);
        }
        /* depth correlation: robust variogram of Ds = D / (sqrt(2) s) */
        {
            int Lz = MAX_LAG_Z < nz - 2 ? MAX_LAG_Z : nz - 2;
            rz_e[0] = 1.0;
            for (k = 1; k <= Lz; k++) {
                cnt = 0;
                for (i = 0; i + k < nz; i++)
                    for (j = 0; j < nk; j++)
                        sel[cnt++] = fabs(D[(i + k) * nk + j] / (sqrt(2.0) * s[i + k]) - D[i * nk + j] / (sqrt(2.0) * s[i]));
                rz_e[k] = 1.0 - gamma_med(sel, cnt);
            }
            matern_fit(rz_e, Lz, &ell, &nu);
            res->ell_z = ell; res->nu_z = NU_VAL[nu];
            for (i = 0; i < nz; i++) E->rz[i] = matern((double)i, ell, nu);
        }
        res->noise_white = 0;
    }
}

/* ------------------------------------------------------------------ Gram matrices (core.propagate_cov) */
/* CP[k][i] = (C P_k)[i],  C[i][j] = s_i rho[|i-j|] s_j  (s == NULL: unit scale) */
static void cov_apply(const double *P, const int *lo, const int *hi, int K, int n, const double *s,
                      const double *rho, double *CP)
{
    int k, i, j;
    for (k = 0; k < K; k++) {
        const double *p = P + (size_t)k * n;
        for (i = 0; i < n; i++) {
            double acc = 0.0;
            for (j = lo[k]; j < hi[k]; j++) {
                int d = i > j ? i - j : j - i;
                acc += rho[d] * (s ? s[j] * p[j] : p[j]);
            }
            CP[(size_t)k * n + i] = s ? s[i] * acc : acc;
        }
    }
}

static void gram(const double *Pa, const int *lo, const int *hi, const double *CPb, int K, int n, double *G)
{
    int k1, k2, i;
    for (k1 = 0; k1 < K; k1++) {
        const double *a = Pa + (size_t)k1 * n;
        for (k2 = 0; k2 < K; k2++) {
            const double *b = CPb + (size_t)k2 * n;
            double acc = 0.0;
            for (i = lo[k1]; i < hi[k1]; i++) acc += a[i] * b[i];
            G[k1 * K + k2] = acc;
        }
    }
}

static void grams(est_t *E)
{
    const int nz = E->nz, nt = E->nt, kz = E->kz, kt = E->kt;
    double *CP = E->tmp;
    /* depth: Gz_AA = Pz1' Cz Pz1, Gz_AB = Pz1' Cz Pz0, Gz_BB = Pz0' Cz Pz0 */
    cov_apply(E->pz1, E->zlo, E->zhi, kz, nz, E->s, E->rz, CP);
    gram(E->pz1, E->zlo, E->zhi, CP, kz, nz, E->gzaa);
    cov_apply(E->pz0, E->zlo, E->zhi, kz, nz, E->s, E->rz, CP);
    gram(E->pz1, E->zlo, E->zhi, CP, kz, nz, E->gzab);
    gram(E->pz0, E->zlo, E->zhi, CP, kz, nz, E->gzbb);
    /* time: Gt_AA = Pt0' Ct Pt0, Gt_AB = Pt0' Ct Pt1, Gt_BB = Pt1' Ct Pt1 */
    cov_apply(E->pt0, E->tlo, E->thi, kt, nt, NULL, E->rt, CP);
    gram(E->pt0, E->tlo, E->thi, CP, kt, nt, E->gtaa);
    cov_apply(E->pt1, E->tlo, E->thi, kt, nt, NULL, E->rt, CP);
    gram(E->pt0, E->tlo, E->thi, CP, kt, nt, E->gtab);
    gram(E->pt1, E->tlo, E->thi, CP, kt, nt, E->gtbb);
}

/* ------------------------------------------------------------------ CUE objective */
#ifndef TE_CHOL_F32
static double dotp(const double *a, const double *b, int n)
{
    double s0 = 0.0, s1 = 0.0, s2 = 0.0, s3 = 0.0;
    int k = 0;
    for (; k + 3 < n; k += 4) {
        s0 += a[k] * b[k]; s1 += a[k + 1] * b[k + 1];
        s2 += a[k + 2] * b[k + 2]; s3 += a[k + 3] * b[k + 3];
    }
    for (; k < n; k++) s0 += a[k] * b[k];
    return (s0 + s1) + (s2 + s3);
}
#endif

/* dot products on the work matrix: in te_lreal (Cholesky), and te_lreal x double (triangular solve) */
#ifdef TE_CHOL_F32
static te_lreal dotp_l(const te_lreal *a, const te_lreal *b, int n)
{
    te_lreal s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    int k = 0;
    for (; k + 3 < n; k += 4) {
        s0 += a[k] * b[k]; s1 += a[k + 1] * b[k + 1];
        s2 += a[k + 2] * b[k + 2]; s3 += a[k + 3] * b[k + 3];
    }
    for (; k < n; k++) s0 += a[k] * b[k];
    return (s0 + s1) + (s2 + s3);
}
static double dotp_lr(const te_lreal *a, const double *b, int n)
{
    double s0 = 0.0, s1 = 0.0, s2 = 0.0, s3 = 0.0;
    int k = 0;
    for (; k + 3 < n; k += 4) {
        s0 += (double)a[k] * b[k]; s1 += (double)a[k + 1] * b[k + 1];
        s2 += (double)a[k + 2] * b[k + 2]; s3 += (double)a[k + 3] * b[k + 3];
    }
    for (; k < n; k++) s0 += (double)a[k] * b[k];
    return (s0 + s1) + (s2 + s3);
}
#else
#define dotp_l  dotp
#define dotp_lr dotp
#endif

#define PK(i) ((size_t)(i) * ((size_t)(i) + 1u) / 2u)

static void set_subset(est_t *E, const int *idx, int ms)
{
    int a;
    for (a = 0; a < ms; a++) { E->siz[a] = idx[a] / E->kt; E->sit[a] = idx[a] % E->kt; }
}

/* shrunk Cov g(th) = (1-lam) Cov g + lam diag(Cov g), Cov g = S_BB - th (S_AB + S_AB') + th^2 S_AA,
   lower triangle into the packed work matrix, then Cholesky in place (LAPACK potrf semantics) */
static int build_chol(est_t *E, double th, int ms)
{
    const int kz = E->kz, kt = E->kt;
    const double p2 = th * th, om = 1.0 - E->lam;
    te_lreal *L = E->L;
    int a, b;
#ifdef TE_CHOL_F32
    /* float32: normalise Cov g to unit mean diagonal (strain-moment covariances are ~1e-20 and below, their
       products underflow float32 into subnormals); Q is invariant: g'S^-1 g = (sqrt(s) g)'(s S)^-1(sqrt(s) g) */
    double sc, tr = 0.0;
    for (a = 0; a < ms; a++) {
        const int za = E->siz[a], ta = E->sit[a];
        tr += E->gzaa[za * kz + za] * E->gtaa[ta * kt + ta] * p2
            - th * 2.0 * E->gzab[za * kz + za] * E->gtab[ta * kt + ta]
            + E->gzbb[za * kz + za] * E->gtbb[ta * kt + ta];
    }
    sc = (tr > 0.0 && isfinite(tr)) ? (double)ms / tr : 1.0;
    E->lsc = sc;
#define TE_LSCALE(v) ((v) * sc)
#else
#define TE_LSCALE(v) (v)
#endif
    for (a = 0; a < ms; a++) {
        const int za = E->siz[a], ta = E->sit[a];
        const double *gaa_z = E->gzaa + za * kz, *gbb_z = E->gzbb + za * kz, *gab_z = E->gzab + za * kz;
        const double *gaa_t = E->gtaa + ta * kt, *gbb_t = E->gtbb + ta * kt, *gab_t = E->gtab + ta * kt;
        te_lreal *row = L + PK(a);
        for (b = 0; b <= a; b++) {
            const int zb = E->siz[b], tb = E->sit[b];
            double saa = gaa_z[zb] * gaa_t[tb];
            double sbb = gbb_z[zb] * gbb_t[tb];
            double sx = gab_z[zb] * gab_t[tb] + E->gzab[zb * kz + za] * E->gtab[tb * kt + ta];
            double v = saa * p2;
            v -= th * sx;
            v += sbb;
            row[b] = (te_lreal)TE_LSCALE((a == b) ? v : v * om);
        }
    }
    /* Cholesky-Banachiewicz, rows of the packed lower triangle. Off-diagonal entries are scaled by the
       reciprocal of the pivot (as LAPACK dpotf2 does: DSCAL by 1/ajj): ms divides instead of ms(ms+1)/2,
       which matters on the Cortex-M7 (VDIV.F64 is iterative, ~30 cycles, and stalls the FPU). */
    for (a = 0; a < ms; a++) {
        te_lreal *La = L + PK(a), s;
        for (b = 0; b < a; b++) La[b] = (La[b] - dotp_l(La, L + PK(b), b)) * E->dinv[b];
        s = La[a] - dotp_l(La, La, a);
        if (!(s > (te_lreal)0)) return -1;
        La[a] = TE_LSQRT(s);
        E->dinv[a] = (te_lreal)1 / La[a];
    }
#undef TE_LSCALE
    return 0;
}

typedef struct { est_t *E; const int *idx; int ms; } qctx_t;

static double cue_Q(void *vq, double th)
{
    qctx_t *q = (qctx_t *)vq;
    est_t *E = q->E;
    int a;
    double acc = 0.0, gs = 1.0;
    E->nq++;
#ifdef TE_PROFILE
    {   /* op count: ms(ms+1)/2 Cov g entries, (ms^3 - ms)/6 Cholesky + ms(ms-1)/2 solve multiply-adds */
        const uint64_t m = (uint64_t)q->ms;
        E->c->prof.q_entries += m * (m + 1u) / 2u;
        E->c->prof.q_fma += (m * m * m - m) / 6u + m * (m - 1u) / 2u;
    }
#endif
    if (build_chol(E, th, q->ms)) return TE_INF;
#ifdef TE_CHOL_F32
    gs = sqrt(E->lsc);
#endif
    for (a = 0; a < q->ms; a++) {
        const te_lreal *La = E->L + PK(a);
        int m = q->idx[a];
        double g = (E->B[m] - th * E->A[m]) * gs;
        E->r[a] = (g - dotp_lr(La, E->r, a)) / (double)La[a];
    }
    for (a = 0; a < q->ms; a++) acc += E->r[a] * E->r[a];
    return acc;
}

/* scipy.optimize._minimize_scalar_bounded (scipy 1.18), maxiter 500 */
static double sgn(double x) { return x > 0.0 ? 1.0 : (x < 0.0 ? -1.0 : (x == 0.0 ? 0.0 : x)); }

static double brent_bounded(double (*f)(void *, double), void *ctx, double x1, double x2, double xatol,
                            int maxfun)
{
    const double sqrt_eps = sqrt(2.2e-16), golden_mean = 0.5 * (3.0 - sqrt(5.0));
    double a = x1, b = x2, fulc = a + golden_mean * (b - a), nfc = fulc, xf = fulc;
    double rat = 0.0, e = 0.0, x = xf, fx, fu, ffulc, fnfc, xm, tol1, tol2;
    int num;
    fx = f(ctx, x);
    num = 1;
    ffulc = fnfc = fx;
    xm = 0.5 * (a + b);
    tol1 = sqrt_eps * fabs(xf) + xatol / 3.0;
    tol2 = 2.0 * tol1;
    while (fabs(xf - xm) > (tol2 - 0.5 * (b - a))) {
        int golden = 1;
        double si, ar;
        if (fabs(e) > tol1) {
            double r, q, p;
            golden = 0;
            r = (xf - nfc) * (fx - ffulc);
            q = (xf - fulc) * (fx - fnfc);
            p = (xf - fulc) * q - (xf - nfc) * r;
            q = 2.0 * (q - r);
            if (q > 0.0) p = -p;
            q = fabs(q);
            r = e;
            e = rat;
            if ((fabs(p) < fabs(0.5 * q * r)) && (p > q * (a - xf)) && (p < q * (b - xf))) {
                rat = (p + 0.0) / q;
                x = xf + rat;
                if (((x - a) < tol2) || ((b - x) < tol2)) {
                    si = sgn(xm - xf) + (((xm - xf) == 0.0) ? 1.0 : 0.0);
                    rat = tol1 * si;
                }
            } else {
                golden = 1;
            }
        }
        if (golden) {
            if (xf >= xm) e = a - xf;
            else e = b - xf;
            rat = golden_mean * e;
        }
        si = sgn(rat) + ((rat == 0.0) ? 1.0 : 0.0);
        ar = fabs(rat);
        if (!(ar != ar) && !(ar > tol1)) ar = tol1;        /* np.maximum(|rat|, tol1) */
        x = xf + si * ar;
        fu = f(ctx, x);
        num++;
        if (fu <= fx) {
            if (x >= xf) a = xf; else b = xf;
            fulc = nfc; ffulc = fnfc;
            nfc = xf; fnfc = fx;
            xf = x; fx = fu;
        } else {
            if (x < xf) a = x; else b = x;
            if ((fu <= fnfc) || (nfc == xf)) {
                fulc = nfc; ffulc = fnfc;
                nfc = x; fnfc = fu;
            } else if ((fu <= ffulc) || (fulc == xf) || (fulc == nfc)) {
                fulc = x; ffulc = fu;
            }
        }
        xm = 0.5 * (a + b);
        tol1 = sqrt_eps * fabs(xf) + xatol / 3.0;
        tol2 = 2.0 * tol1;
        if (num >= maxfun) break;
    }
    return xf;
}

/* core.gmm_cue: grid scan over -C_GRID (ascending) + bounded Brent between the neighbours of the best */
static double cue_fit(est_t *E, const int *idx, int ms, int *kbest)
{
    const double lg0 = log(0.5), lg1 = log(6.0), step = (lg1 - lg0) / (double)(TE_NGRID - 1);
    double cg[TE_NGRID], grid[TE_NGRID], qs[TE_NGRID], lo, hi, best;
    int i, k = 0;
    qctx_t q;
    q.E = E; q.idx = idx; q.ms = ms;
    set_subset(E, idx, ms);
    for (i = 0; i < TE_NGRID; i++) cg[i] = exp(i == TE_NGRID - 1 ? lg1 : (double)i * step + lg0);
    for (i = 0; i < TE_NGRID; i++) grid[i] = -cg[TE_NGRID - 1 - i];
    for (i = 0; i < TE_NGRID; i++) qs[i] = cue_Q(&q, grid[i]);
    best = qs[0];                                        /* np.argmin (first minimum, NaN wins) */
    for (i = 0; i < TE_NGRID; i++) {
        if (qs[i] != qs[i]) { k = i; break; }
        if (qs[i] < best) { best = qs[i]; k = i; }
    }
    lo = grid[k > 0 ? k - 1 : 0];
    hi = grid[k < TE_NGRID - 1 ? k + 1 : TE_NGRID - 1];
    *kbest = k;
    return brent_bounded(cue_Q, &q, lo, hi, 1e-6 * (fabs(lo) + fabs(hi)), 500);
}

/* ------------------------------------------------------------------ noise-only CI (core.gmm_variance) */
#define SAA(i, j) (E->gzaa[E->siz[i] * kz + E->siz[j]] * E->gtaa[E->sit[i] * kt + E->sit[j]])
#define SBB(i, j) (E->gzbb[E->siz[i] * kz + E->siz[j]] * E->gtbb[E->sit[i] * kt + E->sit[j]])
#define SAB(i, j) (E->gzab[E->siz[i] * kz + E->siz[j]] * E->gtab[E->sit[i] * kt + E->sit[j]])

#ifndef TE_CHOL_F32
static void noise_ci(est_t *E, double th, double *lo, double *hi)
{
    const int M = E->M, kz = E->kz, kt = E->kt;
    double *L = E->L, *F = E->F, *v = E->v1, trzz = 0.0, den, sig, sw = 0.0, var;
    int i, j, k;
    *lo = *hi = TE_NAN;
    for (i = 0; i < M; i++) E->idx[i] = i;
    set_subset(E, E->idx, M);
    if (build_chol(E, th, M)) return;
    /* L <- L^-1 in place (columns ascending) */
    for (j = 0; j < M; j++) {
        L[PK(j) + j] = 1.0 / L[PK(j) + j];
        for (i = j + 1; i < M; i++) {
            double *Li = L + PK(i), s = 0.0;
            for (k = j; k < i; k++) s += Li[k] * L[PK(k) + j];
            Li[j] = -s / Li[i];
        }
    }
    /* Z = L^-1 Sga L^-T, Sga = Cov(g, a) = S_AB' - th S_AA ;  tr(W Sga W Sga) = tr(Z Z) */
    for (i = 0; i < M; i++)
        for (j = 0; j < M; j++) F[(size_t)i * M + j] = SAB(j, i) - th * SAA(i, j);
    for (i = M - 1; i >= 0; i--) {                       /* F <- L^-1 F (rows descending) */
        const double *Li = L + PK(i);
        for (j = 0; j < M; j++) {
            double s = 0.0;
            for (k = 0; k <= i; k++) s += Li[k] * F[(size_t)k * M + j];
            v[j] = s;
        }
        memcpy(F + (size_t)i * M, v, sizeof(double) * (size_t)M);
    }
    for (i = 0; i < M; i++) {                            /* F <- F L^-T (columns descending) */
        double *Fi = F + (size_t)i * M;
        for (j = M - 1; j >= 0; j--) Fi[j] = dotp(Fi, L + PK(j), j + 1);
    }
    for (i = 0; i < M; i++)
        for (j = 0; j < M; j++) trzz += F[(size_t)i * M + j] * F[(size_t)j * M + i];
    /* W = L^-T L^-1 in place (packed lower) */
    for (i = 0; i < M; i++) {
        for (j = 0; j <= i; j++) {
            double s = 0.0;
            for (k = i; k < M; k++) s += L[PK(k) + i] * L[PK(k) + j];
            L[PK(i) + j] = s;
        }
    }
#define WW(i, j) ((i) >= (j) ? L[PK(i) + (j)] : L[PK(j) + (i)])
    for (i = 0; i < M; i++) {                            /* WA */
        double s = 0.0;
        for (j = 0; j < M; j++) s += WW(i, j) * E->A[j];
        v[i] = s;
    }
    den = dotp(v, E->A, M);
    for (i = 0; i < M; i++) {                            /* sum(W * S_AA) */
        for (j = 0; j < i; j++) sw += 2.0 * WW(i, j) * SAA(i, j);
        sw += WW(i, i) * SAA(i, i);
    }
    den -= sw;
    sig = 0.0;                                           /* WA' Sg WA, Sg = S_BB - th S_X + th^2 S_AA */
    for (i = 0; i < M; i++) {
        for (j = 0; j <= i; j++) {
            double sg = SBB(i, j) - th * (SAB(i, j) + SAB(j, i)) + th * th * SAA(i, j);
            sig += (i == j ? 1.0 : 2.0) * v[i] * sg * v[j];
        }
    }
#undef WW
    sig += trzz;
    var = den > 0.0 ? sig / (den * den) : TE_NAN;
    if (var == var && var >= 0.0 && isfinite(var) && isfinite(th)) {
        double se = sqrt(var);
        *lo = -th - 1.959964 * se;
        *hi = -th + 1.959964 * se;
    }
}
#endif /* !TE_CHOL_F32 */

/* ------------------------------------------------------------------ driver */
int te_est_run(te_ctx_t *c, int bank, te_result_t *res)
{
    te_bankdim_t bd;
    te_arena_t ar;
    est_t E;
    const te_cfg_t *g = &c->cfg;
    double th, cj[TE_MAX_JK], edges[TE_MAX_JK + 1], k3;
    int i, j, kbest, n_jk = 0, M, J;

    te_bank_dims(g, bank, c->nl, c->t, &bd);
    if (bd.M <= 0) return TE_ERR_BANK;
    memset(&E, 0, sizeof(E));
    ar.base = c->est; ar.cap = c->est_cap; ar.off = 0; ar.fail = 0;
    est_layout(&ar, &E, c->nz, c->nl, c->nb, bd.kz, bd.kt, g->want_noise_ci);
    if (ar.fail) return TE_ERR_MEM;
    E.c = c; E.lam = g->lam; E.roi_t1 = bd.roi_t1;
    M = E.M;

    memset(res, 0, sizeof(*res));
    res->n_samples = c->ns; res->n_lines = c->nl; res->n_depths = c->nz; res->n_base = c->nb;
    res->bank = bank; res->M = M;
    res->fbar_mhz = c->fbar;
    res->probe_max_mm = 0.0;
    for (i = 0; i < c->nl; i++) if (fabs(c->P[i]) > res->probe_max_mm) res->probe_max_mm = fabs(c->P[i]);
    res->roi_t[0] = 0.0; res->roi_t[1] = bd.roi_t1;
    res->lo_noise = res->hi_noise = TE_NAN;

    {   /* bank + moments */
        TE_T0(t0);
        if (fun_bank(c->z, E.nz, g->roi_z[0], g->roi_z[1], bd.hz, bd.nhz, g->q, E.pz0, E.pz1, E.zlo, E.zhi,
                     E.zc, E.tmp) != E.kz ||
            fun_bank(c->t, E.nt, 0.0, bd.roi_t1, bd.ht, bd.nht, g->q, E.pt0, E.pt1, E.tlo, E.thi, E.tc,
                     E.tmp) != E.kt)
            return TE_ERR_BANK;
        moments(&E);
        TE_T1(c, TE_P_BANK, t0);
    }
    {   /* noise model + Gram matrices */
        TE_T0(t0);
        noise_model(&E, res);
        TE_T1(c, TE_P_NOISE, t0);
    }
    {
        TE_T0(t0);
        grams(&E);
        TE_T1(c, TE_P_GRAM, t0);
    }
    {   /* W1-CUE on all moments */
        TE_T0(t0);
        for (i = 0; i < M; i++) E.idx[i] = i;
        E.nq = 0;
        th = cue_fit(&E, E.idx, M, &kbest);
        res->c = -th;
        res->k_grid = kbest;
        res->w1_ok = (kbest > 0 && kbest < TE_NGRID - 1);
        TE_T1(c, TE_P_CUE, t0);
    }
#ifndef TE_CHOL_F32
    if (g->want_noise_ci) {
        TE_T0(t0);
        noise_ci(&E, th, &res->lo_noise, &res->hi_noise);
        TE_T1(c, TE_P_NCI, t0);
    }
#endif
    {   /* delete-one-group jackknife over J depth groups of moments (by test-function centre) */
        TE_T0(t0);
        J = g->jk_groups;
        te_linspace(g->roi_z[0], g->roi_z[1], J + 1, edges);
        for (i = 0; i < M; i++) {
            double zc = E.zc[i / E.kt];
            int cnt = 0;
            for (j = 0; j <= J; j++) if (edges[j] <= zc) cnt++;   /* searchsorted(side='right') */
            cnt -= 1;
            E.grp[i] = cnt < 0 ? 0 : (cnt > J - 1 ? J - 1 : cnt);
        }
        for (j = 0; j < J; j++) {
            int ms = 0, kb;
            for (i = 0; i < M; i++) if (E.grp[i] != j) E.idx[ms++] = i;
            if (ms < 4 || ms == M) continue;             /* skip empty groups (no moments to delete) */
            cj[n_jk++] = -cue_fit(&E, E.idx, ms, &kb);
        }
        res->n_jk = n_jk;
        for (j = 0; j < n_jk; j++) res->c_jk[j] = cj[j];
        res->ci_ok = 0;
        res->se_jk = res->lo = res->hi = TE_NAN;
        if (n_jk >= 3) {
            double mean = 0.0, ss = 0.0;
            int fin = 1;
            for (j = 0; j < n_jk; j++) { if (!isfinite(cj[j])) fin = 0; mean += cj[j]; }
            if (fin) {
                double h;
                mean /= (double)n_jk;
                for (j = 0; j < n_jk; j++) ss += (cj[j] - mean) * (cj[j] - mean);
                res->se_jk = sqrt((double)(n_jk - 1) / (double)n_jk * ss);
                h = T975[n_jk - 1] * res->se_jk;
                res->lo = res->c - h > 1e-6 ? res->c - h : 1e-6;
                res->hi = res->c + h;
                res->ci_ok = 1;
            }
        }
        TE_T1(c, TE_P_JK, t0);
    }
    c->prof.q_evals += E.nq;
    {   /* XCorr-TOF */
        TE_T0(t0);
        int ok;
        te_xcorr(c, bd.roi_t1, E.tmp, &res->xc_c, &res->xc_lo, &res->xc_hi, &ok);
        res->xc_window_ok = (isfinite(res->xc_c) && g->roi_z[1] / res->xc_c + 20.0 <= bd.roi_t1);
        res->xc_ok = ok && res->xc_window_ok;
        TE_T1(c, TE_P_XCORR, t0);
    }
    k3 = 3.0 * g->rho / 1000.0;
    res->E = k3 * res->c * res->c;
    res->E_lo = k3 * res->lo * res->lo;
    res->E_hi = k3 * res->hi * res->hi;
    res->xc_E = k3 * res->xc_c * res->xc_c;
    res->xc_E_lo = k3 * res->xc_lo * res->xc_lo;
    res->xc_E_hi = k3 * res->xc_hi * res->xc_hi;
    res->status = 0;
    if (res->w1_ok) res->status |= TE_ST_W1_OK;
    if (res->xc_ok) res->status |= TE_ST_XCORR_OK;
    if (res->ci_ok) res->status |= TE_ST_CI_OK;
    if (c->nb >= 4) res->status |= TE_ST_BASELINE;
    if (!res->noise_white) res->status |= TE_ST_NOISE_SEP;
    if (res->xc_window_ok) res->status |= TE_ST_XC_WINDOW;

    c->A = E.A; c->B = E.B; c->M = M; c->kz = E.kz; c->kt = E.kt;
    c->noise_s = E.s; c->noise_rz = E.rz; c->noise_rt = E.rt;
    return TE_OK;
}
