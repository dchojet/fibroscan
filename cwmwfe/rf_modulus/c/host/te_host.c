/*
 * te_host.c - host test harness and command-line front end for the te_core library.
 *
 *   te_host --test [testdata_dir] [--case NAME] [--banks compact,mid,full] [-v]
 *        Streams every rf_<case>.bin of testdata/manifest.json line by line through the te_core API and
 *        compares every intermediate and final quantity with the Python reference (SPEC section 6),
 *        printing PASS/FAIL per check and the time of each stage. Exit code = number of failures.
 *   te_host RF.bin NL [options]           -> JSON result on stdout (for MATLAB / Python)
 *        --ns N (2048) --fs F --f0 F --prf F --c F --z0 F --n-pre N --rho F --bank compact|mid|full
 *        --disp ref|incremental --noise-ci --map-out FILE (strain map, float32 nz x nl row-major)
 *        --u-out FILE (displacement map) --probe-out FILE (float64 P)
 *   te_host --mem                          -> memory requirements per region (Nl = 160/120, all banks)
 */
#include "te_core.h"

#include <math.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
static double now_s(void)
{
    LARGE_INTEGER f, c;
    QueryPerformanceFrequency(&f);
    QueryPerformanceCounter(&c);
    return (double)c.QuadPart / (double)f.QuadPart;
}
static double tick_hz(void) { LARGE_INTEGER f; QueryPerformanceFrequency(&f); return (double)f.QuadPart; }
uint32_t te_prof_now(void) { LARGE_INTEGER c; QueryPerformanceCounter(&c); return (uint32_t)c.QuadPart; }
#else
#include <time.h>
static double now_s(void) { struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts); return ts.tv_sec + 1e-9 * ts.tv_nsec; }
static double tick_hz(void) { return 1e6; }
uint32_t te_prof_now(void) { return (uint32_t)(now_s() * 1e6); }
#endif

/* ============================================================ minimal JSON reader (accepts NaN/Infinity) */
enum { J_NULL, J_BOOL, J_NUM, J_STR, J_ARR, J_OBJ };
typedef struct jv {
    int type;
    double num;
    char *str;
    int n;
    struct jv **items;
    char **keys;
} jv;

static const char *jp;
static void jws(void) { while (*jp == ' ' || *jp == '\n' || *jp == '\r' || *jp == '\t') jp++; }
static jv *jnew(int t) { jv *v = (jv *)calloc(1, sizeof(jv)); v->type = t; return v; }
static char *jstr(void)
{
    const char *s = ++jp;
    char *o, *d;
    while (*jp && *jp != '"') { if (*jp == '\\' && jp[1]) jp++; jp++; }
    o = d = (char *)malloc((size_t)(jp - s) + 1);
    while (s < jp) { if (*s == '\\') s++; *d++ = *s++; }
    *d = 0;
    if (*jp == '"') jp++;
    return o;
}
static jv *jparse(void);
static void jpush(jv *v, char *key, jv *it)
{
    v->items = (jv **)realloc(v->items, sizeof(jv *) * (size_t)(v->n + 1));
    v->keys = (char **)realloc(v->keys, sizeof(char *) * (size_t)(v->n + 1));
    v->items[v->n] = it;
    v->keys[v->n] = key;
    v->n++;
}
static jv *jparse(void)
{
    jv *v;
    jws();
    if (*jp == '{') {
        v = jnew(J_OBJ); jp++; jws();
        while (*jp && *jp != '}') {
            char *k;
            jws();
            k = jstr(); jws();
            if (*jp == ':') jp++;
            jpush(v, k, jparse()); jws();
            if (*jp == ',') jp++;
            jws();
        }
        if (*jp == '}') jp++;
        return v;
    }
    if (*jp == '[') {
        v = jnew(J_ARR); jp++; jws();
        while (*jp && *jp != ']') { jpush(v, NULL, jparse()); jws(); if (*jp == ',') jp++; jws(); }
        if (*jp == ']') jp++;
        return v;
    }
    if (*jp == '"') { v = jnew(J_STR); v->str = jstr(); return v; }
    if (!strncmp(jp, "true", 4)) { v = jnew(J_BOOL); v->num = 1; jp += 4; return v; }
    if (!strncmp(jp, "false", 5)) { v = jnew(J_BOOL); v->num = 0; jp += 5; return v; }
    if (!strncmp(jp, "null", 4)) { v = jnew(J_NULL); v->num = NAN; jp += 4; return v; }
    if (!strncmp(jp, "NaN", 3)) { v = jnew(J_NUM); v->num = NAN; jp += 3; return v; }
    if (!strncmp(jp, "Infinity", 8)) { v = jnew(J_NUM); v->num = INFINITY; jp += 8; return v; }
    if (!strncmp(jp, "-Infinity", 9)) { v = jnew(J_NUM); v->num = -INFINITY; jp += 9; return v; }
    {
        char *end;
        v = jnew(J_NUM);
        v->num = strtod(jp, &end);
        jp = end > jp ? end : jp + 1;
        return v;
    }
}
static jv *jget(jv *v, const char *key)
{
    int i;
    if (!v || v->type != J_OBJ) return NULL;
    for (i = 0; i < v->n; i++) if (!strcmp(v->keys[i], key)) return v->items[i];
    return NULL;
}
/* dotted path lookup "a.b.c" */
static jv *jpath(jv *v, const char *path)
{
    char buf[256], *p, *q;
    strncpy(buf, path, sizeof(buf) - 1); buf[sizeof(buf) - 1] = 0;
    for (p = buf; v && p && *p; p = q) {
        q = strchr(p, '.');
        if (q) *q++ = 0;
        v = jget(v, p);
    }
    return v;
}
static double jnum(jv *root, const char *path)
{
    jv *v = jpath(root, path);
    return v ? v->num : NAN;
}

