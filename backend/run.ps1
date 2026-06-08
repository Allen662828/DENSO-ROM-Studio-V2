# ==============================================
# DENSO ROM Studio V2 Launcher
# ==============================================

$ErrorActionPreference = "Stop"

Clear-Host

Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host " DENSO ROM Studio V2"
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

Set-Location $PSScriptRoot

# -------------------------------
# Python
# -------------------------------

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {

    Write-Host "Python not found." -ForegroundColor Red
    Read-Host
    exit

}

Write-Host "[OK] Python detected." -ForegroundColor Green

# -------------------------------
# Virtual Environment
# -------------------------------

if (!(Test-Path ".venv")) {

    Write-Host "[*] Creating virtual environment..." -ForegroundColor Yellow

    python -m venv .venv

}

$activate = ".\.venv\Scripts\Activate.ps1"

if (!(Test-Path $activate)) {

    Write-Host "Activate.ps1 missing." -ForegroundColor Red
    Read-Host
    exit

}

& $activate

# -------------------------------
# Upgrade pip
# -------------------------------

python -m pip install --upgrade pip

# -------------------------------
# Install packages
# -------------------------------

$packages = @(
"fastapi",
"uvicorn",
"numpy",
"pandas",
"scipy",
"reportlab",
"pydantic",
"python-multipart",
"pytest",
"jinja2",
"pyyaml",
"httpx",
"rich",
"black",
"isort"
)

pip install $packages

# -------------------------------
# Verify
# -------------------------------

python -c "import fastapi,uvicorn,numpy,pandas,scipy;print('Environment OK')"

# -------------------------------
# Start Browser
# -------------------------------

Start-Process "http://127.0.0.1:8000/docs"

# -------------------------------
# Run API
# -------------------------------

Write-Host ""
Write-Host "Launching FastAPI..." -ForegroundColor Green
Write-Host ""

uvicorn backend.api.main:app --reload