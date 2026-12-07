/*
 * app_main.c - TE firmware application: PC <-> board protocol (SPEC section 4), streaming te_core
 * processing of each A-line on arrival, DWT cycle timing, buffer placement. HAL-based (CubeMX project).
 */
#include "main.h"            /* CubeMX: HAL + CMSIS (stub/main.h for the compile check / host simulation) */
#include "app_main.h"
#include "app_config.h"
#include "te_core.h"

#include <math.h>
#include <stdio.h>
#include <string.h>

extern UART_HandleTypeDef APP_UART;

/* ------------------------------------------------------------------ static buffers (no heap) */
static uint8_t g_line_arena[APP_LINE_ARENA_BYTES] APP_SEC_DTCM APP_ALIGN32;   /* per-line set  */
static uint8_t g_map_arena[APP_MAP_ARENA_BYTES]   APP_SEC_D2   APP_ALIGN32;   /* maps          */
static uint8_t g_est_arena[APP_EST_ARENA_BYTES]   APP_SEC_AXI  APP_ALIGN32;   /* estimation    */
static int16_t g_rx[2][APP_MAX_NS]                APP_SEC_DMA  APP_ALIGN32;   /* UART RX (DMA) */
static te_ctx_t g_ctx;
static te_result_t g_res;
static int g_have_map;

/* ------------------------------------------------------------------ port layer */
#if defined(APP_SIM)
#define LOG(...) fprintf(stderr, __VA_ARGS__)
static inline uint32_t cycles_now(void) { return sim_cycles(); }
#if APP_RX_DMA
static inline void irq_off(void) {}
static inline void irq_on(void) {}
static inline void idle_hook(void) { sim_idle(); }
static inline void dcache_invalidate(void *p, int32_t n) { (void)p; (void)n; }
#endif
#else
#if APP_ITM_LOG
#define LOG(...) printf(__VA_ARGS__)
/* newlib/CubeIDE syscalls.c: _write() -> __io_putchar() -> ITM stimulus port 0 (SWV ITM Data Console) */
int __io_putchar(int ch)
{
    ITM_SendChar((uint32_t)ch);
    return ch;
}
#else
#define LOG(...) ((void)0)
#endif
static inline uint32_t cycles_now(void) { return DWT->CYCCNT; }
#if APP_RX_DMA
static inline void irq_off(void) { __disable_irq(); }
static inline void irq_on(void) { __enable_irq(); }
static inline void idle_hook(void) {}
static inline void dcache_invalidate(void *p, int32_t n)
{
#if APP_DCACHE_MAINT
    SCB_InvalidateDCache_by_Addr(p, n);           /* buffers are 32-byte aligned, n multiple of 32 */
#else
    (void)p; (void)n;
#endif
}
#endif
#endif

#ifdef TE_PROFILE
uint32_t te_prof_now(void) { return cycles_now(); }   /* te_core stage timing (DWT cycles) */
#endif

static uint32_t cpu_hz(void) { return SystemCoreClock; }

/* ------------------------------------------------------------------ little-endian helpers, CRC */
static uint16_t rd16(const uint8_t *p) { return (uint16_t)(p[0] | (p[1] << 8)); }
static float rdf32(const uint8_t *p)
{
    uint32_t u = (uint32_t)p[0] | ((uint32_t)p[1] << 8) | ((uint32_t)p[2] << 16) | ((uint32_t)p[3] << 24);
    float f;
    memcpy(&f, &u, 4);
    return f;
}
static void wr16(uint8_t *p, uint16_t v) { p[0] = (uint8_t)v; p[1] = (uint8_t)(v >> 8); }
static void wrf32(uint8_t *p, double d)
{
    float f = (float)d;
    uint32_t u;
    memcpy(&u, &f, 4);
    p[0] = (uint8_t)u; p[1] = (uint8_t)(u >> 8); p[2] = (uint8_t)(u >> 16); p[3] = (uint8_t)(u >> 24);
}

