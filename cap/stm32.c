#include "cap.h"
/* STM32H743, after power-on/system reset, HSI64, APB1 prescaler /1.
   Polling USART3 PD8 TX / PD9 RX AF7. No DMA/cache/PLL or HAL dependency.
   Do not launch after a bootloader that leaves clocks changed. */
#define REG(a) (*(volatile uint32_t *)(uintptr_t)(a))
#define RCC 0x58024400u
#define GPIOD 0x58020c00u
#define USART3 0x40004800u
static void uart_init(void){
 REG(RCC+0xe0)|=1u<<3; (void)REG(RCC+0xe0); /* GPIOD AHB4 */
 REG(RCC+0xe8)|=1u<<18;(void)REG(RCC+0xe8); /* USART3 APB1L */
 REG(GPIOD+0x00)=(REG(GPIOD+0x00)&~(15u<<16))|(10u<<16);
 REG(GPIOD+0x04)&=~(3u<<8);REG(GPIOD+0x08)=(REG(GPIOD+0x08)&~(15u<<16))|(5u<<16);
 REG(GPIOD+0x0c)=(REG(GPIOD+0x0c)&~(15u<<16))|(4u<<16); /* RX pull-up */
 REG(GPIOD+0x24)=(REG(GPIOD+0x24)&~255u)|0x77u;
 REG(USART3+0x00)=0;REG(USART3+0x04)=0;REG(USART3+0x08)=0;
 REG(USART3+0x2c)=0; /* prescaler /1 */
 REG(USART3+0x0c)=556; /* 64 MHz / 115200, rounded */
 REG(USART3+0x00)=(1u<<3)|(1u<<2)|1u;
 while((REG(USART3+0x1c)&((1u<<21)|(1u<<22)))!=((1u<<21)|(1u<<22))){}
}
int cap_get_byte(void){for(;;){uint32_t s=REG(USART3+0x1c);if(s&0xfu){REG(USART3+0x20)=s&0xfu;if(s&(1u<<5))(void)REG(USART3+0x24);continue;}if(s&(1u<<5))return (int)(REG(USART3+0x24)&255u);}}
void cap_put_byte(uint8_t b){while(!(REG(USART3+0x1c)&(1u<<7))){}REG(USART3+0x28)=b;}
extern uint32_t _sidata,_sdata,_edata,_sbss,_ebss;
void reset_c(void){REG(0xe000ed88u)|=0xfu<<20;__asm volatile("dsb\n isb":::"memory");
 REG(0xe000ed08u)=0x08000000u;
 uint32_t*s=&_sidata;for(volatile uint32_t*d=&_sdata;d<&_edata;)*d++=*s++;
 for(volatile uint32_t*d=&_sbss;d<&_ebss;)*d++=0;
 uart_init();cap_serve();for(;;){}
}
/* Compiler runtime substitutes for freestanding target. */
void *memcpy(void*d,const void*s,size_t n){uint8_t*a=d;const uint8_t*b=s;while(n--)*a++=*b++;return d;}
void *memset(void*d,int v,size_t n){uint8_t*a=d;while(n--)*a++=(uint8_t)v;return d;}
void __aeabi_memcpy(void*d,const void*s,size_t n){memcpy(d,s,n);}
void __aeabi_memcpy4(void*d,const void*s,size_t n){memcpy(d,s,n);}
void __aeabi_memclr(void*d,size_t n){memset(d,0,n);}
void __aeabi_memclr4(void*d,size_t n){memset(d,0,n);}
