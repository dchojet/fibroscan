/* te_xcorr.c - comparators.xcorr_tof: delay of each depth trace relative to the ROI-centre trace
 * (normalised cross-correlation, lags restricted to admissible speeds, parabolic sub-sample peak),
 * OLS of delay on depth, slope -> speed.  Direct time-domain correlation (only the admissible lags and
 * their neighbours are evaluated) instead of the zero-padded FFT of the reference: identical sums. */
#include "te_internal.h"

#define C_LO 0.5
#define C_HI 6.0

static double xc_at(const double *row, const double *ref, int n, int L)
{
    int t0 = L < 0 ? -L : 0, t1 = L > 0 ? n - L : n, t;
    double s = 0.0;
    for (t = t0; t < t1; t++) s += row[t + L] * ref[t];
    return s;
}

static void range_idx(const double *x, int n, double lo, double hi, int *i0, int *i1)
{
    int i;
    *i0 = n; *i1 = 0;
    for (i = 0; i < n; i++) {
        if (x[i] >= lo - 1e-9 && x[i] <= hi + 1e-9) {
            if (i < *i0) *i0 = i;
            *i1 = i + 1;
        }
    }
    if (*i1 < *i0) *i1 = *i0;
}

void te_xcorr(const te_ctx_t *c, double roi_t1, double *tmp, double *cc, double *lo, double *hi, int *ok)
{
    const int nl = c->nl;
    const te_real *U = c->e;
    int iz0, iz1, it0, it1, nzr, ntr, k0, k, t, L;
    double *ref, *row, *delay, dt, e0 = 0.0, mean;
    double zm = 0.0, dm = 0.0, sxx = 0.0, sxy = 0.0, slope, b0, rss = 0.0, se, s2, z0;

    *cc = *lo = *hi = TE_NAN;
    *ok = 0;
    range_idx(c->z, c->nz, c->cfg.roi_z[0], c->cfg.roi_z[1], &iz0, &iz1);
    range_idx(c->t, nl, 0.0, roi_t1, &it0, &it1);
    nzr = iz1 - iz0; ntr = it1 - it0;
    if (nzr < 3 || ntr < 3) return;
    ref = tmp; row = tmp + ntr; delay = tmp + 2 * ntr;
    k0 = nzr / 2;
    dt = c->t[1] - c->t[0];
    mean = 0.0;
    for (t = 0; t < ntr; t++) mean += (double)U[(size_t)(iz0 + k0) * nl + it0 + t];
    mean /= (double)ntr;
    for (t = 0; t < ntr; t++) { ref[t] = (double)U[(size_t)(iz0 + k0) * nl + it0 + t] - mean; e0 += ref[t] * ref[t]; }
    z0 = c->z[iz0 + k0];
    for (k = 0; k < nzr; k++) {
        double ek = 0.0, nrm, dz, llo, lhi, best = -TE_INF, y0, y1, y2, den, delta;
        int j = 0, jj, lmin, lmax, Lj;
        mean = 0.0;
        for (t = 0; t < ntr; t++) mean += (double)U[(size_t)(iz0 + k) * nl + it0 + t];
        mean /= (double)ntr;
        for (t = 0; t < ntr; t++) { row[t] = (double)U[(size_t)(iz0 + k) * nl + it0 + t] - mean; ek += row[t] * row[t]; }
        nrm = sqrt(ek * e0) + 1e-300;
        dz = c->z[iz0 + k] - z0;
        llo = (dz / C_LO < dz / C_HI ? dz / C_LO : dz / C_HI) / dt - 2.0;
        lhi = (dz / C_LO > dz / C_HI ? dz / C_LO : dz / C_HI) / dt + 2.0;
        lmin = (int)ceil(llo); lmax = (int)floor(lhi);
        if (lmin < -(ntr - 1)) lmin = -(ntr - 1);
        if (lmax > ntr - 1) lmax = ntr - 1;
        for (L = lmin; L <= lmax; L++) {                  /* argmax over admissible lags (first max) */
            double v = xc_at(row, ref, ntr, L) / nrm;
            if (v > best) { best = v; j = L + ntr - 1; }
        }
        jj = j < 1 ? 1 : (j > 2 * ntr - 3 ? 2 * ntr - 3 : j);
        Lj = jj - (ntr - 1);
        y0 = xc_at(row, ref, ntr, Lj - 1) / nrm;
        y1 = xc_at(row, ref, ntr, Lj) / nrm;
        y2 = xc_at(row, ref, ntr, Lj + 1) / nrm;
        den = y0 - 2.0 * y1 + y2;
        delta = fabs(den) > 1e-300 ? 0.5 * (y0 - y2) / den : 0.0;
        if (delta < -0.5) delta = -0.5;
        if (delta > 0.5) delta = 0.5;
        delay[k] = ((double)Lj + delta) * dt;
    }
    /* OLS delay = b0 + slope * z ; se(slope) = sqrt(s2 / Sxx) */
    for (k = 0; k < nzr; k++) { zm += c->z[iz0 + k]; dm += delay[k]; }
    zm /= (double)nzr; dm /= (double)nzr;
    for (k = 0; k < nzr; k++) {
        double dzk = c->z[iz0 + k] - zm;
        sxx += dzk * dzk;
        sxy += dzk * (delay[k] - dm);
    }
    slope = sxy / sxx;
    b0 = dm - slope * zm;
    for (k = 0; k < nzr; k++) { double r = delay[k] - (b0 + slope * c->z[iz0 + k]); rss += r * r; }
    s2 = rss / (double)(nzr - 2 > 1 ? nzr - 2 : 1);
    se = sqrt(s2 / sxx);
    /* comparators._slope_to_speed */
    if (!isfinite(slope) || slope <= 0.0) return;
    {
        double cs = 1.0 / slope, lo_s = slope - 1.959964 * se, hi_s = slope + 1.959964 * se;
        *lo = 1.0 / hi_s;
        *hi = lo_s > 0.0 ? 1.0 / lo_s : TE_INF;
        *ok = (cs > C_LO && cs < C_HI);
        *cc = cs < C_LO ? C_LO : (cs > C_HI ? C_HI : cs);
    }
}
