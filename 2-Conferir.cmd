@echo off
setlocal
cd /d "%~dp0" || exit /b 1
node manutencao\instalacao.cjs conferir
set "result=%errorlevel%"
echo.
pause
exit /b %result%

