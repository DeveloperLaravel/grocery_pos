@echo off
powershell -NoProfile -File "%~dp0scripts\build_client.ps1"
exit /b %errorlevel%
