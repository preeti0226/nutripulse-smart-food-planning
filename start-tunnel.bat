@echo off
title NutriPulse Launcher (Tunnel Mode)
echo ===============================================
echo  Starting NutriPulse Backend + Mobile (Tunnel)
echo ===============================================

start "NutriPulse Backend (Port 8000)" cmd /k "cd /d "%~dp0backend" && .\.venv\Scripts\uvicorn.exe app.main:app --host 0.0.0.0 --port 8000 --reload"

timeout /t 3 /nobreak >nul

start "NutriPulse Mobile (Expo Tunnel)" cmd /k "cd /d "%~dp0mobile" && .\node_modules\.bin\expo.cmd start --tunnel -c"

echo.
echo Both windows are starting in Tunnel mode!
echo Open Expo Go on your phone and scan the QR code in the Expo Tunnel window.
echo.
pause
