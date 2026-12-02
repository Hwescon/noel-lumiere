@echo off
setlocal
cd /d "%~dp0"
set PORT=8000
echo.
echo   NOEL LUMIERE - local server
echo   Camera / hand-control needs http://localhost, not file://
echo   Serving http://localhost:%PORT%/index.html  (Ctrl+C to stop)
echo.

set PY=
where py >nul 2>nul && set PY=py -3
if not defined PY where python >nul 2>nul && set PY=python
if not defined PY where python3 >nul 2>nul && set PY=python3
if not defined PY (
  echo   [X] Python 3 not found - install from https://www.python.org/downloads/
  pause
  exit /b 1
)

start "" "http://localhost:%PORT%/index.html"
%PY% -m http.server %PORT%
echo.
echo   Server stopped.
pause