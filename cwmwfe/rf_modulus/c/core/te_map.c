/* te_map.c - end of te_ref.displacement (fc, u), te_ref.strain, baseline-median subtraction. */
#include "te_internal.h"

static void baseline_subtract(te_ctx_t *c, te_real *map)
{
    const int nz = c->nz, nl = c->nl, nb = c->nb;
    int i, n;
    for (i = 0; i < nz; i++) {
        te_real *row = map + (size_t)i * nl;
        double med;
        for (n = 0; n < nb; n++) c->scr[n] = (double)row[n];   /* lines with t < 0 are the first nb */
        med = te_median(c->scr, nb);
        for (n = 0; n < nl; n++) row[n] = (te_real)((double)row[n] - med);
    }
}

void te_maps(te_ctx_t *c)
{
    const te_cfg_t *g = &c->cfg;
    const int nz = c->nz, nl = c->nl, hw = c->hw_s;
    int i, n, k;
    TE_T0(t0);

    /* local centre frequency, averaged over all lines (fc <= 0.25 f0 -> f0) */
    for (i = 0; i < nz; i++) {
        double fc = g->f0_mhz + atan2(c->fcacc[2 * i + 1], c->fcacc[2 * i]) * c->fdec / (2.0 * TE_PI);
        c->fc[i] = (fc > 0.25 * g->f0_mhz) ? fc : g->f0_mhz;
    }
    /* displacement u = -c ph / (4 pi fc), referenced to line 0 (in place over the phase map) */
    for (i = 0; i < nz; i++) {
        te_real *row = c->ph + (size_t)i * nl;
        double den = 4.0 * TE_PI * c->fc[i];
        if (g->disp == TE_DISP_REF) {
            double u0 = (-g->c_us * (double)row[0]) / den;
            for (n = 0; n < nl; n++) row[n] = (te_real)((-g->c_us * (double)row[n]) / den - u0);
        } else {
            double cum = 0.0;
            row[0] = 0;
            for (n = 1; n < nl; n++) {
                cum += (-g->c_us * (double)row[n]) / den;
                row[n] = (te_real)cum;
            }
        }
    }
    /* strain: least-squares depth slope over +-hw samples (window clamped at the grid edges) */
    for (i = 0; i < nz; i++) {
        int a = i - hw < 0 ? 0 : i - hw, b = i + hw + 1 > nz ? nz : i + hw + 1;
        double zz[64], mean = 0.0, den = 0.0;   /* te_init enforces 2*hw+1 <= 64 */
        int m = b - a;
        for (k = 0; k < m; k++) mean += c->z[a + k];
        mean /= (double)m;
        for (k = 0; k < m; k++) { zz[k] = c->z[a + k] - mean; den += zz[k] * zz[k]; }
        for (n = 0; n < nl; n++) {
            double s = 0.0;
            for (k = 0; k < m; k++) s += zz[k] * (double)c->ph[(size_t)(a + k) * nl + n];
            c->e[(size_t)i * nl + n] = (te_real)(s / den);
        }
    }
    /* baseline: per-depth median over the pre-push lines (t < 0), if >= 4 such lines */
    if (c->nb >= 4) {
        baseline_subtract(c, c->e);
        baseline_subtract(c, c->ph);
    }
    TE_T1(c, TE_P_MAPS, t0);
}
