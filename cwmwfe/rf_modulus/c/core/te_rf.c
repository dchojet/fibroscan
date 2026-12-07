/* te_rf.c - per-line RF stage: IQ demodulation, rigid-motion alignment (te_ref.align / shift_line),
 * and the streaming part of te_ref.displacement (reference-line phase + unwrap, centre-frequency sums). */
#include "te_internal.h"

/* ---- stage 1: full-rate IQ.  Y[k] = mix[k] * sum_j hc[j] rf[k + half - j]  (zero padded) ---- */
static void iq_line(te_ctx_t *c, const int16_t *line)
{
    const int ns = c->ns, nt = c->cfg.lpf_taps, half = (nt - 1) / 2;
    te_real *r = c->rff, *Y = c->Y;
    const te_real *hc = c->hc, *mx = c->mix;
    int k, j;
    for (k = 0; k < ns; k++) r[k] = (te_real)line[k];
    for (k = 0; k < ns; k++) {
        int jlo = k + half - (ns - 1), jhi = k + half;
        te_real sr = 0, si = 0, mr, mi;
        if (jlo < 0) jlo = 0;
        if (jhi > nt - 1) jhi = nt - 1;
        for (j = jlo; j <= jhi; j++) {
            te_real v = r[k + half - j];
            sr += hc[2 * j] * v;
            si += hc[2 * j + 1] * v;
        }
        mr = mx[2 * k]; mi = mx[2 * k + 1];
        Y[2 * k] = mr * sr - mi * si;
        Y[2 * k + 1] = mr * si + mi * sr;
    }
}

/* ---- Keys cubic convolution (a = -0.5): weights of taps -1, 0, 1, 2 for fractional offset f ---- */
static void keys_w(double f, double w[4])
{
    const double a = -0.5;
    double xs[4];
    int j;
    xs[0] = f + 1.0; xs[1] = f; xs[2] = f - 1.0; xs[3] = f - 2.0;
    for (j = 0; j < 4; j++) {
        double x = fabs(xs[j]);
        if (x <= 1.0) w[j] = (a + 2.0) * x * x * x - (a + 3.0) * x * x + 1.0;
        else if (x < 2.0) w[j] = a * x * x * x - 5.0 * a * x * x + 8.0 * a * x - 4.0 * a;
        else w[j] = 0.0;
    }
}

typedef struct {
    te_real w[4];
    int s0;              /* floor(P / dz_rf) */
    double rr, ri;       /* exp(j 2 pi f0 2P / c) */
} shift_t;

static void shift_prep(const te_ctx_t *c, double P, shift_t *sh)
{
    double s = P / c->dz_rf, fl = floor(s), w[4], ang;
    int j;
    /* x = k*dec + s: the fractional part is the same for every k (k*dec is an integer) */
    keys_w(s - fl, w);
    for (j = 0; j < 4; j++) sh->w[j] = (te_real)w[j];
    sh->s0 = (int)fl;
    ang = 2.0 * TE_PI * c->cfg.f0_mhz * 2.0 * P / c->cfg.c_us;
    sh->rr = cos(ang);
    sh->ri = sin(ang);
}

/* Shifted (unrotated) line C'[k] = sum_o w[o] Y[k*dec + s0 + o], o = -1..2 (out-of-range taps omitted).
 * Returns S' = sum_{k in K} C'[k] conj(ref[k]); C = rot * C'  =>  sum_K C conj(ref) = rot * S'.
 * out == NULL: only the correlation range K is evaluated. */
static void shift_eval(const te_ctx_t *c, const shift_t *sh, const te_real *ref, te_real *out,
                       double *Sr, double *Si)
{
    const te_real *Y = c->Y;
    const int ns = c->ns, dec = c->cfg.dec, klo = c->k_lo, khi = c->k_hi;
    const te_real w0 = sh->w[0], w1 = sh->w[1], w2 = sh->w[2], w3 = sh->w[3];
    int k, k0 = out ? 0 : klo, k1 = out ? c->nd : khi;
    te_real ar0 = 0, ai0 = 0, ar1 = 0, ai1 = 0;
    for (k = k0; k < k1; k++) {
        int b = k * dec + sh->s0;
        te_real yr, yi;
        if (b >= 1 && b + 2 < ns) {
            const te_real *p = Y + 2 * (b - 1);
            yr = w0 * p[0] + w1 * p[2] + w2 * p[4] + w3 * p[6];
            yi = w0 * p[1] + w1 * p[3] + w2 * p[5] + w3 * p[7];
        } else {
            int o;
            yr = 0; yi = 0;
            for (o = 0; o < 4; o++) {
                int ii = b - 1 + o;
                if (ii >= 0 && ii < ns) { yr += sh->w[o] * Y[2 * ii]; yi += sh->w[o] * Y[2 * ii + 1]; }
            }
        }
        if (out) { out[2 * k] = yr; out[2 * k + 1] = yi; }
        if (k >= klo && k < khi) {
            te_real rr = ref[2 * k], ri = ref[2 * k + 1];
            if (k & 1) { ar1 += yr * rr + yi * ri; ai1 += yi * rr - yr * ri; }
            else       { ar0 += yr * rr + yi * ri; ai0 += yi * rr - yr * ri; }
        }
    }
    *Sr = (double)ar0 + (double)ar1;
    *Si = (double)ai0 + (double)ai1;
}

