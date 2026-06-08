@echo off
title DENSO ROM Studio V2 Analysis

cd /d "%~dp0"

if not exist ".venv\Scripts\python.exe" (
    echo.
    echo ERROR: Virtual environment not found.
    echo.
    echo Run bootstrap.ps1 first.
    pause
    exit /b
)

call ".venv\Scripts\activate.bat"

echo.
echo Starting DENSO ROM Studio V2...
echo.

start "" http://127.0.0.1:8000/docs

python -m uvicorn backend.api.main:app --reload

pause