/* ============================================================ files */
static void *read_file(const char *path, size_t *len)
{
    FILE *f = fopen(path, "rb");
    void *buf;
    long n;
    if (!f) return NULL;
    fseek(f, 0, SEEK_END); n = ftell(f); fseek(f, 0, SEEK_SET);
    buf = malloc((size_t)n + 1);
    if (fread(buf, 1, (size_t)n, f) != (size_t)n) { fclose(f); free(buf); return NULL; }
    ((char *)buf)[n] = 0;
    fclose(f);
    if (len) *len = (size_t)n;
    return buf;
}

static double *read_f64(const char *dir, const char *cs, const char *name, size_t expect)
{
    char path[1024];
    size_t len;
    double *d;
    snprintf(path, sizeof(path), "%s/%s_%s.bin", dir, cs, name);
    d = (double *)read_file(path, &len);
    if (!d) { fprintf(stderr, "cannot read %s\n", path); return NULL; }
    if (expect && len != expect * sizeof(double)) { fprintf(stderr, "%s: size %zu != %zu\n", path, len, expect * 8); free(d); return NULL; }
    return d;
}

/* ============================================================ memory (host allocator) */
typedef struct { void *line, *map, *est; te_mem_t mem; } host_mem_t;

static int host_alloc(const te_cfg_t *cfg, int ns, int nl, const int *banks, int nbanks, host_mem_t *hm)
{
    te_cfg_t c = *cfg;
    te_mem_req_t rq;
    size_t line = 0, map = 0, est = 0;
    int i, err;
    for (i = 0; i < nbanks; i++) {
        c.bank = banks[i];
        if ((err = te_mem_required(&c, ns, nl, &rq)) != TE_OK) return err;
        if (rq.line_bytes > line) line = rq.line_bytes;
        if (rq.map_bytes > map) map = rq.map_bytes;
        if (rq.est_bytes > est) est = rq.est_bytes;
    }
    hm->line = malloc(line); hm->map = malloc(map); hm->est = malloc(est);
    hm->mem.line = hm->line; hm->mem.line_bytes = line;
    hm->mem.map = hm->map; hm->mem.map_bytes = map;
    hm->mem.est = hm->est; hm->mem.est_bytes = est;
    return (hm->line && hm->map && hm->est) ? TE_OK : TE_ERR_MEM;
}
static void host_free(host_mem_t *hm) { free(hm->line); free(hm->map); free(hm->est); }

static const char *bank_name(int b) { return b == TE_BANK_FULL ? "full" : (b == TE_BANK_MID ? "mid" : "compact"); }
static int bank_parse(const char *s)
{
    if (!strcmp(s, "full")) return TE_BANK_FULL;
    if (!strcmp(s, "mid")) return TE_BANK_MID;
    if (!strcmp(s, "compact")) return TE_BANK_COMPACT;
    return -99;
}

/* ============================================================ checks */
static int n_pass, n_fail, verbose;
static FILE *table;   /* summary rows (markdown) */

static void report(const char *cs, const char *grp, const char *name, double val, double tol, int pass,
                   const char *what)
{
    if (pass) n_pass++; else n_fail++;
    printf("[%s] %-8s %-14s %-22s %-12s %.3e  (tol %.1e)\n", pass ? "PASS" : "FAIL", cs, grp, name, what, val, tol);
    if (table) fprintf(table, "| %s | %s | %s | %s %.2e | %.1e | %s |\n", cs, grp, name, what, val, tol, pass ? "PASS" : "**FAIL**");
}

static double maxabs_diff_real(const te_real *a, const double *b, size_t n, double *bmax)
{
    size_t i;
    double m = 0.0, bm = 0.0;
    for (i = 0; i < n; i++) {
        double d = fabs((double)a[i] - b[i]);
        if (d > m || d != d) m = d;
        if (fabs(b[i]) > bm) bm = fabs(b[i]);
    }
    if (bmax) *bmax = bm;
    return m;
}
static double maxabs_diff(const double *a, const double *b, size_t n)
{
    size_t i;
    double m = 0.0;
    for (i = 0; i < n; i++) { double d = fabs(a[i] - b[i]); if (d > m || d != d) m = d; }
    return m;
}
static double rel_l2(const double *a, const double *b, size_t n)
{
    size_t i;
    double num = 0.0, den = 0.0;
    for (i = 0; i < n; i++) { num += (a[i] - b[i]) * (a[i] - b[i]); den += b[i] * b[i]; }
    return sqrt(num / den);
}
static void check_abs(const char *cs, const char *grp, const char *name, double c, double r, double tol)
{
    double d = fabs(c - r);
    int pass;
    if (isnan(c) && isnan(r)) { d = 0.0; pass = 1; }
    else if (isinf(c) && isinf(r) && (c > 0) == (r > 0)) { d = 0.0; pass = 1; }
    else pass = d <= tol;
    if (verbose) printf("         %-22s C %.10g  ref %.10g\n", name, c, r);
    report(cs, grp, name, d, tol, pass, "|diff|");
}
static void check_eq(const char *cs, const char *grp, const char *name, int c, int r)
{
    report(cs, grp, name, fabs((double)(c - r)), 0.0, c == r, "diff");
    if (c != r) printf("         %s: C %d  ref %d\n", name, c, r);
}

