@echo off
cd /d "%~dp0"
set NEXT_TELEMETRY_DISABLED=1
set NODE_USE_SYSTEM_CA=1
start "TenderScan local" /min cmd /c "node node_modules\next\dist\bin\next start -H 127.0.0.1 -p 3000"
timeout /t 4 /nobreak >nul
start "" http://127.0.0.1:3000
echo Schedule running. Keep this window and TenderScan local open.
:loop
curl.exe -fsS -X POST http://127.0.0.1:3000/api/data -H "Content-Type: application/json" -d "{\"action\":\"tick\"}" >nul
timeout /t 60 /nobreak >nul
goto loop