/* CRC-16/CCITT-FALSE: poly 0x1021, init 0xFFFF, no reflection, xorout 0 (check "123456789" = 0x29B1) */
uint16_t app_crc16_ccitt_false(const uint8_t *p, uint32_t n)
{
    uint16_t crc = 0xFFFFu;
    uint32_t i;
    int b;
    for (i = 0; i < n; i++) {
        crc ^= (uint16_t)((uint16_t)p[i] << 8);
        for (b = 0; b < 8; b++) crc = (crc & 0x8000u) ? (uint16_t)((crc << 1) ^ 0x1021u) : (uint16_t)(crc << 1);
    }
    return crc;
}

/* ------------------------------------------------------------------ UART */
static void tx(const void *buf, uint32_t n)
{
    const uint8_t *b = (const uint8_t *)buf;
    while (n) {
        uint16_t k = n > 32768u ? 32768u : (uint16_t)n;
        (void)HAL_UART_Transmit(&APP_UART, (uint8_t *)b, k, 10000u);
        b += k;
        n -= k;
    }
}
static void tx_byte(uint8_t v) { tx(&v, 1); }
static int rx(uint8_t *p, uint16_t n, uint32_t timeout_ms) { return HAL_UART_Receive(&APP_UART, p, n, timeout_ms) == HAL_OK; }

/* per-line DMA reception, double buffered: line L goes to g_rx[L & 1]; it is armed when the previous
   reception has completed and the buffer's previous line (L - 2) has been processed. */
static volatile uint32_t g_rx_done, g_rx_armed, g_proc;
static volatile uint8_t g_rx_err, g_rx_active;
static uint32_t g_nl, g_line_bytes;

static void rx_arm_next(void)            /* call with interrupts disabled or from the UART ISR */
{
    uint32_t L = g_rx_armed;
    if (L < g_nl && L == g_rx_done && L <= g_proc + 1u) {
        if (HAL_UART_Receive_DMA(&APP_UART, (uint8_t *)g_rx[L & 1u], (uint16_t)g_line_bytes) == HAL_OK) g_rx_armed = L + 1u;
        else g_rx_err = 1;
    }
}

void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart)
{
    if (huart != &APP_UART || !g_rx_active) return;
    g_rx_done = g_rx_done + 1u;
    rx_arm_next();
}

void HAL_UART_ErrorCallback(UART_HandleTypeDef *huart)
{
    if (huart == &APP_UART && g_rx_active) g_rx_err = 1;
}

/* wait for line n; returns pointer to its samples or NULL on timeout / UART error */
static const int16_t *rx_line(uint32_t n)
{
#if APP_RX_DMA
    uint32_t t0 = HAL_GetTick();
    while (g_rx_done <= n) {
        if (g_rx_err || (HAL_GetTick() - t0) > APP_LINE_TIMEOUT_MS) return NULL;
        idle_hook();
    }
    dcache_invalidate(g_rx[n & 1u], (int32_t)g_line_bytes);
    return g_rx[n & 1u];
#else
    if (!rx((uint8_t *)g_rx[n & 1u], (uint16_t)g_line_bytes, APP_LINE_TIMEOUT_MS)) return NULL;
    return g_rx[n & 1u];
#endif
}

static void line_done(uint32_t n)
{
#if APP_RX_DMA
    irq_off();
    g_proc = n + 1u;
    rx_arm_next();                       /* arm before the ACK: the host sends the next line after it */
    irq_on();
#else
    (void)n;
#endif
}

static void rx_stop(void)
{
    g_rx_active = 0;
    (void)HAL_UART_AbortReceive(&APP_UART);
}

