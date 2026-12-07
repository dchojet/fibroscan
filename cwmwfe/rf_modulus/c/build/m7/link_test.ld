MEMORY
{
  FLASH   (rx)  : ORIGIN = 0x08000000, LENGTH = 2048K
  DTCMRAM (xrw) : ORIGIN = 0x20000000, LENGTH = 128K
  RAM_D1  (xrw) : ORIGIN = 0x24000000, LENGTH = 512K
  RAM_D2  (xrw) : ORIGIN = 0x30000000, LENGTH = 288K
  RAM_D3  (xrw) : ORIGIN = 0x38000000, LENGTH = 64K
  ITCMRAM (xrw) : ORIGIN = 0x00000000, LENGTH = 64K
}
ENTRY(app_run)
SECTIONS
{
  .text : { *(.text*) *(.rodata*) } >FLASH
  .data : { *(.data*) } >DTCMRAM AT> FLASH
  .bss : { *(.bss) *(.bss*) *(COMMON) } >DTCMRAM
  INCLUDE linker_fragment.ld
  ._user_heap_stack (NOLOAD) : { . = ALIGN(8); . = . + 0x2000; . = . + 0x4000; . = ALIGN(8); } >DTCMRAM
}
