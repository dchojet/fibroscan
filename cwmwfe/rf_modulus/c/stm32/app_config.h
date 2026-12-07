/* app_config.h - build-time configuration of the TE firmware application (STM32H743ZI, NUCLEO-H743ZI2). */
#ifndef APP_CONFIG_H
#define APP_CONFIG_H

#include "te_core.h"

/* ---- UART (ST-LINK V3E virtual COM port = USART3 on PD8 (TX) / PD9 (RX)) ---- */
#ifndef APP_UART
#define APP_UART            huart3          /* CubeMX handle name */
#endif
#define APP_BAUD_NOMINAL    2000000u        /* informative: set in CubeMX (USART3 -> Baud Rate) */
#ifndef APP_RX_DMA
#define APP_RX_DMA          1               /* 1: per-line DMA reception (double buffer), 0: blocking */
#endif
#define APP_HDR_TIMEOUT_MS  200u            /* rest of the 36-byte header after "TERF" */
#define APP_LINE_TIMEOUT_MS 3000u           /* max wait for one A-line */

/* ---- acquisition limits / estimation bank ---- */
#define APP_MAX_NS          2048            /* samples per A-line (RX buffers: 2 x APP_MAX_NS x int16) */
#ifndef APP_BANK
#define APP_BANK            TE_BANK_MID     /* recommended MCU bank; falls back to compact if it does not fit */
#endif
#define APP_NOISE_CI        0               /* noise-only CI is not in the result packet: off on the MCU */
/* Speed option: add TE_CHOL_F32 to the project's preprocessor symbols for a float32 Cov g work matrix
 * (mid estimation ~2x faster on the M7, est arena 221 220 B instead of 323 812 B for Nl = 160;
 * |dc| <= 4e-5 m/s, CI ends <= 2e-4 m/s vs the reference on testdata - see docs/STM32_design.md). */

/* ---- memory regions (sizes checked at run time with te_mem_required; header NAK if too small).
 *      Ns = 2048: line 57 632 B; map 138 516 B (Nl 160) / 105 236 B (Nl 120);
 *      est (mid) 323 812 B (160) / 184 696 B (120); est (compact) 127 368 B / 85 104 B.        ---- */
#define APP_LINE_ARENA_BYTES  (60u * 1024u)    /* DTCM   : per-line working set            */
#define APP_MAP_ARENA_BYTES   (140u * 1024u)   /* SRAM1/2: phase/u map + strain map        */
#define APP_EST_ARENA_BYTES   (330u * 1024u)   /* AXI    : estimation workspace            */

/* ---- placement (sections defined in stm32/linker_fragment.ld). DTCM = default .bss of the CubeIDE
 *      linker script (RAM = DTCMRAM); .axisram_bss -> RAM_D1 (0x24000000); .sram_d2_bss and .dma_buffer
 *      -> RAM_D2 (0x30000000; .dma_buffer first, covered by a non-cacheable MPU region). ---- */
#if defined(APP_SIM)
#define APP_SEC_DTCM
#define APP_SEC_AXI
#define APP_SEC_D2
#define APP_SEC_DMA
#else
#define APP_SEC_DTCM
#define APP_SEC_AXI   __attribute__((section(".axisram_bss")))
#define APP_SEC_D2    __attribute__((section(".sram_d2_bss")))
#define APP_SEC_DMA   __attribute__((section(".dma_buffer")))
#endif
#define APP_ALIGN32   __attribute__((aligned(32)))

/* ---- diagnostics ---- */
#ifndef APP_ITM_LOG
#define APP_ITM_LOG         1               /* printf -> ITM stimulus port 0 (SWV), see app_swo_init() */
#endif
#define APP_SWO_HZ          2000000u        /* SWO pin rate (must match the CubeIDE SWV setting) */
#define APP_DCACHE_MAINT    1               /* invalidate RX buffers after DMA (harmless if non-cacheable) */
#define APP_STATUS_EXT_BITS 0               /* 0: result status = SPEC bits 0..3 only; 1: also bits 4,5 */

#endif
