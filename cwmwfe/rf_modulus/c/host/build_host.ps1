# build_host.ps1 - build the host harness / CLI and the firmware simulator with zig cc.
#   .\build_host.ps1            build te_host.exe (float32 maps, as on the MCU), te_host_f64.exe
#                               (float64 maps, diagnostic), fw_sim.exe (firmware app on a host HAL) and
#                               fw_sim_blocking.exe (same with blocking UART reception), te_host_cf32.exe
#                               (option TE_CHOL_F32: float32 Cov g work matrix)
#   .\build_host.ps1 -Test      ... and run the test harness on ..\..\testdata (exit code = failures)
# Requires: python -m ziglang (pip package 'ziglang') in the project venv, or set $env:ZIGCC.
param([switch]$Test, [string]$Python = "")

$ErrorActionPreference = "Stop"
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $here                       # rf_modulus\c
$out = Join-Path $root "build"
New-Item -ItemType Directory -Force $out | Out-Null
if ($Python -eq "") { $Python = Join-Path $root "..\..\.venv\Scripts\python.exe" }
if (-not (Test-Path $Python)) { $Python = "python" }

$core = @("te_util.c", "te_cfg.c", "te_rf.c", "te_map.c", "te_est.c", "te_xcorr.c") | ForEach-Object { Join-Path $root "core\$_" }
$flags = @("-std=c99", "-O2", "-Wall", "-Wextra", "-Wpedantic", "-Werror", "-DTE_PROFILE", "-I", (Join-Path $root "core"))

function Invoke-Zig([string[]]$zargs) {
    # compiler diagnostics on stderr must not abort PS 5.1. Retry only on a compiler crash: this PC (i9-13900K,
    # microcode 0x11E without the Vmin-shift fix) crashes programs at random on its P-cores (NumPy, Octave and
    # clang alike); real diagnostics fail immediately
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

Write-Host "building te_host.exe (float32 maps)"
Invoke-Zig ($flags + $core + @((Join-Path $here "te_host.c"), "-o", (Join-Path $out "te_host.exe")))
Write-Host "building te_host_f64.exe (float64 maps, diagnostic)"
Invoke-Zig ($flags + @("-DTE_MAP_DOUBLE") + $core + @((Join-Path $here "te_host.c"), "-o", (Join-Path $out "te_host_f64.exe")))
Write-Host "building te_host_cf32.exe (option TE_CHOL_F32: float32 Cov g work matrix; x86 FTZ/DAZ on)"
Invoke-Zig ($flags + @("-DTE_CHOL_F32", "-DTE_HOST_FTZ") + $core + @((Join-Path $here "te_host.c"), "-o", (Join-Path $out "te_host_cf32.exe")))
Write-Host "building fw_sim.exe (stm32/app_main.c on a stdin/stdout UART simulation)"
$simflags = @("-std=c99", "-O2", "-Wall", "-Wextra", "-Werror", "-DAPP_SIM=1", "-I", (Join-Path $root "core"),
              "-I", (Join-Path $root "stm32"), "-I", (Join-Path $root "stm32\stub"))
Invoke-Zig ($simflags + $core + @((Join-Path $root "stm32\app_main.c"), (Join-Path $root "stm32\sim\hal_sim.c"),
                                   "-o", (Join-Path $out "fw_sim.exe")))
Write-Host "building fw_sim_blocking.exe (same, APP_RX_DMA=0: blocking HAL_UART_Receive per line)"
Invoke-Zig ($simflags + @("-DAPP_RX_DMA=0") + $core + @((Join-Path $root "stm32\app_main.c"),
                                   (Join-Path $root "stm32\sim\hal_sim.c"), "-o", (Join-Path $out "fw_sim_blocking.exe")))
Write-Host "ok -> $out"

if ($Test) {
    # On this PC (i9-13900K, old microcode) programs crash at random on the P-cores; if a run fails, rerun
    # pinned to the E-cores before treating it as real:  cmd /c start /b /wait /affinity FFFF0000 "" <exe> <args>
    $td = Join-Path $root "..\testdata"
    & (Join-Path $out "te_host.exe") --test $td --table (Join-Path $out "harness_table.md")
    $rc = $LASTEXITCODE
    Write-Host "`n--- option TE_CHOL_F32 (float32 work matrix; noise-only CI not available) ---"
    & (Join-Path $out "te_host_cf32.exe") --test $td --table (Join-Path $out "harness_table_cf32.md") | Select-Object -Last 16
    exit ($rc + $LASTEXITCODE)
}
