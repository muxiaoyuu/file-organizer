@echo off
setlocal
title File Organizer - Context Menu Installer
set "TRACE=%~dp0install_trace.txt"

echo === run at %date% %time% === >> "%TRACE%"

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [PARENT] not admin, requesting elevation >> "%TRACE%"
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    echo [PARENT] elevate call returned, exit >> "%TRACE%"
    exit /b
)

echo [CHILD] running as admin >> "%TRACE%"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install_menu.ps1" %* >> "%TRACE%" 2>&1
echo [CHILD] ps1 exitcode=%errorlevel% >> "%TRACE%"
echo.
echo === install finished, see install_trace.txt ===
pause
