/* te_cfg.c - configuration defaults, derived constants, memory layout, init / streaming entry points. */
#include "te_internal.h"

void te_cfg_default(te_cfg_t *c)
{
    memset(c, 0, sizeof(*c));
    c->fs_mhz = 20.0;
    c->f0_mhz = 3.5;
    c->c_us = 1.54;
    c->prf_khz = 2.0;
    c->z0_mm = 0.0;
    c->n_pre = 20;
    c->dec = 4;
    c->lpf_taps = 31;
    c->lpf_cut_mhz = 2.0;
    c->loupas_half_mm = 1.0;
    c->strain_half_mm = 2.5;
    c->z_out[0] = 20.0; c->z_out[1] = 70.0; c->z_out[2] = 0.5;
    c->roi_z[0] = 25.0; c->roi_z[1] = 65.0;
    c->roi_t_max = 90.0;
    c->bank = TE_BANK_FULL;
    c->disp = TE_DISP_REF;
    c->lam = 0.1;
    c->q = 6;
    c->rho = 1000.0;
    c->jk_groups = 5;
    c->n_cand = 2;
    c->n_fine = 2;
    c->margin_mm = 1.5;
    c->want_noise_ci = 0;
}

/* te_ref.out_grid: np.round(np.arange(a, b + 1e-9, s), 10) */
int te_out_grid(const te_cfg_t *cfg, double *z)
{
    double a = cfg->z_out[0], b = cfg->z_out[1], s = cfg->z_out[2];
    double len = ceil((b + 1e-9 - a) / s);
    int n, i;
    if (!(s > 0.0) || !(len >= 1.0) || len > 100000.0) return 0;
    n = (int)len;
    if (z) for (i = 0; i < n; i++) z[i] = rint((a + (double)i * s) * 1e10) / 1e10;
    return n;
}

static void bank_lists(int bank, te_bankdim_t *bd)
{
    static const double fz[3] = {4.0, 7.0, 12.0}, ft[3] = {3.0, 6.0, 10.0};
    static const double cz[2] = {7.0, 12.0}, ct[2] = {6.0, 10.0};
    int i;
    if (bank == TE_BANK_COMPACT) {
        bd->nhz = 2; bd->nht = 2;
        for (i = 0; i < 2; i++) { bd->hz[i] = cz[i]; bd->ht[i] = ct[i]; }
    } else if (bank == TE_BANK_MID) {
        bd->nhz = 3; bd->nht = 2;
        for (i = 0; i < 3; i++) bd->hz[i] = fz[i];
        for (i = 0; i < 2; i++) bd->ht[i] = ct[i];
    } else {
        bd->nhz = 3; bd->nht = 3;
        for (i = 0; i < 3; i++) { bd->hz[i] = fz[i]; bd->ht[i] = ft[i]; }
    }
}

int te_bank_dims(const te_cfg_t *cfg, int bank, int nl, const double *t, te_bankdim_t *bd)
{
    int i;
    double tend = t ? t[nl - 1] : ((double)(nl - 1) - (double)cfg->n_pre) / cfg->prf_khz;
    memset(bd, 0, sizeof(*bd));
    bank_lists(bank, bd);
    bd->roi_t1 = cfg->roi_t_max < tend ? cfg->roi_t_max : tend;
    bd->nz = te_out_grid(cfg, NULL);
    for (i = 0; i < bd->nhz; i++) bd->kz += te_support_centers(cfg->roi_z[0], cfg->roi_z[1], bd->hz[i], 1.0, NULL);
    for (i = 0; i < bd->nht; i++) bd->kt += te_support_centers(0.0, bd->roi_t1, bd->ht[i], 1.0, NULL);
    bd->M = bd->kz * bd->kt;
    return bd->M;
}