/* noise covariance from the factored model */
static void build_cz_ct(const te_ctx_t *c, double *Cz, double *Ct)
{
    int i, j, nz = c->nz, nt = c->nl;
    for (i = 0; i < nz; i++)
        for (j = 0; j < nz; j++) Cz[i * nz + j] = c->noise_s[i] * c->noise_rz[i > j ? i - j : j - i] * c->noise_s[j];
    for (i = 0; i < nt; i++)
        for (j = 0; j < nt; j++) Ct[i * nt + j] = c->noise_rt[i > j ? i - j : j - i];
}

static void check_estimates(const char *cs, const char *grp, jv *man, const te_ctx_t *ctx,
                            const te_result_t *r, int bank, const char *dir, int check_noise)
{
    char p[256], name[64];
    const char *bn = bank_name(bank);
    double *Aref, *Bref;
    int M = ctx->M, j;
    double tol_c = 1e-3, tol_ci = 5e-3;

#define REF(key) (snprintf(p, sizeof p, "cases.%s.estimates.%s.%s", cs, bn, key), jnum(man, p))
    check_eq(cs, grp, "M", M, (int)REF("M"));
    snprintf(name, sizeof name, "A_%s", bn);
    Aref = read_f64(dir, cs, name, (size_t)M);
    snprintf(name, sizeof name, "B_%s", bn);
    Bref = read_f64(dir, cs, name, (size_t)M);
    if (Aref && Bref) {
        double ra = rel_l2(ctx->A, Aref, (size_t)M), rb = rel_l2(ctx->B, Bref, (size_t)M);
        snprintf(name, sizeof name, "A_%s", bn); report(cs, grp, name, ra, 1e-3, ra <= 1e-3, "relL2");
        snprintf(name, sizeof name, "B_%s", bn); report(cs, grp, name, rb, 1e-3, rb <= 1e-3, "relL2");
    } else {
        report(cs, grp, "A/B files", 1, 0, 0, "missing");
    }
    free(Aref); free(Bref);
    if (check_noise) {
        int nz = ctx->nz, nt = ctx->nl;
        double *Cz = (double *)malloc(sizeof(double) * nz * nz), *Ct = (double *)malloc(sizeof(double) * nt * nt);
        double *Czr = read_f64(dir, cs, "Cz", (size_t)nz * nz), *Ctr = read_f64(dir, cs, "Ct", (size_t)nt * nt);
        build_cz_ct(ctx, Cz, Ct);
        if (Czr && Ctr) {
            double a = rel_l2(Cz, Czr, (size_t)nz * nz), b = rel_l2(Ct, Ctr, (size_t)nt * nt);
            report(cs, grp, "Cz", a, 1e-3, a <= 1e-3, "relFro");
            report(cs, grp, "Ct", b, 1e-3, b <= 1e-3, "relFro");
        }
        free(Cz); free(Ct); free(Czr); free(Ctr);
    }
    snprintf(name, sizeof name, "c_%s", bn);
    check_abs(cs, grp, name, r->c, REF("w1cue.c"), tol_c);
    snprintf(name, sizeof name, "c_lo_%s", bn);
    check_abs(cs, grp, name, r->lo, REF("w1cue.lo"), tol_ci);
    snprintf(name, sizeof name, "c_hi_%s", bn);
    check_abs(cs, grp, name, r->hi, REF("w1cue.hi"), tol_ci);
    snprintf(name, sizeof name, "se_jk_%s", bn);
    check_abs(cs, grp, name, r->se_jk, REF("w1cue.se_jk"), tol_ci);
    snprintf(name, sizeof name, "n_jk_%s", bn);
    check_eq(cs, grp, name, r->n_jk, (int)REF("w1cue.n_jk"));
    {
        double dmax = 0.0;
        jv *arr;
        snprintf(p, sizeof p, "cases.%s.estimates.%s.w1cue.c_jk", cs, bn);
        arr = jpath(man, p);
        if (arr && arr->type == J_ARR && arr->n == r->n_jk)
            for (j = 0; j < arr->n; j++) { double d = fabs(r->c_jk[j] - arr->items[j]->num); if (d > dmax) dmax = d; }
        else dmax = INFINITY;
        snprintf(name, sizeof name, "c_jk_%s", bn);
        report(cs, grp, name, dmax, tol_c, dmax <= tol_c, "max|diff|");
    }
    snprintf(name, sizeof name, "w1_ok_%s", bn);
    check_eq(cs, grp, name, r->w1_ok, (int)REF("w1cue.ok"));
    if (!isnan(r->lo_noise)) {
        snprintf(name, sizeof name, "lo_noise_%s", bn);
        check_abs(cs, grp, name, r->lo_noise, REF("w1cue.lo_noise"), tol_ci);
        snprintf(name, sizeof name, "hi_noise_%s", bn);
        check_abs(cs, grp, name, r->hi_noise, REF("w1cue.hi_noise"), tol_ci);
    }
    /* E = 3 rho c^2: |dE| = 6 c |dc| -> tolerance derived from the speed tolerances */
    snprintf(name, sizeof name, "E_%s", bn);
    {   /* k3 = 3 rho / 1000 = 3 (rho = 1000): dE = 2 k3 c dc (+ second-order slack) */
        double k3 = 3.0 * ctx->cfg.rho / 1000.0;
        check_abs(cs, grp, name, r->E, REF("w1cue.E"), 2.0 * k3 * r->c * tol_c * 1.01);
        snprintf(name, sizeof name, "E_lo_%s", bn);
        check_abs(cs, grp, name, r->E_lo, REF("w1cue.E_lo"), 2.0 * k3 * r->lo * tol_ci * 1.01);
        snprintf(name, sizeof name, "E_hi_%s", bn);
        check_abs(cs, grp, name, r->E_hi, REF("w1cue.E_hi"), 2.0 * k3 * r->hi * tol_ci * 1.01);
    }
    if (bank == TE_BANK_COMPACT) {   /* xcorr does not depend on the bank: check once */
        check_abs(cs, grp, "xcorr_c", r->xc_c, REF("xcorr.c"), tol_c);
        check_abs(cs, grp, "xcorr_lo", r->xc_lo, REF("xcorr.lo"), tol_ci);
        check_abs(cs, grp, "xcorr_hi", r->xc_hi, REF("xcorr.hi"), tol_ci);
        check_eq(cs, grp, "xcorr_ok", r->xc_ok, (int)REF("xcorr.ok"));
        check_eq(cs, grp, "xcorr_window_ok", r->xc_window_ok, (int)REF("xcorr.window_ok"));
    }
#undef REF
}

