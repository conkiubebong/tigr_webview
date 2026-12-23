# Build and run the tigr_webview tests (Windows x64).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Compiler daomai.exe] [-Out out] [-NoLaunch]
param(
    [string]$Compiler = $(if ($env:DAOMAI) { $env:DAOMAI } else { 'daomai' }),
    [string]$Out = '',
    [switch]$NoLaunch
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if ($Out -eq '') { $Out = Join-Path $root 'out' }
New-Item -ItemType Directory -Force $Out | Out-Null
Set-Location $root

& $Compiler build tests/test_webview.tg --release --path $root --path (Join-Path (Split-Path -Parent $root) 'tigr_win32') -o (Join-Path $Out 'test_webview.exe')
if ($LASTEXITCODE -ne 0) { Write-Host "build failed: tests/test_webview.tg"; exit 1 }

$scratch = Join-Path $Out 'test_work'
$args_list = @($scratch)
if ($NoLaunch) { $args_list += '--no-launch' }

& (Join-Path $Out 'test_webview.exe') @args_list
exit $LASTEXITCODE
