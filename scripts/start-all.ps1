# Starts backend and frontend in separate windows
$Root = Split-Path -Parent $PSScriptRoot
Start-Process powershell -ArgumentList "-NoExit", "-File", (Join-Path $Root "scripts\start-backend.ps1")
Start-Sleep -Seconds 3
Start-Process powershell -ArgumentList "-NoExit", "-File", (Join-Path $Root "scripts\start-frontend.ps1")
Write-Host "Started backend (port 8000) and frontend (port 5173) in new windows."
