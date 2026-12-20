@echo off
cd /d "%~dp0"
if not defined INFERENCE_API_URL set "INFERENCE_API_URL=http://127.0.0.1:8000"
if not exist node_modules (
  echo Run START_PROJECT.bat first.
  pause
  exit /b 1
)
call npm run dev -- --host localhost --port 8080 --strictPort
pause
