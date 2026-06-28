@echo off
REM Batch wrapper to execute the PowerShell build script with execution policy bypass.
SET SCRIPT_DIR=%~dp0
powershell -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%build_apk.ps1"
pause
