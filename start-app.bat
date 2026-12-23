@echo off
title NutriPulse Launcher (Same Wi-Fi)
echo ============================================
echo  Starting NutriPulse Backend + Mobile (LAN)
echo ============================================

start "NutriPulse Backend (Port 8000)" cmd /k "cd /d "%~dp0backend" && .\.venv\Scripts\uvicorn.exe app.main:app --host 0.0.0.0 --port 8000 --reload"

timeout /t 3 /nobreak >nul

start "NutriPulse Mobile (Expo)" cmd /k "cd /d "%~dp0mobile" && .\node_modules\.bin\expo.cmd start -c"

echo.
echo Both windows are starting!
echo 1. Connect your phone and PC to the SAME Wi-Fi.
echo 2. Open Expo Go on your phone and scan the QR code in the Mobile window.
echo.
pause