/* ------------------------------------------------------------------ protocol */
static void send_result(const te_result_t *r, int ok, double ms_rf, double ms_est)
{
    uint8_t f[4 + APP_RES_PAYLOAD_BYTES + 2], *p = f + 4;
    uint16_t st = 0, crc;
    const double nan = (double)NAN;
    memcpy(f, "TERS", 4);
    if (ok) {
        st = (uint16_t)r->status;
#if !APP_STATUS_EXT_BITS
        st &= 0x000Fu;
#endif
    }
    wr16(p + 0, st);
    wr16(p + 2, (uint16_t)(ok ? r->M : 0));
    wrf32(p + 4, ok ? r->c : nan);
    wrf32(p + 8, ok ? r->lo : nan);
    wrf32(p + 12, ok ? r->hi : nan);
    wrf32(p + 16, ok ? r->E : nan);
    wrf32(p + 20, ok ? r->E_lo : nan);
    wrf32(p + 24, ok ? r->E_hi : nan);
    wrf32(p + 28, ok ? r->xc_c : nan);
    wrf32(p + 32, ok ? r->se_jk : nan);
    wrf32(p + 36, g_ctx.fbar);
    wrf32(p + 40, ok ? r->probe_max_mm : nan);
    wrf32(p + 44, ms_rf);
    wrf32(p + 48, ms_est);
    crc = app_crc16_ccitt_false(p, APP_RES_PAYLOAD_BYTES);
    wr16(f + 4 + APP_RES_PAYLOAD_BYTES, crc);
    tx(f, sizeof(f));
}

/* 'D': u16 Nz, u16 Nl, Nz*Nl float32 strain map (row-major: depth i, line n at i*Nl + n) */
static void send_dump(void)
{
    uint8_t h[4];
    uint16_t nz = (uint16_t)(g_have_map ? g_ctx.nz : 0), nl = (uint16_t)(g_have_map ? g_ctx.nl : 0);
    wr16(h, nz);
    wr16(h + 2, nl);
    tx(h, 4);
    if (!g_have_map) return;
    if (sizeof(te_real) == 4) {
        tx(g_ctx.e, (uint32_t)nz * nl * 4u);    /* little-endian float32 in memory */
    } else {
        float buf[256];
        uint32_t i, n = (uint32_t)nz * nl, k;
        for (i = 0; i < n; i += k) {
            uint32_t j;
            k = n - i < 256u ? n - i : 256u;
            for (j = 0; j < k; j++) buf[j] = (float)g_ctx.e[i + j];
            tx(buf, k * 4u);
        }
    }
}

static void log_result(const te_result_t *r, int err, double ms_rf, double ms_est)
{
    (void)r; (void)err; (void)ms_rf; (void)ms_est;
    LOG("TE: err %d  M %d  c %ld mm/s [%ld, %ld]  E %ld Pa  xcorr %ld mm/s  status 0x%02x\n", err, r->M,
        (long)(1000.0 * r->c), (long)(1000.0 * r->lo), (long)(1000.0 * r->hi), (long)(1000.0 * r->E),
        (long)(1000.0 * r->xc_c), (unsigned)r->status);
    LOG("TE: RF stage %ld us (%ld us/line), estimation %ld us\n", (long)(1000.0 * ms_rf),
        (long)(1000.0 * ms_rf / (r->n_lines > 0 ? r->n_lines : 1)), (long)(1000.0 * ms_est));
#ifdef TE_PROFILE
    {
        const te_prof_t *p = &g_ctx.prof;
        const double k = 1e6 / (double)cpu_hz();   /* cycles -> us */
        LOG("TE: [us] IQ %ld align %ld disp %ld maps %ld bank %ld noise %ld gram %ld cue %ld jk %ld xcorr %ld (chol %lu)\n",
            (long)(k * (double)p->ticks[TE_P_IQ]), (long)(k * (double)p->ticks[TE_P_ALIGN]),
            (long)(k * (double)p->ticks[TE_P_DISP]), (long)(k * (double)p->ticks[TE_P_MAPS]),
            (long)(k * (double)p->ticks[TE_P_BANK]), (long)(k * (double)p->ticks[TE_P_NOISE]),
            (long)(k * (double)p->ticks[TE_P_GRAM]), (long)(k * (double)p->ticks[TE_P_CUE]),
            (long)(k * (double)p->ticks[TE_P_JK]), (long)(k * (double)p->ticks[TE_P_XCORR]),
            (unsigned long)p->q_evals);
    }
#endif
}

