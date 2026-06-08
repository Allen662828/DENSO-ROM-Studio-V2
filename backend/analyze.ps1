# ==========================================
# DENSO-ROM-Studio-V2 Analysis Launcher
# ==========================================

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

# Activate virtual environment
if (!(Test-Path ".\.venv\Scripts\Activate.ps1")) {
    Write-Host "Virtual environment not found." -ForegroundColor Red
    exit
}

& ".\.venv\Scripts\Activate.ps1"

# Check if API is already running
try {
    Invoke-RestMethod http://127.0.0.1:8000/health -TimeoutSec 2 | Out-Null
    Write-Host "API already running." -ForegroundColor Green
}
catch {
    Write-Host "Starting FastAPI..." -ForegroundColor Yellow

    Start-Process powershell `
        -ArgumentList '-NoExit','-Command','Set-Location "'+$PSScriptRoot+'"; .\.venv\Scripts\Activate.ps1; uvicorn backend.api.main:app --reload'

    do {
        Start-Sleep -Seconds 1
        try {
            Invoke-RestMethod http://127.0.0.1:8000/health -TimeoutSec 2 | Out-Null
            $ready = $true
        }
        catch {
            $ready = $false
        }
    } until ($ready)
}

Write-Host ""
Write-Host "Analysis API is ready." -ForegroundColor Green
Write-Host "Swagger: http://127.0.0.1:8000/docs"
Write-Host ""

Start-Process "http://127.0.0.1:8000/docs"

Write-Host "Upload your Original BIN and Modified BIN to the /analyze endpoint."