static int cfg_check(const te_cfg_t *g, int ns, int nl)
{
    if (!g || ns < 16 || nl < 3 || ns > 65535 || nl > 65535) return TE_ERR_ARG;
    if (!(g->fs_mhz > 0) || !(g->f0_mhz > 0) || !(g->c_us > 0) || !(g->prf_khz > 0)) return TE_ERR_ARG;
    if (g->dec < 1 || g->lpf_taps < 1 || (g->lpf_taps & 1) == 0 || g->lpf_taps > 255) return TE_ERR_ARG;
    if (!(g->lpf_cut_mhz > 0) || !(g->loupas_half_mm >= 0) || !(g->strain_half_mm >= 0)) return TE_ERR_ARG;
    if (!(g->z_out[2] > 0) || !(g->roi_z[1] > g->roi_z[0]) || !(g->roi_t_max > 0)) return TE_ERR_ARG;
    if (g->bank != TE_BANK_FULL && g->bank != TE_BANK_COMPACT && g->bank != TE_BANK_MID) return TE_ERR_ARG;
    if (g->disp != TE_DISP_REF && g->disp != TE_DISP_INCREMENTAL) return TE_ERR_ARG;
    if (g->q < 3 || g->jk_groups < 2 || g->jk_groups > TE_MAX_JK || g->n_cand < 0 || g->n_fine < 0) return TE_ERR_ARG;
    if (!(g->lam >= 0 && g->lam < 1) || !(g->rho > 0) || !(g->margin_mm >= 0)) return TE_ERR_ARG;
    if (te_out_grid(g, NULL) < 2) return TE_ERR_ARG;
    return TE_OK;
}

static void layout_line(te_arena_t *a, te_ctx_t *c, int ns, int nd, int taps)
{
    c->rff = TE_TAKE(a, te_real, ns);
    c->mix = TE_TAKE(a, te_real, 2 * ns);
    c->hc = TE_TAKE(a, te_real, 2 * taps);
    c->Y = TE_TAKE(a, te_real, 2 * ns);
    c->A0 = TE_TAKE(a, te_real, 2 * nd);
    c->Aprev = TE_TAKE(a, te_real, 2 * nd);
    c->Cb = TE_TAKE(a, te_real, 2 * nd);
    c->Ct = TE_TAKE(a, te_real, 2 * nd);
}

static void layout_map(te_arena_t *a, te_ctx_t *c, int nz, int nl)
{
    c->ph = TE_TAKE(a, te_real, (size_t)nz * nl);
    c->e = TE_TAKE(a, te_real, (size_t)nz * nl);
    c->P = TE_TAKE(a, double, nl);
    c->z = TE_TAKE(a, double, nz);
    c->t = TE_TAKE(a, double, nl);
    c->fcacc = TE_TAKE(a, double, 2 * nz);
    c->unw_prev = TE_TAKE(a, double, nz);
    c->unw_cum = TE_TAKE(a, double, nz);
    c->fc = TE_TAKE(a, double, nz);
    c->scr = TE_TAKE(a, double, nl);
    c->ki = TE_TAKE(a, int, nz);
}

static int count_base(const te_cfg_t *g, int nl)
{
    int n, nb = 0;
    for (n = 0; n < nl; n++) if (((double)n - (double)g->n_pre) / g->prf_khz < 0.0) nb++;
    return nb;
}

int te_mem_required(const te_cfg_t *cfg, int ns, int nl, te_mem_req_t *rq)
{
    te_ctx_t tmp;
    te_arena_t a;
    te_bankdim_t bd;
    int err = cfg_check(cfg, ns, nl), nd, nz;
    if (err) return err;
    memset(rq, 0, sizeof(*rq));
    nd = (ns + cfg->dec - 1) / cfg->dec;
    nz = te_out_grid(cfg, NULL);
    a.base = NULL; a.cap = 0; a.off = 0; a.fail = 0;
    layout_line(&a, &tmp, ns, nd, cfg->lpf_taps);
    rq->line_bytes = a.off + TE_ALIGN;
    a.off = 0;
    layout_map(&a, &tmp, nz, nl);
    rq->map_bytes = a.off + TE_ALIGN;
    te_bank_dims(cfg, cfg->bank, nl, NULL, &bd);
    rq->est_bytes = te_est_bytes(cfg, nz, nl, count_base(cfg, nl), &bd) + TE_ALIGN;
    rq->nd = nd; rq->nz = nz; rq->kz = bd.kz; rq->kt = bd.kt; rq->M = bd.M;
    return TE_OK;
}