static double prof_ms(const te_prof_t *p, int st) { return 1e3 * (double)p->ticks[st] / tick_hz(); }

typedef struct { char cs[32]; int nl; double c_true; double c[3], cr[3], lo[3], hi[3], lor[3], hir[3]; double t_line_ms, t_maps_ms, t_est_ms[3]; unsigned q[3]; double mfma[3], kent[3]; } sumrow_t;

static int run_case(jv *man, const char *dir, const char *cs, const int *banks, int nbanks, sumrow_t *sr)
{
    char path[1024], p[256];
    size_t len;
    int16_t *rf;
    int ns, nl, n, b, err;
    te_cfg_t cfg;
    te_ctx_t *ctx = (te_ctx_t *)calloc(1, sizeof(te_ctx_t));
    host_mem_t hm;
    double t0, t_push, t_maps, bmax, *Pref, *uref, *eref, *zref, *tref;
    te_result_t res;
    te_prof_t pr0;

    snprintf(p, sizeof p, "cases.%s.n_samples", cs); ns = (int)jnum(man, p);
    snprintf(p, sizeof p, "cases.%s.n_lines", cs); nl = (int)jnum(man, p);
    snprintf(path, sizeof path, "%s/rf_%s.bin", dir, cs);
    rf = (int16_t *)read_file(path, &len);
    if (!rf || len != (size_t)ns * nl * 2) { fprintf(stderr, "bad rf file %s\n", path); return 1; }
    te_cfg_default(&cfg);
    cfg.want_noise_ci = 1;
    cfg.bank = banks[0];
    if ((err = host_alloc(&cfg, ns, nl, banks, nbanks, &hm)) != TE_OK) { fprintf(stderr, "alloc: %s\n", te_strerror(err)); return 1; }
    if ((err = te_init(ctx, &cfg, ns, nl, &hm.mem)) != TE_OK) { fprintf(stderr, "te_init: %s\n", te_strerror(err)); return 1; }
    printf("\n=== case %s  (Ns=%d, Nl=%d, c_true=%.1f m/s) ===\n", cs, ns, nl, jnum(man, (snprintf(p, sizeof p, "cases.%s.c_true", cs), p)));
    t0 = now_s();
    for (n = 0; n < nl; n++) {
        if ((err = te_push_line(ctx, rf + (size_t)n * ns)) != TE_OK) { fprintf(stderr, "push: %s\n", te_strerror(err)); return 1; }
    }
    t_push = now_s() - t0;
    t0 = now_s();
    te_finish_maps(ctx);
    t_maps = now_s() - t0;
    printf("RF stage: %.2f ms total, %.1f us/line [IQ %.1f, align %.1f, disp %.1f us/line]; maps (u, strain, baseline) %.2f ms\n",
           1e3 * t_push, 1e6 * t_push / nl, 1e3 * prof_ms(&ctx->prof, TE_P_IQ) / nl, 1e3 * prof_ms(&ctx->prof, TE_P_ALIGN) / nl,
           1e3 * prof_ms(&ctx->prof, TE_P_DISP) / nl, 1e3 * t_maps);
    sr->t_line_ms = 1e6 * t_push / nl;   /* us per line */
    sr->t_maps_ms = 1e3 * t_maps;
    strncpy(sr->cs, cs, sizeof(sr->cs) - 1);
    sr->nl = nl;
    snprintf(p, sizeof p, "cases.%s.c_true", cs); sr->c_true = jnum(man, p);

    /* ---- intermediate maps ---- */
    Pref = read_f64(dir, cs, "P", (size_t)nl);
    uref = read_f64(dir, cs, "u", (size_t)ctx->nz * nl);
    eref = read_f64(dir, cs, "e", (size_t)ctx->nz * nl);
    zref = read_f64(dir, cs, "z", (size_t)ctx->nz);
    tref = read_f64(dir, cs, "t", (size_t)nl);
    if (!Pref || !uref || !eref || !zref || !tref) return 1;
    snprintf(p, sizeof p, "cases.%s.fbar", cs);
    check_abs(cs, "rf", "fbar_MHz", ctx->fbar, jnum(man, p), 1e-6);
    report(cs, "rf", "z_grid", maxabs_diff(ctx->z, zref, (size_t)ctx->nz), 1e-12, maxabs_diff(ctx->z, zref, (size_t)ctx->nz) <= 1e-12, "max|diff|");
    report(cs, "rf", "t_axis", maxabs_diff(ctx->t, tref, (size_t)nl), 1e-12, maxabs_diff(ctx->t, tref, (size_t)nl) <= 1e-12, "max|diff|");
    {
        double d = maxabs_diff(ctx->P, Pref, (size_t)nl);
        report(cs, "rf", "probe_P_mm", d, 1e-4, d <= 1e-4, "max|diff|");
    }
    {
        double d = maxabs_diff_real(ctx->ph, uref, (size_t)ctx->nz * nl, &bmax);
        report(cs, "rf", "u_map_rel", d / bmax, 1e-3, d <= 1e-3 * bmax, "max/max|u|");
        d = maxabs_diff_real(ctx->e, eref, (size_t)ctx->nz * nl, &bmax);
        report(cs, "rf", "strain_map_rel", d / bmax, 1e-3, d <= 1e-3 * bmax, "max/max|e|");
    }

    /* ---- end-to-end estimates (C strain map) ---- */
    for (b = 0; b < nbanks; b++) {
        int bi = banks[b];
        char grp[32];
        pr0 = ctx->prof;
        t0 = now_s();
        if ((err = te_estimate(ctx, bi, &res)) != TE_OK) { fprintf(stderr, "te_estimate: %s\n", te_strerror(err)); return 1; }
        t0 = now_s() - t0;
        printf("estimate[%s] M=%d: %.2f ms [bank+moments %.2f, noise %.2f, gram %.2f, CUE %.2f, noise-CI %.2f, jackknife %.2f, xcorr %.2f] (%u Cholesky, %.1f M multiply-adds, %.0f k Cov g entries)\n",
               bank_name(bi), ctx->M, 1e3 * t0,
               prof_ms(&ctx->prof, TE_P_BANK) - prof_ms(&pr0, TE_P_BANK), prof_ms(&ctx->prof, TE_P_NOISE) - prof_ms(&pr0, TE_P_NOISE),
               prof_ms(&ctx->prof, TE_P_GRAM) - prof_ms(&pr0, TE_P_GRAM), prof_ms(&ctx->prof, TE_P_CUE) - prof_ms(&pr0, TE_P_CUE),
               prof_ms(&ctx->prof, TE_P_NCI) - prof_ms(&pr0, TE_P_NCI), prof_ms(&ctx->prof, TE_P_JK) - prof_ms(&pr0, TE_P_JK),
               prof_ms(&ctx->prof, TE_P_XCORR) - prof_ms(&pr0, TE_P_XCORR), ctx->prof.q_evals - pr0.q_evals,
               1e-6 * (double)(ctx->prof.q_fma - pr0.q_fma), 1e-3 * (double)(ctx->prof.q_entries - pr0.q_entries));
        printf("         c = %.6f [%.6f, %.6f] m/s  E = %.3f kPa  xcorr %.6f  noise: ell_z %.3f nu_z %g ell_t %.3f nu_t %g  status 0x%02x\n",
               res.c, res.lo, res.hi, res.E, res.xc_c, res.ell_z, res.nu_z, res.ell_t, res.nu_t, res.status);
        snprintf(grp, sizeof grp, "e2e");
        check_estimates(cs, grp, man, ctx, &res, bi, dir, b == 0);
        {
            int slot = bi == TE_BANK_COMPACT ? 0 : (bi == TE_BANK_MID ? 1 : 2);
            snprintf(p, sizeof p, "cases.%s.estimates.%s.w1cue.c", cs, bank_name(bi)); sr->cr[slot] = jnum(man, p);
            snprintf(p, sizeof p, "cases.%s.estimates.%s.w1cue.lo", cs, bank_name(bi)); sr->lor[slot] = jnum(man, p);
            snprintf(p, sizeof p, "cases.%s.estimates.%s.w1cue.hi", cs, bank_name(bi)); sr->hir[slot] = jnum(man, p);
            sr->c[slot] = res.c; sr->lo[slot] = res.lo; sr->hi[slot] = res.hi;
            sr->t_est_ms[slot] = 1e3 * t0; sr->q[slot] = ctx->prof.q_evals - pr0.q_evals;
            sr->mfma[slot] = 1e-6 * (double)(ctx->prof.q_fma - pr0.q_fma);
            sr->kent[slot] = 1e-3 * (double)(ctx->prof.q_entries - pr0.q_entries);
        }
    }
    /* ---- estimation stage alone on the reference strain map (isolates the estimator) ---- */
    te_load_strain(ctx, eref);
    for (b = 0; b < nbanks; b++) {
        if ((err = te_estimate(ctx, banks[b], &res)) != TE_OK) { fprintf(stderr, "te_estimate: %s\n", te_strerror(err)); return 1; }
        check_estimates(cs, "est(ref e)", man, ctx, &res, banks[b], dir, b == 0);
    }
    free(Pref); free(uref); free(eref); free(zref); free(tref);
    free(rf);
    host_free(&hm);
    free(ctx);
    return 0;
}

