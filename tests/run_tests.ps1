# Runs every test of tigr_base64 from a clean checkout.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Daomai PATH] [-BytesUtil DIR] [-Go PATH]
# -BytesUtil is a checkout of tigr_bytesutil (hexcodec, used by the smoke test); default: ..\tigr_bytesutil.
# Go writes the reference vectors for checked_decode.tg (tests\go_reference.go).
param([string]$Daomai = 'daomai', [string]$BytesUtil = '', [string]$Go = 'go')
$root = Split-Path $PSScriptRoot -Parent
# Test-only dependencies that update.json does not list: use the sibling checkout, else fetch the released tag.
foreach ($dep in @(@{ Name = 'tigr_bytesutil'; Tag = 'v0.2.1' })) {
    $sibling = Join-Path (Split-Path -Parent $root) $dep.Name
    if (-not (Test-Path $sibling)) {
        git clone --quiet --depth 1 --branch $dep.Tag "https://github.com/conkiubebong/$($dep.Name).git" $sibling
        if ($LASTEXITCODE -ne 0) { Write-Host "cannot fetch $($dep.Name) $($dep.Tag)"; exit 1 }
    }
}
if ($BytesUtil -eq '') { $BytesUtil = Join-Path (Split-Path $root -Parent) 'tigr_bytesutil' }
$out = Join-Path ([IO.Path]::GetTempPath()) ('tigr_base64-tests-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory $out | Out-Null
$failed = 0

$vectors = Join-Path $out 'go_vectors.txt'
& $Go run (Join-Path $PSScriptRoot 'go_reference.go') $vectors
if ($LASTEXITCODE -ne 0 -or -not (Test-Path $vectors)) { Write-Host 'FAILED go_reference.go (Go is required)'; $failed++ }

foreach ($t in 'smoke_test', 'checked_decode') {
    $exe = Join-Path $out "$t.exe"
    & $Daomai build (Join-Path $PSScriptRoot "$t.tg") --path $root --path $BytesUtil -o $exe
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $t (build)"; $failed++; continue }
    if ($t -eq 'checked_decode') { & $exe $vectors } else { & $exe }
    if ($LASTEXITCODE -ne 0) { Write-Host "FAILED $t (exit $LASTEXITCODE)"; $failed++ }
}

Remove-Item -Recurse -Force $out
if ($failed -gt 0) { Write-Host "FAILED: $failed step(s)"; exit 1 }
Write-Host 'ALL TEST FILES PASSED'
exit 0