static unsigned char *align_region(void *p, size_t *cap)
{
    uintptr_t u = (uintptr_t)p, v = (u + (TE_ALIGN - 1u)) & ~(uintptr_t)(TE_ALIGN - 1u);
    if (!p || *cap < (size_t)(v - u)) { *cap = 0; return (unsigned char *)p; }
    *cap -= (size_t)(v - u);
    return (unsigned char *)v;
}

/* te_ref.lpf_kernel: Hann-windowed sinc, unit DC gain */
static void lpf_kernel(const te_cfg_t *g, double *h)
{
    int n = g->lpf_taps, i;
    double fc = g->lpf_cut_mhz / g->fs_mhz, sum = 0.0;
    for (i = 0; i < n; i++) {
        double k = (double)i - (double)(n - 1) / 2.0;
        double x = 2.0 * fc * k, y = TE_PI * (x == 0.0 ? 1.0e-20 : x);
        double sinc = sin(y) / y;
        double win = 0.5 - 0.5 * cos(2.0 * TE_PI * ((double)i + 0.5) / (double)n);
        h[i] = 2.0 * fc * sinc * win;
    }
    for (i = 0; i < n; i++) sum += h[i];
    for (i = 0; i < n; i++) h[i] /= sum;
}

int te_init(te_ctx_t *c, const te_cfg_t *cfg, int ns, int nl, const te_mem_t *mem)
{
    te_arena_t a;
    te_mem_req_t rq;
    double h[255], zd0, zd1, dzd, dzd_al, w;
    int err, i, k, nd, nz, half, kmin, kmax;
    unsigned char *base;
    size_t cap;

    if (!c || !mem) return TE_ERR_ARG;
    err = te_mem_required(cfg, ns, nl, &rq);
    if (err) return err;
    memset(c, 0, sizeof(*c));
    c->cfg = *cfg;
    c->ns = ns; c->nl = nl;
    c->nd = nd = rq.nd;
    c->nz = nz = rq.nz;
    c->nb = count_base(cfg, nl);

    /* regions */
    cap = mem->line_bytes; base = align_region(mem->line, &cap);
    a.base = base; a.cap = cap; a.off = 0; a.fail = 0;
    layout_line(&a, c, ns, nd, cfg->lpf_taps);
    if (!base || a.fail) return TE_ERR_MEM;
    cap = mem->map_bytes; base = align_region(mem->map, &cap);
    a.base = base; a.cap = cap; a.off = 0; a.fail = 0;
    layout_map(&a, c, nz, nl);
    if (!base || a.fail) return TE_ERR_MEM;
    cap = mem->est_bytes; base = align_region(mem->est, &cap);
    if (!base || cap + TE_ALIGN < rq.est_bytes) return TE_ERR_MEM;
    c->est = base; c->est_cap = cap;

    /* derived constants (expressions in the same order as te_ref.py) */
    c->dz_rf = cfg->c_us / (2.0 * cfg->fs_mhz);
    dzd_al = (double)cfg->dec * c->dz_rf;                                   /* align()          */
    k = (int)ceil(cfg->margin_mm / dzd_al);
    c->k_lo = k; c->k_hi = nd - k;
    if (c->k_hi <= c->k_lo) return TE_ERR_ARG;
    zd0 = cfg->z0_mm + 0.0;                                                  /* iq_demod() zd    */
    zd1 = cfg->z0_mm + (double)cfg->dec * cfg->c_us / (2.0 * cfg->fs_mhz);
    dzd = zd1 - zd0;
    c->hw_l = (int)rint(cfg->loupas_half_mm / dzd);
    c->fdec = cfg->fs_mhz / (double)cfg->dec;
    te_out_grid(cfg, c->z);
    c->hw_s = (int)rint(cfg->strain_half_mm / (c->z[1] - c->z[0]));
    if (c->hw_s < 0 || 2 * c->hw_s + 1 > 64) return TE_ERR_ARG;
    kmin = 1 << 30; kmax = -(1 << 30);
    for (i = 0; i < nz; i++) {
        c->ki[i] = (int)rint((c->z[i] - zd0) / dzd);
        if (c->ki[i] < kmin) kmin = c->ki[i];
        if (c->ki[i] > kmax) kmax = c->ki[i];
    }
    if (kmin - c->hw_l < 0 || kmax + c->hw_l + 1 >= nd) return TE_ERR_GRID;
    for (i = 0; i < nl; i++) c->t[i] = ((double)i - (double)cfg->n_pre) / cfg->prf_khz;

    /* IQ: complex filter hc[j] = 2 h[j] exp(-j w (half - j)) and mixer table exp(-j 2 pi f0 k / fs):
       Y[k] = mix[k] * sum_j hc[j] rf[k + half - j]  ==  2 * LPF{ rf * mix }[k]  (same 'same' convolution) */
    lpf_kernel(cfg, h);
    half = (cfg->lpf_taps - 1) / 2;
    for (i = 0; i < cfg->lpf_taps; i++) {
        w = -2.0 * TE_PI * cfg->f0_mhz * (double)(half - i) / cfg->fs_mhz;
        c->hc[2 * i] = (te_real)(2.0 * h[i] * cos(w));
        c->hc[2 * i + 1] = (te_real)(2.0 * h[i] * sin(w));
    }
    for (k = 0; k < ns; k++) {
        w = -2.0 * TE_PI * cfg->f0_mhz * (double)k / cfg->fs_mhz;
        c->mix[2 * k] = (te_real)cos(w);
        c->mix[2 * k + 1] = (te_real)sin(w);
    }
    for (i = 0; i < nz; i++) {
        c->fcacc[2 * i] = c->fcacc[2 * i + 1] = 0.0;
        c->unw_prev[i] = c->unw_cum[i] = 0.0;
        c->fc[i] = cfg->f0_mhz;
    }
    for (i = 0; i < nl; i++) c->P[i] = 0.0;
    c->n_in = 0;
    c->state = 1;
    return TE_OK;
}

