@echo off
setlocal
title SUC-beslisboom
rem Haalt de nieuwste versie van de app van GitHub en opent die in je standaardbrowser.
rem Nodig: alleen Windows 10/11 (curl zit standaard in Windows). Geen git, Python of Node.

set "REPO=DanielvanWessel/SUC-suc-beslisboom"
set "BRANCH=main"
set "DIR=%LOCALAPPDATA%\suc-beslisboom"
if not exist "%DIR%" mkdir "%DIR%"

echo SUC-beslisboom: nieuwste versie ophalen...
rem paginacheck-hulp (opent productpagina's van shops voor de app); bij een fout blijft de vorige versie staan
curl.exe -fsSL --max-time 20 -o "%DIR%\paginacheck.new" "https://raw.githubusercontent.com/%REPO%/%BRANCH%/paginacheck.ps1"
if %errorlevel%==0 (move /y "%DIR%\paginacheck.new" "%DIR%\paginacheck.ps1" >nul) else (if exist "%DIR%\paginacheck.new" del "%DIR%\paginacheck.new")
if not exist "%DIR%\paginacheck.ps1" if exist "%~dp0paginacheck.ps1" copy /y "%~dp0paginacheck.ps1" "%DIR%\paginacheck.ps1" >nul
curl.exe -fsSL --max-time 20 -o "%DIR%\index.new" "https://raw.githubusercontent.com/%REPO%/%BRANCH%/index.html"
if %errorlevel%==0 (
  move /y "%DIR%\index.new" "%DIR%\index.html" >nul
  echo Bijgewerkt.
  goto open
)
if exist "%DIR%\index.new" del "%DIR%\index.new"
if exist "%DIR%\index.html" (
  echo GitHub niet bereikbaar: de vorige versie wordt geopend.
  goto open
)
if exist "%~dp0index.html" (
  copy /y "%~dp0index.html" "%DIR%\index.html" >nul
  echo GitHub niet bereikbaar: de kopie naast dit bestand wordt geopend.
  goto open
)
echo Kon de app niet ophalen. Controleer je internetverbinding en probeer het opnieuw.
pause
exit /b 1

:open
rem Paginacheck starten: eigen venster, alleen bereikbaar op deze pc met een geheime sleutel (pc-token.js naast de app)
if exist "%DIR%\paginacheck.ps1" (
  if not exist "%DIR%\pc-token.txt" powershell -NoProfile -Command "[guid]::NewGuid().ToString('N') + [guid]::NewGuid().ToString('N')" > "%DIR%\pc-token.txt"
  set /p TOK=<"%DIR%\pc-token.txt"
  call :token
)
start "" "%DIR%\index.html"
exit /b 0

:token
> "%DIR%\pc-token.js" echo window.PC_TOKEN='%TOK%';
start "SUC paginacheck" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%DIR%\paginacheck.ps1" -Token %TOK%
exit /b 0
