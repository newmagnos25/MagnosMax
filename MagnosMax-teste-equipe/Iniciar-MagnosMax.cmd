@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "BASE=%~dp0"
set "CONFIG=%BASE%teste\pasta-do-jogo.txt"
set "GAME_DIR="

if exist "%CONFIG%" set /p GAME_DIR=<"%CONFIG%"
set "GAME_DIR=%GAME_DIR:"=%"

if not defined GAME_DIR goto pedir
if /i "%GAME_DIR%"=="C:\CAMINHO\PARA\A\PASTA\DO\JOGO" goto pedir
if exist "%GAME_DIR%\game_scarlett_master.exe" goto iniciar

echo.
echo Nao encontrei game_scarlett_master.exe em:
echo %GAME_DIR%
echo.
goto pedir

:pedir
echo MagnosMax - configuracao inicial
echo.
set /p GAME_DIR=Digite o caminho da pasta que contem game_scarlett_master.exe: 
set "GAME_DIR=%GAME_DIR:"=%"
if not defined GAME_DIR (
  echo Nenhum caminho informado.
  pause
  exit /b 2
)
if not exist "%GAME_DIR%\game_scarlett_master.exe" (
  echo ERRO: game_scarlett_master.exe nao foi encontrado nesse caminho.
  pause
  exit /b 2
)
>"%CONFIG%" echo %GAME_DIR%
echo Caminho salvo em teste\pasta-do-jogo.txt.

:iniciar
call "%BASE%teste\Jogar-Melhor.cmd"
exit /b %ERRORLEVEL%