/* te_ref.align for line n >= 1: result (rotated, aligned decimated line) in c->Cb, P[n] set */
static void align_line(te_ctx_t *c, int n)
{
    const te_cfg_t *g = &c->cfg;
    double pp = c->P[n - 1] + (n >= 2 ? c->P[n - 1] - c->P[n - 2] : 0.0);
    double best = -1.0, Pbest = pp, rbr = 1.0, rbi = 0.0;
    int j, f, k, have = 0;
    for (j = -g->n_cand; j <= g->n_cand; j++) {
        double Pt = pp + (double)j * c->half_wl, Sr, Si, v;
        shift_t sh;
        for (f = 0; f < g->n_fine; f++) {
            double Rr, Ri;
            shift_prep(c, Pt, &sh);
            shift_eval(c, &sh, c->Aprev, NULL, &Sr, &Si);
            Rr = sh.rr * Sr - sh.ri * Si;
            Ri = sh.rr * Si + sh.ri * Sr;
            Pt += c->k_ph * atan2(Ri, Rr);
        }
        shift_prep(c, Pt, &sh);
        shift_eval(c, &sh, c->Aprev, c->Ct, &Sr, &Si);
        v = hypot(Sr, Si);
        if (v > best) {
            te_real *tmp = c->Cb; c->Cb = c->Ct; c->Ct = tmp;
            best = v; Pbest = Pt; rbr = sh.rr; rbi = sh.ri; have = 1;
        }
    }
    c->P[n] = Pbest;
    if (!have) { memset(c->Cb, 0, sizeof(te_real) * 2u * (size_t)c->nd); return; }
    {
        const te_real cr = (te_real)rbr, ci = (te_real)rbi;
        te_real *X = c->Cb;
        for (k = 0; k < c->nd; k++) {
            te_real xr = X[2 * k], xi = X[2 * k + 1];
            X[2 * k] = xr * cr - xi * ci;
            X[2 * k + 1] = xr * ci + xi * cr;
        }
    }
}

/* streaming part of te_ref.displacement for aligned line X (line n); Xprev = aligned line n-1 */
static void disp_line(te_ctx_t *c, int n, const te_real *X, const te_real *Xprev)
{
    const int nz = c->nz, nl = c->nl, hw = c->hw_l;
    const te_real *R = (c->cfg.disp == TE_DISP_REF) ? c->A0 : Xprev;
    int i, r;
    for (i = 0; i < nz; i++) {
        int k = c->ki[i];
        te_real fr = 0, fi = 0, rr = 0, ri = 0;
        double ang;
        for (r = k - hw; r <= k + hw; r++) {
            te_real xr = X[2 * r], xi = X[2 * r + 1], yr = X[2 * r + 2], yi = X[2 * r + 3];
            te_real ar = R[2 * r], ai = R[2 * r + 1];
            fr += yr * xr + yi * xi;            /* X[r+1] conj(X[r])   */
            fi += yi * xr - yr * xi;
            rr += xr * ar + xi * ai;            /* X[r] conj(ref[r])   */
            ri += xi * ar - xr * ai;
        }
        c->fcacc[2 * i] += (double)fr;
        c->fcacc[2 * i + 1] += (double)fi;
        /* line 0: R = sum |X0|^2 (ref) or 0 (incremental) -> angle exactly 0, as in numpy */
        ang = (n == 0) ? 0.0 : (double)TE_ATAN2(ri, rr);
        if (c->cfg.disp == TE_DISP_REF) {
            double up;
            if (n == 0) {
                c->unw_prev[i] = ang; c->unw_cum[i] = 0.0; up = ang;
            } else {
                c->unw_cum[i] += te_unwrap_corr(ang - c->unw_prev[i]);
                c->unw_prev[i] = ang;
                up = ang + c->unw_cum[i];
            }
            c->ph[(size_t)i * nl + n] = (te_real)up;
        } else {
            c->ph[(size_t)i * nl + n] = (te_real)ang;
        }
    }
}

void te_rf_line(te_ctx_t *c, const int16_t *line)
{
    const int n = c->n_in, nd = c->nd, dec = c->cfg.dec;
    int k;
    TE_T0(t0);
    iq_line(c, line);
    TE_T1(c, TE_P_IQ, t0);
    if (n == 0) {
        double qr = 0.0, qi = 0.0;
        TE_T0(t1);
        for (k = 0; k < nd; k++) {
            c->A0[2 * k] = c->Y[2 * k * dec];
            c->A0[2 * k + 1] = c->Y[2 * k * dec + 1];
        }
        for (k = 1; k < nd; k++) {   /* q = sum Yd[1:] conj(Yd[:-1]) */
            double xr = (double)c->A0[2 * k], xi = (double)c->A0[2 * k + 1];
            double yr = (double)c->A0[2 * k - 2], yi = (double)c->A0[2 * k - 1];
            qr += xr * yr + xi * yi;
            qi += xi * yr - xr * yi;
        }
        c->fbar = c->cfg.f0_mhz + atan2(qi, qr) * (c->cfg.fs_mhz / (double)dec) / (2.0 * TE_PI);
        c->half_wl = c->cfg.c_us / (2.0 * c->fbar);
        c->k_ph = -c->cfg.c_us / (4.0 * TE_PI * c->fbar);
        c->P[0] = 0.0;
        memcpy(c->Aprev, c->A0, sizeof(te_real) * 2u * (size_t)nd);
        TE_T1(c, TE_P_ALIGN, t1);
        {
            TE_T0(t2);
            disp_line(c, 0, c->A0, c->A0);
            TE_T1(c, TE_P_DISP, t2);
        }
    } else {
        te_real *tmp;
        TE_T0(t1);
        align_line(c, n);
        TE_T1(c, TE_P_ALIGN, t1);
        {
            TE_T0(t2);
            disp_line(c, n, c->Cb, c->Aprev);
            TE_T1(c, TE_P_DISP, t2);
        }
        tmp = c->Aprev; c->Aprev = c->Cb; c->Cb = tmp;   /* aligned line n becomes the reference */
    }
}
