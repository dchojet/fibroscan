/*
 * stub/main.h - minimal stand-in for the CubeMX "main.h" (which includes stm32h7xx_hal.h and CMSIS).
 * NOT used in the real firmware build (CubeIDE uses its generated main.h + ST's HAL/CMSIS).
 *   - default            : declarations only, for the warning-free cortex-m7 compile check (zig cc -c)
 *   - APP_SIM defined    : host simulation (stm32/sim/hal_sim.c implements the UART on stdin/stdout)
 * Only the HAL/CMSIS subset used by app_main.c is declared, with the same names and signatures.
 */
#ifndef STUB_MAIN_H
#define STUB_MAIN_H

#include <stdint.h>
#include <stddef.h>

typedef enum { HAL_OK = 0x00U, HAL_ERROR = 0x01U, HAL_BUSY = 0x02U, HAL_TIMEOUT = 0x03U } HAL_StatusTypeDef;

typedef struct __UART_HandleTypeDef {
    void *Instance;
    uint32_t ErrorCode;
} UART_HandleTypeDef;

HAL_StatusTypeDef HAL_UART_Transmit(UART_HandleTypeDef *huart, const uint8_t *pData, uint16_t Size, uint32_t Timeout);
HAL_StatusTypeDef HAL_UART_Receive(UART_HandleTypeDef *huart, uint8_t *pData, uint16_t Size, uint32_t Timeout);
HAL_StatusTypeDef HAL_UART_Receive_DMA(UART_HandleTypeDef *huart, uint8_t *pData, uint16_t Size);
HAL_StatusTypeDef HAL_UART_AbortReceive(UART_HandleTypeDef *huart);
void HAL_UART_RxCpltCallback(UART_HandleTypeDef *huart);
void HAL_UART_ErrorCallback(UART_HandleTypeDef *huart);
uint32_t HAL_GetTick(void);
extern uint32_t SystemCoreClock;

#if defined(APP_SIM)
/* host simulation hooks (sim/hal_sim.c) */
uint32_t sim_cycles(void);      /* free-running "cycle" counter at SystemCoreClock */
void sim_idle(void);            /* completes a pending DMA reception (blocking read of stdin) */
#else
/* ---- CMSIS core_cm7.h subset (register layouts as in CMSIS 5) ---- */
#define __IOM volatile
typedef struct {
    __IOM uint32_t CTRL, CYCCNT, CPICNT, EXCCNT, SLEEPCNT, LSUCNT, FOLDCNT;
    const volatile uint32_t PCSR;
    __IOM uint32_t COMP0, MASK0, FUNCTION0;
    uint32_t RESERVED0[1];
    __IOM uint32_t COMP1, MASK1, FUNCTION1;
    uint32_t RESERVED1[1];
    __IOM uint32_t COMP2, MASK2, FUNCTION2;
    uint32_t RESERVED2[1];
    __IOM uint32_t COMP3, MASK3, FUNCTION3;
    uint32_t RESERVED3[981];
    volatile uint32_t LAR;
    const volatile uint32_t LSR;
} DWT_Type;
typedef struct { __IOM uint32_t DHCSR, DCRSR, DCRDR, DEMCR; } CoreDebug_Type;
#define DWT ((DWT_Type *)0xE0001000UL)
#define CoreDebug ((CoreDebug_Type *)0xE000EDF0UL)
#define CoreDebug_DEMCR_TRCENA_Msk (1UL << 24)
#define DWT_CTRL_CYCCNTENA_Msk (1UL)
uint32_t ITM_SendChar(uint32_t ch);
void SCB_InvalidateDCache_by_Addr(volatile void *addr, int32_t dsize);
static inline void __disable_irq(void) { __asm volatile("cpsid i" ::: "memory"); }
static inline void __enable_irq(void) { __asm volatile("cpsie i" ::: "memory"); }
#endif

#endif
