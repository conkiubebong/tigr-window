# tests/run_tests.ps1  — Build and run the tigr_window test suite.
#
# Usage (from the tigr_window repository root):
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1
#
# Optional environment variables:
#   DAOMAI   path to the daomai.exe binary (default: auto-detected)

$ErrorActionPreference = 'Stop'

$Daomai = if ($env:DAOMAI) {
    $env:DAOMAI
} elseif (Test-Path 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe') {
    'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe'
} else {
    'daomai'
}

$Root = Split-Path -Parent $PSScriptRoot
$Tmp = [System.IO.Path]::GetTempPath()
$Exe = Join-Path $Tmp 'tigr_window_tests.exe'

Write-Host "daomai: $Daomai"
Write-Host "root:   $Root"
Write-Host ""

# Build
& $Daomai build "$Root\tests\test_window.tg" --path $Root --release -o $Exe
if ($LASTEXITCODE -ne 0) { Write-Host "Build failed."; exit 1 }

# Run
$output = & $Exe 2>&1
$text = $output -join "`n"
Write-Host $text

$failures = ($text -split "`n") | Where-Object { $_ -match '^FAIL ' }
if ($failures.Count -gt 0) {
    Write-Host ""
    Write-Host "FAILED: $($failures.Count) test(s)" -ForegroundColor Red
    exit 1
} else {
    Write-Host ""
    Write-Host "All tests passed." -ForegroundColor Green
    exit 0
}
