@echo off
setlocal
set "SCRIPT=%~dp0GTA-Autowalk.ahk"
if exist "%ProgramFiles%\AutoHotkey\v2\AutoHotkey64.exe" (
  start "MagnosMax Autowalk" "%ProgramFiles%\AutoHotkey\v2\AutoHotkey64.exe" "%SCRIPT%"
  exit /b 0
)
if exist "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe" (
  start "MagnosMax Autowalk" "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe" "%SCRIPT%"
  exit /b 0
)
echo AutoHotkey v2 nao foi encontrado. Tentando instalar para este usuario...
winget install --id AutoHotkey.AutoHotkey --exact --source winget --scope user --accept-package-agreements --accept-source-agreements
if exist "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe" start "MagnosMax Autowalk" "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe" "%SCRIPT%"
if exist "%LocalAppData%\Programs\AutoHotkey\v2\AutoHotkey64.exe" exit /b 0
echo AutoHotkey v2 nao foi encontrado.
echo Instale a versao v2 e execute este arquivo novamente.
pause