static int cmd_test(int argc, char **argv)
{
    const char *dir = "../testdata", *only = NULL;
    int banks[3] = {TE_BANK_COMPACT, TE_BANK_MID, TE_BANK_FULL}, nbanks = 3, i;
    char path[1024];
    jv *man, *cases;
    sumrow_t rows[16];
    int nrow = 0;
    for (i = 2; i < argc; i++) {
        if (!strcmp(argv[i], "--case") && i + 1 < argc) only = argv[++i];
        else if (!strcmp(argv[i], "-v")) verbose = 1;
        else if (!strcmp(argv[i], "--table") && i + 1 < argc) table = fopen(argv[++i], "w");
        else if (!strcmp(argv[i], "--banks") && i + 1 < argc) {
            char buf[64], *t;
            strncpy(buf, argv[++i], 63); buf[63] = 0;
            nbanks = 0;
            for (t = strtok(buf, ","); t && nbanks < 3; t = strtok(NULL, ",")) {
                int b = bank_parse(t);
                if (b < 0 && b != TE_BANK_FULL) { fprintf(stderr, "bad bank %s\n", t); return 2; }
                banks[nbanks++] = b;
            }
        } else dir = argv[i];
    }
    snprintf(path, sizeof path, "%s/manifest.json", dir);
    jp = (const char *)read_file(path, NULL);
    if (!jp) { fprintf(stderr, "cannot read %s\n", path); return 2; }
    man = jparse();
    cases = jget(man, "cases");
    if (!cases) { fprintf(stderr, "manifest: no cases\n"); return 2; }
#ifdef TE_MAP_DOUBLE
    printf("te_host %s (maps/RF stage in float64)\n", TE_CORE_VERSION);
#else
    printf("te_host %s (maps/RF stage in float32, as on the MCU)\n", TE_CORE_VERSION);
#endif
    if (table) fprintf(table, "| case | group | check | value | tol | result |\n|---|---|---|---|---|---|\n");
    for (i = 0; i < cases->n; i++) {
        if (only && strcmp(only, cases->keys[i])) continue;
        memset(&rows[nrow], 0, sizeof(rows[nrow]));
        if (run_case(man, dir, cases->keys[i], banks, nbanks, &rows[nrow])) n_fail++;
        if (nrow < 15) nrow++;
    }
    printf("\n=== summary: W1-CUE c [95%% CI] (C vs Python), m/s ===\n");
    printf("%-8s %4s %6s | %-34s | %-34s | %-34s\n", "case", "Nl", "c_true", "compact", "mid", "full");
    for (i = 0; i < nrow; i++) {
        int s;
        printf("%-8s %4d %6.2f |", rows[i].cs, rows[i].nl, rows[i].c_true);
        for (s = 0; s < 3; s++) {
            if (rows[i].c[s] == 0.0) { printf(" %-32s |", "(not run)"); continue; }
            printf(" %.4f [%.4f,%.4f] d=%.1e |", rows[i].c[s], rows[i].lo[s], rows[i].hi[s], fabs(rows[i].c[s] - rows[i].cr[s]));
        }
        printf("\n");
        if (table) {
            fprintf(table, "%s| %s | %d | %.2f |", i ? "" : "\n| case | Nl | c_true | compact C (ref) | mid C (ref) | full C (ref) |\n|---|---|---|---|---|---|\n",
                    rows[i].cs, rows[i].nl, rows[i].c_true);
            for (s = 0; s < 3; s++)
                fprintf(table, " %.5f [%.4f, %.4f] (%.5f) |", rows[i].c[s], rows[i].lo[s], rows[i].hi[s], rows[i].cr[s]);
            fprintf(table, "\n");
        }
    }
    printf("\n=== host timing per case: RF us/line, maps ms, estimate ms (compact / mid / full) ===\n");
    for (i = 0; i < nrow; i++)
        printf("%-8s %6.1f us/line  maps %.2f ms  est %.1f / %.1f / %.1f ms  (Cholesky %u / %u / %u)\n", rows[i].cs, rows[i].t_line_ms,
               rows[i].t_maps_ms, rows[i].t_est_ms[0], rows[i].t_est_ms[1], rows[i].t_est_ms[2], rows[i].q[0], rows[i].q[1], rows[i].q[2]);
    printf("\n=== CUE + jackknife op counts: Cholesky + solve multiply-adds [M], Cov g entries formed [k] ===\n");
    for (i = 0; i < nrow; i++)
        printf("%-8s compact %7.1f M %6.0f k | mid %7.1f M %6.0f k | full %8.1f M %7.0f k\n", rows[i].cs, rows[i].mfma[0],
               rows[i].kent[0], rows[i].mfma[1], rows[i].kent[1], rows[i].mfma[2], rows[i].kent[2]);
    printf("\nTOTAL: %d PASS, %d FAIL\n", n_pass, n_fail);
    if (table) fclose(table);
    return n_fail;
}