static int setup(const uint8_t *h, te_cfg_t *cfg, int *ns, int *nl)
{
    te_mem_req_t rq;
    int b;
    if (memcmp(h, "TERF", 4) != 0 || rd16(h + 4) != 1u) return -1;
    *ns = rd16(h + 6);
    *nl = rd16(h + 8);
    if (*ns < 16 || *ns > APP_MAX_NS || *nl < 3) return -1;
    te_cfg_default(cfg);
    cfg->n_pre = rd16(h + 10);
    cfg->fs_mhz = te_f32_decimal(rdf32(h + 12));     /* f32 -> shortest decimal (1.54f -> 1.54) */
    cfg->f0_mhz = te_f32_decimal(rdf32(h + 16));
    cfg->prf_khz = te_f32_decimal(rdf32(h + 20));
    cfg->z0_mm = te_f32_decimal(rdf32(h + 24));
    cfg->c_us = te_f32_decimal(rdf32(h + 28));
    cfg->rho = te_f32_decimal(rdf32(h + 32));
    cfg->want_noise_ci = APP_NOISE_CI;
    for (b = 0; b < 2; b++) {                         /* APP_BANK, then the compact fallback */
        cfg->bank = b == 0 ? APP_BANK : TE_BANK_COMPACT;
        if (te_mem_required(cfg, *ns, *nl, &rq) != TE_OK) return -1;
        if (rq.line_bytes <= sizeof(g_line_arena) && rq.map_bytes <= sizeof(g_map_arena) &&
            rq.est_bytes <= sizeof(g_est_arena))
            return 0;
        if (cfg->bank == TE_BANK_COMPACT) break;
    }
    return -1;
}

static void acquisition(const uint8_t *hdr)
{
    te_cfg_t cfg;
    te_mem_t mem;
    int ns, nl, err;
    uint32_t n, c0;
    uint64_t cyc_rf = 0, cyc_est;
    double ms_rf, ms_est;

    g_have_map = 0;
    if (setup(hdr, &cfg, &ns, &nl) != 0) { tx_byte(APP_NAK); LOG("TE: header rejected\n"); return; }
    mem.line = g_line_arena; mem.line_bytes = sizeof(g_line_arena);
    mem.map = g_map_arena;   mem.map_bytes = sizeof(g_map_arena);
    mem.est = g_est_arena;   mem.est_bytes = sizeof(g_est_arena);
    if ((err = te_init(&g_ctx, &cfg, ns, nl, &mem)) != TE_OK) {
        tx_byte(APP_NAK);
        LOG("TE: te_init: %s\n", te_strerror(err));
        return;
    }
    g_nl = (uint32_t)nl;
    g_line_bytes = (uint32_t)ns * 2u;
    g_rx_done = g_rx_armed = g_proc = 0;
    g_rx_err = 0;
#if APP_RX_DMA
    g_rx_active = 1;
    irq_off();
    rx_arm_next();                                   /* line 0 armed before the header ACK */
    irq_on();
#endif
    tx_byte(APP_ACK);
    for (n = 0; n < (uint32_t)nl; n++) {
        const int16_t *line = rx_line(n);
        if (!line) {
            rx_stop();
            tx_byte(APP_NAK);
            LOG("TE: timeout / UART error at line %lu\n", (unsigned long)n);
            return;
        }
        c0 = cycles_now();
        (void)te_push_line(&g_ctx, line);
        cyc_rf += (uint32_t)(cycles_now() - c0);
        line_done(n);
        tx_byte(APP_ACK);
    }
    g_rx_active = 0;
    c0 = cycles_now();
    err = te_finish(&g_ctx, &g_res);
    cyc_est = (uint32_t)(cycles_now() - c0);
    ms_rf = 1e3 * (double)cyc_rf / (double)cpu_hz();
    ms_est = 1e3 * (double)cyc_est / (double)cpu_hz();
    send_result(&g_res, err == TE_OK, ms_rf, ms_est);
    g_have_map = (g_ctx.state == 2);
    log_result(&g_res, err, ms_rf, ms_est);
}

