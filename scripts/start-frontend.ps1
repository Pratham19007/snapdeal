$ErrorActionPreference = "Stop"
$Frontend = Join-Path (Split-Path -Parent $PSScriptRoot) "frontend"
Set-Location $Frontend
if (-not (Test-Path "node_modules")) {
    Write-Host "Installing npm packages..."
    npm install
}
Write-Host "Dashboard: http://localhost:5173" -ForegroundColor Green
npm run dev
