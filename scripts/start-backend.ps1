$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Backend = Join-Path $Root "backend"

if (-not (Test-Path (Join-Path $Root "data\snapdeal_marketplace.db"))) {
    Write-Host "Database missing. Running setup..." -ForegroundColor Yellow
    & (Join-Path $Root "scripts\setup.ps1")
}

Set-Location $Backend
if (-not (Test-Path ".venv")) {
    Write-Host "Creating Python venv..."
    py -m venv .venv
}
& .\.venv\Scripts\pip.exe install -q -r requirements.txt
Write-Host "API: http://127.0.0.1:8000  (docs: /docs)" -ForegroundColor Green
& .\.venv\Scripts\python.exe -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
