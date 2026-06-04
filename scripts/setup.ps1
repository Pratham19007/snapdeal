# Creates SQLite DB, loads schema + seed, runs smoke test
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$DbPath = Join-Path $Root "data\snapdeal_marketplace.db"

Write-Host "Snapdeal Marketplace SQL - Setup" -ForegroundColor Cyan
Write-Host "Project root: $Root"

if (Test-Path $DbPath) {
    Remove-Item $DbPath -Force
    Write-Host "Removed existing database."
}

py (Join-Path $PSScriptRoot "setup_db.py") $Root
if ($LASTEXITCODE -ne 0) { exit 1 }

Write-Host ""
Write-Host "Database ready: $DbPath" -ForegroundColor Green
Write-Host "Next: .\scripts\run_analytics.ps1"
