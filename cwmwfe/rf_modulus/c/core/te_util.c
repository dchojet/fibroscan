/* te_util.c - small numerical utilities mirroring numpy semantics. */
#include "te_internal.h"

void *te_take(te_arena_t *a, size_t bytes)
{
    size_t o = (a->off + (TE_ALIGN - 1u)) & ~(size_t)(TE_ALIGN - 1u);
    a->off = o + bytes;
    if (a->base == NULL) return NULL;            /* dry run */
    if (a->off > a->cap) { a->fail = 1; return NULL; }
    return a->base + o;
}

/* Wirth's selection: on return a[k] is the k-th smallest, a[0..k-1] <= a[k] <= a[k+1..n-1] */
double te_kth(double *a, int n, int k)
{
    int l = 0, m = n - 1;
    while (l < m) {
        double x = a[k];
        int i = l, j = m;
        do {
            while (a[i] < x) i++;
            while (x < a[j]) j--;
            if (i <= j) { double w = a[i]; a[i] = a[j]; a[j] = w; i++; j--; }
        } while (i <= j);
        if (j < k) l = i;
        if (k < i) m = j;
    }
    return a[k];
}

double te_median(double *a, int n)
{
    int i, h;
    double lo, hi;
    if (n <= 0) return TE_NAN;
    for (i = 0; i < n; i++) if (isnan(a[i])) return TE_NAN;
    h = n / 2;
    if (n & 1) return te_kth(a, n, h);
    lo = te_kth(a, n, h - 1);
    hi = a[h];
    for (i = h + 1; i < n; i++) if (a[i] < hi) hi = a[i];
    return (lo + hi) / 2.0;
}

double te_np_mod(double a, double b)
{
    double m = fmod(a, b);
    if (m != 0.0) {
        if ((b < 0.0) != (m < 0.0)) m += b;
    } else {
        m = copysign(0.0, b);
    }
    return m;
}

/* numpy.unwrap (period 2 pi, discont pi): correction added for a step dd = p[n] - p[n-1] */
double te_unwrap_corr(double dd)
{
    double ddmod;
    if (fabs(dd) < TE_PI) return 0.0;
    ddmod = te_np_mod(dd + TE_PI, 2.0 * TE_PI) - TE_PI;
    if (ddmod == -TE_PI && dd > 0.0) ddmod = TE_PI;
    return ddmod - dd;
}

/* core.support_centers: centres c with [c-h, c+h] inside [lo, hi], spaced step_frac*h, centred */
int te_support_centers(double lo, double hi, double h, double step_frac, double *out)
{
    double first = lo + h, last = hi - h, step, cl, sh;
    int n, i;
    if (last < first - 1e-12) return 0;
    step = step_frac * h;
    n = (int)floor((last - first) / step + 1e-9) + 1;
    if (out) {
        cl = first + step * (double)(n - 1);
        sh = 0.5 * ((last - first) - (cl - first));
        for (i = 0; i < n; i++) out[i] = (first + step * (double)i) + sh;
    }
    return n;
}

/* numpy.linspace(a, b, n) (endpoint=True) */
void te_linspace(double a, double b, int n, double *out)
{
    int i;
    double step;
    if (n == 1) { out[0] = a; return; }
    step = (b - a) / (double)(n - 1);
    for (i = 0; i < n; i++) out[i] = (double)i * step + a;
    out[n - 1] = b;
}

static double te_pow10i(int k)
{
    double p = 1.0;
    while (k-- > 0) p *= 10.0;   /* exact up to 1e22 */
    return p;
}

double te_f32_decimal(float f)
{
    double x = (double)f, ax, d, sc;
    int e10, p, s;
    if (x != x || x == 0.0 || isinf(x)) return x;
    ax = fabs(x);
    e10 = (int)floor(log10(ax));
    for (p = 1; p <= 9; p++) {
        s = p - 1 - e10;
        if (s > 22 || s < -22) break;
        if (s >= 0) { sc = te_pow10i(s);  d = rint(x * sc) / sc; }
        else        { sc = te_pow10i(-s); d = rint(x / sc) * sc; }
        if ((float)d == f) return d;
    }
    return x;
}

const char *te_strerror(int err)
{
    switch (err) {
    case TE_OK: return "ok";
    case TE_ERR_ARG: return "invalid argument or configuration";
    case TE_ERR_MEM: return "memory region too small";
    case TE_ERR_GRID: return "output depth grid + Loupas window exceeds the RF depth range";
    case TE_ERR_STATE: return "call out of sequence";
    case TE_ERR_BANK: return "empty test-function bank (ROI too small)";
    default: return "unknown error";
    }
}