/* ============================================================ memory table */
static int cmd_mem(void)
{
    int nls[2] = {160, 120}, banks[3] = {TE_BANK_COMPACT, TE_BANK_MID, TE_BANK_FULL}, i, b, nci;
    printf("te_core memory requirements (Ns = 2048, sizeof(te_real) = %d, sizeof(te_ctx_t) = %d)\n",
           (int)sizeof(te_real), (int)sizeof(te_ctx_t));
    printf("%4s %-8s %5s %4s %4s | %10s %10s %10s %10s | %s\n", "Nl", "bank", "M", "kz", "kt", "line B", "map B", "est B", "total B", "noise_ci");
    for (nci = 0; nci < 2; nci++)
        for (i = 0; i < 2; i++)
            for (b = 0; b < 3; b++) {
                te_cfg_t cfg;
                te_mem_req_t rq;
                te_cfg_default(&cfg);
                cfg.bank = banks[b];
                cfg.want_noise_ci = nci;
                te_mem_required(&cfg, 2048, nls[i], &rq);
                printf("%4d %-8s %5d %4d %4d | %10zu %10zu %10zu %10zu | %d\n", nls[i], bank_name(banks[b]), rq.M, rq.kz, rq.kt,
                       rq.line_bytes, rq.map_bytes, rq.est_bytes, rq.line_bytes + rq.map_bytes + rq.est_bytes, nci);
            }
    return 0;
}

