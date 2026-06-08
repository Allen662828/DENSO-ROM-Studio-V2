# ============================================
# DENSO ROM Studio V2 - One Click Launcher
# ============================================

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host " DENSO ROM Studio V2"
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# -----------------------------
# Find Python
# -----------------------------

if (!(Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "Python not found." -ForegroundColor Red
    Read-Host
    exit
}

# -----------------------------
# Activate venv if present
# -----------------------------

if (Test-Path ".\.venv\Scripts\Activate.ps1") {
    & ".\.venv\Scripts\Activate.ps1"
}
elseif (Test-Path "..\.venv\Scripts\Activate.ps1") {
    & "..\.venv\Scripts\Activate.ps1"
}

# -----------------------------
# Detect application layout
# -----------------------------

if (Test-Path ".\backend\api\main.py") {

    Write-Host "Layout: backend/api"

    $app = "backend.api.main:app"

}
elseif (Test-Path ".\backend\backend\api\main.py") {

    Write-Host "Layout: backend/backend/api"

    $app = "backend.backend.api.main:app"

}
else {

    Write-Host ""
    Write-Host "ERROR: Cannot find FastAPI entry point." -ForegroundColor Red
    Write-Host ""

    Get-ChildItem -Recurse -Filter main.py

    Read-Host
    exit
}

# -----------------------------
# Open Swagger
# -----------------------------

Start-Process "http://127.0.0.1:8000/docs"

# -----------------------------
# Launch
# -----------------------------

Write-Host ""
Write-Host "Starting API..."
Write-Host ""

python -m uvicorn $app --reload