int app_poll(void)
{
    static uint8_t win[4];
    uint8_t b, hdr[APP_HDR_BYTES];
    if (!rx(&b, 1, 20u)) return 0;
    if (b == 'D') { send_dump(); return 1; }
    win[0] = win[1]; win[1] = win[2]; win[2] = win[3]; win[3] = b;
    if (memcmp(win, "TERF", 4) != 0) return 0;
    memset(win, 0, sizeof(win));
    memcpy(hdr, "TERF", 4);
    if (!rx(hdr + 4, APP_HDR_BYTES - 4u, APP_HDR_TIMEOUT_MS)) { tx_byte(APP_NAK); return 1; }
    acquisition(hdr);
    return 1;
}

void app_swo_init(uint32_t cpu, uint32_t swo_hz)
{
#if defined(APP_SIM)
    (void)cpu; (void)swo_hz;
#else
    /* STM32H7: SWO goes through the trace funnel (SWTF) and the SWO unit of the D3 debug domain, which the
       debugger does not always configure. ITM itself (TCR/TER) is set up by the debugger when SWV is on;
       ITM_SendChar() returns immediately when ITM is disabled (no debugger). */
    volatile uint32_t *gpiob = (volatile uint32_t *)0x58020400u;
    *(volatile uint32_t *)0x5C001004u |= 0x00700000u;          /* DBGMCU_CR: D3DBGCKEN|D1DBGCKEN|TRACECLKEN */
    *(volatile uint32_t *)0x5C004FB0u = 0xC5ACCE55u;           /* SWTF lock access                         */
    *(volatile uint32_t *)0x5C003FB0u = 0xC5ACCE55u;           /* SWO lock access                          */
    *(volatile uint32_t *)0x5C003010u = cpu / swo_hz - 1u;     /* SWO_CODR: prescaler                      */
    *(volatile uint32_t *)0x5C0030F0u = 0x00000002u;           /* SWO_SPPR: NRZ (UART) protocol            */
    *(volatile uint32_t *)0x5C004000u |= 0x00000001u;          /* SWTF_CTRL: enable funnel port 0 (ITM)    */
    *(volatile uint32_t *)0x580244E0u |= 0x00000002u;          /* RCC_AHB4ENR: GPIOB clock                 */
    gpiob[0] = (gpiob[0] & ~0x000000C0u) | 0x00000080u;        /* PB3 MODER = alternate function           */
    gpiob[2] |= 0x00000080u;                                   /* PB3 OSPEEDR = high                       */
    gpiob[8] &= ~0x0000F000u;                                  /* PB3 AFRL = AF0 (TRACESWO)                */
#endif
}

void app_init(void)
{
#if !defined(APP_SIM)
    /* D2 SRAM1/2/3 (g_map_arena, g_rx): allocate them to the CPU domain before first use, as the CMSIS
       SystemInit does for DATA_IN_D2_SRAM (= __HAL_RCC_D2SRAM1/2/3_CLK_ENABLE()); read back to sync */
    *(volatile uint32_t *)0x580244DCu |= 0xE0000000u;          /* RCC_AHB2ENR: SRAM3EN|SRAM2EN|SRAM1EN     */
    (void)*(volatile uint32_t *)0x580244DCu;
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;            /* enable DWT/ITM */
    DWT->LAR = 0xC5ACCE55u;                                    /* Cortex-M7: unlock DWT */
    DWT->CYCCNT = 0;
    DWT->CTRL |= DWT_CTRL_CYCCNTENA_Msk;                       /* cycle counter at SystemCoreClock */
#if APP_ITM_LOG
    app_swo_init(SystemCoreClock, APP_SWO_HZ);
#endif
#endif
    LOG("TE firmware (te_core %s): %lu MHz, bank %d, arenas line %u / map %u / est %u bytes\n", TE_CORE_VERSION,
        (unsigned long)(cpu_hz() / 1000000u), APP_BANK, (unsigned)sizeof(g_line_arena), (unsigned)sizeof(g_map_arena),
        (unsigned)sizeof(g_est_arena));
}

void app_run(void)
{
    for (;;) (void)app_poll();
}
