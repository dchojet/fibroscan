# build_stm32_check.ps1 - cross-compile te_core and the firmware app for Cortex-M7 (STM32H743) with zig cc,
# warning-free (-Wall -Wextra -Werror -O2), and report code size / static RAM per object and buffer.
#
# This is a COMPILE check, not the firmware build (that is done in STM32CubeIDE with arm-none-eabi-gcc,
# ST's HAL/CMSIS and newlib). zig has no bare-metal libc headers, so the objects are compiled for the
# thumb-linux-musleabihf triple (musl headers only) with -mcpu=cortex_m7 -mfpu=fpv5-d16 -mfloat-abi=hard
# -fno-pic: the generated Thumb-2 / FPv5 code is the same as for the bare-metal eabihf target.
# app_main.c is compiled against stm32/stub/main.h (HAL/CMSIS declarations only).
param([string]$Python = "")

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $here
$out = Join-Path $root "build\m7"
New-Item -ItemType Directory -Force $out | Out-Null
if ($Python -eq "") { $Python = Join-Path $root "..\..\.venv\Scripts\python.exe" }
if (-not (Test-Path $Python)) { $Python = "python" }

# NOTE: zig ignores -mfpu and its cortex_m7 CPU model has no FPU feature; without "+fp_armv8d16" the objects
# carry the hard-float ABI flag but call soft-float helpers (__aeabi_dmul ...). The feature below is FPv5-D16
# (single + double precision), i.e. what arm-none-eabi-gcc -mcpu=cortex-m7 -mfpu=fpv5-d16 generates.
$target = @("-target", "thumb-linux-musleabihf", "-mcpu=cortex_m7+fp_armv8d16", "-mthumb", "-mfloat-abi=hard",
            "-fno-pic", "-fno-pie", "-ffunction-sections", "-fdata-sections", "-fno-common")
$warn = @("-std=c99", "-O2", "-Wall", "-Wextra", "-Werror", "-Wdouble-promotion", "-Wshadow")
$inc = @("-I", (Join-Path $root "core"), "-I", (Join-Path $root "stm32"), "-I", (Join-Path $root "stm32\stub"))

function Invoke-Zig([string[]]$zargs) {
    # retried only on a compiler crash: this PC (i9-13900K, microcode 0x11E without the Vmin-shift fix)
    # crashes programs at random on its P-cores (NumPy, Octave, clang alike); real diagnostics fail immediately
    $ErrorActionPreference = "Continue"
    for ($try = 1; $try -le 4; $try++) {
        $me = Get-Process -Id $PID
        $aff = $me.ProcessorAffinity
        if ($try -gt 1 -and [Environment]::ProcessorCount -eq 32) {
            # i9-13900K: logical CPUs 16..31 are the E-cores; the compiler processes inherit this mask
            $me.ProcessorAffinity = [IntPtr]([long]4294901760)
        }
        try { $msg = & $Python -m ziglang cc @zargs 2>&1; $code = $LASTEXITCODE }
        finally { $me.ProcessorAffinity = $aff }
        $text = ($msg | Out-String)
        if ($code -ne 0 -and $text -match "due to signal|Exception Code: 0xC0000005") {
            Write-Host "  (compiler crashed - retry $try on the E-cores)"
            continue
        }
        $msg | ForEach-Object { Write-Host "$_" }
        if ($code -ne 0) { throw "zig cc failed (exit $code)" }
        return
    }
    throw "zig cc crashed repeatedly"
}

$objs = @()
$srcs = @("core\te_util.c", "core\te_cfg.c", "core\te_rf.c", "core\te_map.c", "core\te_est.c", "core\te_xcorr.c", "stm32\app_main.c")
foreach ($s in $srcs) {
    $src = Join-Path $root $s
    $obj = Join-Path $out (([IO.Path]::GetFileNameWithoutExtension($s)) + ".o")
    Write-Host "cc [cortex-m7] $s"
    Invoke-Zig ($target + $warn + $inc + @("-DTE_PROFILE", "-c", $src, "-o", $obj))
    $asm = $obj -replace '\.o$', '.s'
    Invoke-Zig ($target + $warn + $inc + @("-Wno-unused-command-line-argument", "-DTE_PROFILE", "-S", $src, "-o", $asm))
    $soft = Select-String -Path $asm -Pattern "__aeabi_(d|f)(add|sub|mul|div|cmp)" | Measure-Object
    if ($soft.Count -gt 0) { throw "$s uses soft-float helpers ($($soft.Count) calls): FPU not enabled" }
    $objs += $obj
}
Write-Host "cc [cortex-m7] core\te_est.c -DTE_CHOL_F32 (option: float32 work matrix; warning check only)"
Invoke-Zig ($target + $warn + $inc + @("-DTE_PROFILE", "-DTE_CHOL_F32", "-c", (Join-Path $root "core\te_est.c"),
                                       "-o", (Join-Path $out "te_est_cf32.obj")))
Write-Host "`nall objects compiled warning-free for cortex-m7 (FPv5-D16 hardware single+double precision, hard-float ABI)"
$all = Get-Content (Join-Path $out "*.s")
foreach ($ins in "vfma.f64", "vmul.f64", "vdiv.f64", "vsqrt.f64", "vfma.f32", "vmul.f32") {
    Write-Host ("  {0,-10} {1,5} instructions" -f $ins, ($all | Select-String -SimpleMatch "`t$ins" | Measure-Object).Count)
}
Write-Host ""
& $Python (Join-Path $root "tools\elf_size.py") @objs --symbols 1024

# Link test of stm32/linker_fragment.ld with ld.lld: CubeIDE-like MEMORY, .data/.bss/heap/stack in DTCM.
# HAL, libm and newlib are not linked (unresolved symbols ignored): this checks the section placement only.
$ld = Join-Path $out "link_test.ld"
@"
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
"@ | Set-Content -Encoding ascii $ld
$elf = Join-Path $out "link_test.elf"
Write-Host "`nlink test (ld.lld, stm32/linker_fragment.ld, heap 8 KB + stack 16 KB in DTCM):"
$ErrorActionPreference = "Continue"
$msg = & $Python -m ziglang ld.lld -T $ld -L $here --unresolved-symbols=ignore-all --gc-sections -o $elf @objs 2>&1
if ($LASTEXITCODE -ne 0) { $msg | ForEach-Object { Write-Host "$_" }; throw "link test failed" }
& $Python (Join-Path $root "tools\elf_size.py") --map $elf
