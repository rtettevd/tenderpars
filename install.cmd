@echo off
cd /d "%~dp0"
if not exist .env (
 echo Set DATABASE_URL in .env first. See public\manual.txt
 pause
 exit /b 1
)
set NEXT_TELEMETRY_DISABLED=1
call npm ci || goto error
call npx playwright-core install chromium --only-shell || echo Browser unavailable. Check YANDEX_BROWSER.
call npm run build || goto error
echo Installed. Run start.cmd
pause
exit /b 0
:error
echo Installation failed. Check Node.js and network.
pause
exit /b 1
