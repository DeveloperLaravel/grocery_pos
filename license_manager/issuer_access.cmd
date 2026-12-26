@echo off
setlocal
powershell.exe -NoProfile -STA -WindowStyle Hidden -ExecutionPolicy Bypass -File "%~dp0tool\issuer_access.ps1"
exit /b %errorlevel%