int te_push_line(te_ctx_t *c, const int16_t *line)
{
    if (!c || !line) return TE_ERR_ARG;
    if (c->state != 1 || c->n_in >= c->nl) return TE_ERR_STATE;
    te_rf_line(c, line);
    c->n_in++;
    return TE_OK;
}

int te_finish_maps(te_ctx_t *c)
{
    if (!c) return TE_ERR_ARG;
    if (c->state == 2) return TE_OK;
    if (c->state != 1 || c->n_in != c->nl) return TE_ERR_STATE;
    te_maps(c);
    c->state = 2;
    return TE_OK;
}

int te_estimate(te_ctx_t *c, int bank, te_result_t *res)
{
    if (!c || !res) return TE_ERR_ARG;
    if (c->state != 2) return TE_ERR_STATE;
    if (bank == TE_BANK_CFG) bank = c->cfg.bank;
    if (bank != TE_BANK_FULL && bank != TE_BANK_COMPACT && bank != TE_BANK_MID) return TE_ERR_ARG;
    return te_est_run(c, bank, res);
}

int te_finish(te_ctx_t *c, te_result_t *res)
{
    int err = te_finish_maps(c);
    if (err) return err;
    return te_estimate(c, TE_BANK_CFG, res);
}

int te_load_strain(te_ctx_t *c, const double *e)
{
    size_t i, n;
    if (!c || !e) return TE_ERR_ARG;
    if (c->state != 2) return TE_ERR_STATE;
    n = (size_t)c->nz * (size_t)c->nl;
    for (i = 0; i < n; i++) c->e[i] = (te_real)e[i];
    return TE_OK;
}
