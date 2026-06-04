# Runs all analytics/*.sql and saves results to output/
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$DbPath = Join-Path $Root "data\snapdeal_marketplace.db"

if (-not (Test-Path $DbPath)) {
    Write-Host "Database not found. Run .\scripts\setup.ps1 first." -ForegroundColor Red
    exit 1
}

py (Join-Path $PSScriptRoot "run_queries.py") $Root
