@echo off
cd /d "%~dp0"
powershell -ExecutionPolicy Bypass -File ".\START.ps1"
pause