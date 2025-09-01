@echo off
title Local Web Server (Python http.server)
echo Starting local web server on http://localhost:8000/
echo This window must stay open while you view the site.
echo.
cd /d "%~dp0"
python --version
if errorlevel 1 (
  echo.
  echo Python not found on PATH.
  echo Please install Python 3 from python.org and check "Add python.exe to PATH".
  echo After installing, run this file again.
  pause
  exit /b 1
)
python -m http.server 8000
pause
