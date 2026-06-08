# ==========================================================
# DENSO-ROM-Studio-V2 Bootstrap
# ==========================================================

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " DENSO ROM Studio V2 Bootstrap"
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

#----------------------------------------------------------
# Verify Python
#----------------------------------------------------------

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Write-Host "Python not found." -ForegroundColor Red
    exit
}

#----------------------------------------------------------
# Create venv
#----------------------------------------------------------

if (!(Test-Path ".venv")) {
    Write-Host "Creating virtual environment..."
    python -m venv .venv
}

#----------------------------------------------------------
# Activate
#----------------------------------------------------------

$activate = ".\.venv\Scripts\Activate.ps1"

if (!(Test-Path $activate)) {
    Write-Host "Virtual environment activation script missing." -ForegroundColor Red
    exit
}

& $activate

#----------------------------------------------------------
# Upgrade pip
#----------------------------------------------------------

python -m pip install --upgrade pip

#----------------------------------------------------------
# Install packages
#----------------------------------------------------------

$packages = @(
"fastapi"
"uvicorn"
"numpy"
"pandas"
"scipy"
"reportlab"
"pydantic"
"python-multipart"
"pytest"
"jinja2"
"pyyaml"
"black"
"isort"
"rich"
"httpx"
)

pip install $packages

#----------------------------------------------------------
# Project folders
#----------------------------------------------------------

$dirs=@(
"backend",
"backend\api",
"backend\core",
"backend\engine",
"backend\detectors",
"backend\optimizer",
"backend\validators",
"backend\exporters",
"backend\models",
"backend\utils",
"frontend",
"tests",
"docs",
"examples"
)

foreach($d in $dirs){
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

#----------------------------------------------------------
# __init__.py
#----------------------------------------------------------

Get-ChildItem backend -Directory -Recurse | ForEach-Object{
    $f = Join-Path $_ "__init__.py"
    if(!(Test-Path $f)){
        New-Item -ItemType File -Path $f | Out-Null
    }
}

if(!(Test-Path "backend\__init__.py")){
    New-Item backend\__init__.py -ItemType File | Out-Null
}

#----------------------------------------------------------
# Create FastAPI main if missing
#----------------------------------------------------------

if(!(Test-Path "backend\api\main.py")){

@'
from fastapi import FastAPI

app = FastAPI(
    title="DENSO ROM Studio V2",
    version="2.0.0"
)

@app.get("/")
def root():
    return {
        "application":"DENSO-ROM-Studio-V2",
        "status":"running"
    }

@app.get("/health")
def health():
    return {
        "status":"ok"
    }
'@ | Set-Content backend\api\main.py

}

#----------------------------------------------------------
# Verify imports
#----------------------------------------------------------

python -c "import fastapi,uvicorn,numpy,pandas,scipy;print('Environment OK')"

Write-Host ""
Write-Host "Bootstrap completed successfully." -ForegroundColor Green
Write-Host ""

Write-Host "Swagger:"
Write-Host "http://127.0.0.1:8000/docs"
Write-Host ""

#----------------------------------------------------------
# Launch API
#----------------------------------------------------------

uvicorn backend.api.main:app --reload