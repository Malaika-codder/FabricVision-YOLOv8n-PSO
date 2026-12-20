@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>&1 || goto missing
where npm >nul 2>&1 || goto missing
node -e "if (+process.versions.node.split('.')[0] < 24) process.exit(1)" || goto missing
py -3.11 --version >nul 2>&1 || goto missing
if not exist "inference\.venv\Scripts\python.exe" (
  py -3.11 -m venv inference\.venv || goto fail
)
"inference\.venv\Scripts\python.exe" -m pip install -r inference\requirements.txt || goto fail
"inference\.venv\Scripts\python.exe" -m pip check || goto fail
if not exist node_modules (
  call npm ci || goto fail
)
set "INFERENCE_API_URL=http://127.0.0.1:8000"
set "INFERENCE_API_KEY="
powershell -NoProfile -Command "if (Get-NetTCPConnection -State Listen -LocalPort 8000,8080 -ErrorAction SilentlyContinue) {exit 1}" || goto ports
start "FabricVision Backend" cmd /k call "%~dp0inference\run_backend.bat"
powershell -NoProfile -Command "$end=(Get-Date).AddMinutes(3); do {try {$r=Invoke-RestMethod 'http://127.0.0.1:8000/health' -TimeoutSec 3; if (($r.models_loaded -contains 'baseline') -and ($r.models_loaded -contains 'pso')) {exit 0}} catch {}; Start-Sleep 2} while ((Get-Date) -lt $end); exit 1" || goto fail
start "FabricVision Frontend" cmd /k call "%~dp0run_frontend.bat"
powershell -NoProfile -Command "$end=(Get-Date).AddMinutes(3); do {try {$r=Invoke-RestMethod 'http://localhost:8080/api/health' -TimeoutSec 5; if (($r.inference -eq 'online') -and ($r.models_loaded -contains 'baseline') -and ($r.models_loaded -contains 'pso')) {exit 0}} catch {}; Start-Sleep 2} while ((Get-Date) -lt $end); exit 1" || goto fail
start "" "http://localhost:8080"
exit /b 0
:missing
echo Install Python 3.11 with the Windows py launcher and Node.js 24 LTS first.
goto fail
:ports
echo Port 8000 or 8080 is already occupied. Close previous project servers and retry.
:fail
echo Startup failed. Check the messages above and any server windows.
pause
exit /b 1
