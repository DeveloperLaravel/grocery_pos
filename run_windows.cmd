@echo off
powershell -NoProfile -File "%~dp0scripts\run_dev.ps1"
exit /b %errorlevel%
