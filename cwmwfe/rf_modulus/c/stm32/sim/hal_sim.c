/*
 * hal_sim.c - host simulation of the HAL subset used by app_main.c: USART3 <-> stdin/stdout (binary),
 * DMA reception completed lazily from the application's wait loop (sim_idle), SysTick from the host
 * clock, "cycle" counter = host time x SystemCoreClock. Lets tools/te_send.py --emulate exercise the
 * exact firmware protocol code (framing, ACK/NAK, CRC, 'D' dump, DMA double buffering) without a board.
 * Diagnostics go to stderr. Exit when stdin reaches EOF.
 */
#include "main.h"
#include "app_main.h"

#include <stdio.h>
#include <stdlib.h>

#ifdef _WIN32
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <fcntl.h>
#include <io.h>
static double host_s(void)
{
    LARGE_INTEGER f, c;
    QueryPerformanceFrequency(&f);
    QueryPerformanceCounter(&c);
    return (double)c.QuadPart / (double)f.QuadPart;
}
#else
#include <time.h>
static double host_s(void) { struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts); return ts.tv_sec + 1e-9 * ts.tv_nsec; }
#endif

UART_HandleTypeDef huart3;
uint32_t SystemCoreClock = 480000000u;

static uint8_t *dma_buf;
static uint16_t dma_len;
static int dma_pending;

static void read_exact(uint8_t *p, size_t n)
{
    size_t got = 0;
    while (got < n) {
        size_t k = fread(p + got, 1, n - got, stdin);
        if (k == 0) { fprintf(stderr, "fw_sim: stdin closed\n"); exit(0); }
        got += k;
    }
}

HAL_StatusTypeDef HAL_UART_Transmit(UART_HandleTypeDef *huart, const uint8_t *pData, uint16_t Size, uint32_t Timeout)
{
    (void)huart; (void)Timeout;
    fwrite(pData, 1, Size, stdout);
    fflush(stdout);
    return HAL_OK;
}

HAL_StatusTypeDef HAL_UART_Receive(UART_HandleTypeDef *huart, uint8_t *pData, uint16_t Size, uint32_t Timeout)
{
    (void)huart; (void)Timeout;          /* blocking: a pipe has no timeout semantics */
    read_exact(pData, Size);
    return HAL_OK;
}

HAL_StatusTypeDef HAL_UART_Receive_DMA(UART_HandleTypeDef *huart, uint8_t *pData, uint16_t Size)
{
    (void)huart;
    if (dma_pending) return HAL_BUSY;
    dma_buf = pData;
    dma_len = Size;
    dma_pending = 1;
    return HAL_OK;
}

HAL_StatusTypeDef HAL_UART_AbortReceive(UART_HandleTypeDef *huart)
{
    (void)huart;
    dma_pending = 0;
    return HAL_OK;
}

uint32_t HAL_GetTick(void) { return (uint32_t)(host_s() * 1000.0); }

uint32_t sim_cycles(void) { return (uint32_t)(uint64_t)(host_s() * (double)SystemCoreClock); }

void sim_idle(void)
{
    if (!dma_pending) return;
    read_exact(dma_buf, dma_len);       /* "DMA transfer" */
    dma_pending = 0;
    HAL_UART_RxCpltCallback(&huart3);   /* "transfer-complete interrupt" */
}

int main(void)
{
#ifdef _WIN32
    _setmode(_fileno(stdin), _O_BINARY);
    _setmode(_fileno(stdout), _O_BINARY);
#endif
    app_init();
    app_run();
    return 0;
}
