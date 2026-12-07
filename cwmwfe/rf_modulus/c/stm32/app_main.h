/*
 * app_main.h - TE firmware application (RF -> shear-wave speed -> E) for STM32H743ZI / NUCLEO-H743ZI2.
 *
 * Drop-in for a CubeMX/CubeIDE project (HAL). Integration (see docs/STM32_design.md for every setting):
 *   1. Add the rf_modulus/c/core sources (te_*.c) and stm32/app_main.c to the build, include paths
 *      core/ and stm32/,
 *      preprocessor symbol TE_PROFILE (stage timing with DWT), optimisation -O2 (or -Ofast w/o -ffast-math).
 *   2. Merge stm32/linker_fragment.ld into STM32H743ZITX_FLASH.ld (sections .axisram_bss, .sram_d2_bss,
 *      .dma_buffer) and configure the MPU region for .dma_buffer (non-cacheable) in CubeMX.
 *   3. main.c (CubeMX user sections):
 *        USER CODE BEGIN Includes :  #include "app_main.h"
 *        USER CODE BEGIN 2        :  app_init();
 *        USER CODE BEGIN WHILE    :  app_run();          (never returns)
 *   4. USART3: 2 000 000 baud 8N1, DMA request USART3_RX (normal mode, byte), USART3 global interrupt on.
 *
 * Protocol (SPEC section 4): header "TERF" (36 B) -> ACK/NAK; Nl lines of Ns int16 -> ACK per line;
 * result "TERS" + 52-byte payload + CRC-16/CCITT-FALSE (u16 little-endian, over the payload);
 * optional 'D' -> u16 Nz, u16 Nl, Nz*Nl float32 strain map (row-major, depth-major).
 */
#ifndef APP_MAIN_H
#define APP_MAIN_H

#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

#define APP_ACK 0x06u
#define APP_NAK 0x15u
#define APP_HDR_BYTES 36u
#define APP_RES_PAYLOAD_BYTES 52u

void app_init(void);              /* DWT cycle counter, optional SWO/ITM, banner */
void app_run(void);               /* protocol loop, never returns */
int  app_poll(void);              /* one protocol step (header / 'D' / idle); returns 1 if work done */

/* building blocks (also used by the host simulation / tests) */
uint16_t app_crc16_ccitt_false(const uint8_t *p, uint32_t n);
void     app_swo_init(uint32_t cpu_hz, uint32_t swo_hz);

#ifdef __cplusplus
}
#endif
#endif
