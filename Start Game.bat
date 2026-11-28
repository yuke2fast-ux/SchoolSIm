@echo off
title School Trouble - Life Simulator
cd /d "%~dp0"
where python >nul 2>nul
if errorlevel 1 (
  echo Python was not found. Install Python or open index.html through a local web server.
  pause
  exit /b
)
start "" http://localhost:8000
python -m http.server 8000
pause
