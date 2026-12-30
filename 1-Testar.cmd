@echo off
setlocal
cd /d "%~dp0" || exit /b 1
node desktop\tools\testar.cjs
set "result=%errorlevel%"
echo.
pause
exit /b %result%