/* ============================================================ CLI: one RF file -> JSON */
static void jnumout(const char *k, double v, int last)
{
    if (isnan(v)) printf("  \"%s\": null%s\n", k, last ? "" : ",");
    else if (isinf(v)) printf("  \"%s\": %s%s\n", k, v > 0 ? "1e999" : "-1e999", last ? "" : ",");
    else printf("  \"%s\": %.17g%s\n", k, v, last ? "" : ",");
}

static int cmd_run(int argc, char **argv)
{
    const char *rfpath = argv[1], *map_out = NULL, *u_out = NULL, *p_out = NULL;
    int nl = atoi(argv[2]), ns = 2048, i, n, err;
    te_cfg_t cfg;
    te_ctx_t *ctx = (te_ctx_t *)calloc(1, sizeof(te_ctx_t));
    host_mem_t hm;
    te_result_t r;
    size_t len;
    int16_t *rf;
    double t0, t_rf, t_est;
    te_cfg_default(&cfg);
    cfg.bank = TE_BANK_MID;
    for (i = 3; i < argc; i++) {
        const char *a = argv[i], *v = i + 1 < argc ? argv[i + 1] : "";
        if (!strcmp(a, "--ns")) ns = atoi(v), i++;
        else if (!strcmp(a, "--fs")) cfg.fs_mhz = atof(v), i++;
        else if (!strcmp(a, "--f0")) cfg.f0_mhz = atof(v), i++;
        else if (!strcmp(a, "--prf")) cfg.prf_khz = atof(v), i++;
        else if (!strcmp(a, "--c")) cfg.c_us = atof(v), i++;
        else if (!strcmp(a, "--z0")) cfg.z0_mm = atof(v), i++;
        else if (!strcmp(a, "--n-pre")) cfg.n_pre = atoi(v), i++;
        else if (!strcmp(a, "--rho")) cfg.rho = atof(v), i++;
        else if (!strcmp(a, "--bank")) { cfg.bank = bank_parse(v); i++; if (cfg.bank < -1) { fprintf(stderr, "bad bank\n"); return 2; } }
        else if (!strcmp(a, "--disp")) { cfg.disp = !strcmp(v, "incremental") ? TE_DISP_INCREMENTAL : TE_DISP_REF; i++; }
        else if (!strcmp(a, "--noise-ci")) cfg.want_noise_ci = 1;
        else if (!strcmp(a, "--map-out")) map_out = v, i++;
        else if (!strcmp(a, "--u-out")) u_out = v, i++;
        else if (!strcmp(a, "--probe-out")) p_out = v, i++;
        else { fprintf(stderr, "unknown option %s\n", a); return 2; }
    }
    rf = (int16_t *)read_file(rfpath, &len);
    if (!rf || nl < 3 || len != (size_t)ns * nl * 2) { fprintf(stderr, "cannot read %s as %d x %d int16\n", rfpath, ns, nl); return 2; }
    if ((err = host_alloc(&cfg, ns, nl, &cfg.bank, 1, &hm)) != TE_OK || (err = te_init(ctx, &cfg, ns, nl, &hm.mem)) != TE_OK) {
        fprintf(stderr, "init: %s\n", te_strerror(err));
        return 2;
    }
    t0 = now_s();
    for (n = 0; n < nl; n++) te_push_line(ctx, rf + (size_t)n * ns);
    t_rf = now_s() - t0;
    t0 = now_s();
    if ((err = te_finish(ctx, &r)) != TE_OK) { fprintf(stderr, "finish: %s\n", te_strerror(err)); return 2; }
    t_est = now_s() - t0;
    printf("{\n  \"version\": \"%s\",\n  \"bank\": \"%s\",\n  \"status\": %u,\n  \"M\": %d,\n", TE_CORE_VERSION, bank_name(cfg.bank), r.status, r.M);
    printf("  \"n_samples\": %d,\n  \"n_lines\": %d,\n  \"n_depths\": %d,\n  \"n_base\": %d,\n", r.n_samples, r.n_lines, r.n_depths, r.n_base);
    printf("  \"w1_ok\": %s,\n  \"ci_ok\": %s,\n  \"xcorr_ok\": %s,\n  \"xcorr_window_ok\": %s,\n  \"noise_white\": %s,\n",
           r.w1_ok ? "true" : "false", r.ci_ok ? "true" : "false", r.xc_ok ? "true" : "false", r.xc_window_ok ? "true" : "false",
           r.noise_white ? "true" : "false");
    printf("  \"n_jk\": %d,\n  \"c_jk\": [", r.n_jk);
    for (i = 0; i < r.n_jk; i++) printf("%s%.17g", i ? ", " : "", r.c_jk[i]);
    printf("],\n");
    jnumout("c", r.c, 0); jnumout("lo", r.lo, 0); jnumout("hi", r.hi, 0); jnumout("se_jk", r.se_jk, 0);
    jnumout("E", r.E, 0); jnumout("E_lo", r.E_lo, 0); jnumout("E_hi", r.E_hi, 0);
    jnumout("lo_noise", r.lo_noise, 0); jnumout("hi_noise", r.hi_noise, 0);
    jnumout("xcorr_c", r.xc_c, 0); jnumout("xcorr_lo", r.xc_lo, 0); jnumout("xcorr_hi", r.xc_hi, 0);
    jnumout("xcorr_E", r.xc_E, 0);
    jnumout("fbar_mhz", r.fbar_mhz, 0); jnumout("probe_max_mm", r.probe_max_mm, 0);
    jnumout("ell_z", r.ell_z, 0); jnumout("nu_z", isinf(r.nu_z) ? 1e9 : r.nu_z, 0);
    jnumout("ell_t", r.ell_t, 0); jnumout("nu_t", isinf(r.nu_t) ? 1e9 : r.nu_t, 0);
    jnumout("roi_t_max", r.roi_t[1], 0);
    jnumout("ms_rf_stage", 1e3 * t_rf, 0); jnumout("ms_estimation", 1e3 * t_est, 1);
    printf("}\n");
    if (map_out || u_out) {
        size_t nn = (size_t)ctx->nz * nl, k;
        float *buf = (float *)malloc(sizeof(float) * nn);
        FILE *f;
        if (map_out && (f = fopen(map_out, "wb"))) { for (k = 0; k < nn; k++) buf[k] = (float)ctx->e[k]; fwrite(buf, sizeof(float), nn, f); fclose(f); }
        if (u_out && (f = fopen(u_out, "wb"))) { for (k = 0; k < nn; k++) buf[k] = (float)ctx->ph[k]; fwrite(buf, sizeof(float), nn, f); fclose(f); }
        free(buf);
    }
    if (p_out) { FILE *f = fopen(p_out, "wb"); if (f) { fwrite(ctx->P, sizeof(double), (size_t)nl, f); fclose(f); } }
    host_free(&hm);
    free(ctx);
    free(rf);
    return 0;
}

#if defined(TE_HOST_FTZ) && (defined(__x86_64__) || defined(__i386__))
#include <xmmintrin.h>
#endif

int main(int argc, char **argv)
{
#if defined(TE_HOST_FTZ) && (defined(__x86_64__) || defined(__i386__))
    /* x86 SSE: flush-to-zero + denormals-are-zero (subnormal float32 operands cost ~100 cycles on x86; the
       Cortex-M7 FPU handles subnormals without penalty, or flushes them with FPSCR.FZ) */
    _mm_setcsr(_mm_getcsr() | 0x8040u);
#endif
    if (argc >= 2 && !strcmp(argv[1], "--test")) return cmd_test(argc, argv);
    if (argc >= 2 && !strcmp(argv[1], "--mem")) return cmd_mem();
    if (argc >= 3 && argv[1][0] != '-') return cmd_run(argc, argv);
    fprintf(stderr,
            "usage:\n  te_host --test [testdata_dir] [--case NAME] [--banks compact,mid,full] [--table out.md] [-v]\n"
            "  te_host RF.bin NL [--ns 2048] [--fs 20] [--f0 3.5] [--prf 2] [--c 1.54] [--z0 0] [--n-pre 20] [--rho 1000]\n"
            "                    [--bank mid|compact|full] [--disp ref|incremental] [--noise-ci]\n"
            "                    [--map-out e.f32] [--u-out u.f32] [--probe-out P.f64]\n"
            "  te_host --mem\n");
    return 2;
}
