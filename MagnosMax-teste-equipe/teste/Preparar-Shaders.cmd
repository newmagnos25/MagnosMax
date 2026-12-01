@echo off
rem Traduz todos os shaders do jogo e compila os pipelines ja conhecidos, antes de jogar.
rem Rode uma vez com o jogo FECHADO (demora: 40 minutos num i9-10900K), e de novo
rem depois de atualizar o driver da placa ou trocar o victory.exe. Interrompido,
rem continua de onde parou na proxima vez.
setlocal EnableExtensions DisableDelayedExpansion
set "AQUI=%~dp0"
rem Cache separado do nosso projeto (D:\GTA-main-victory); o mesmo para Jogar e Preparar.
if not defined MAGNOSMAX_CACHE_DIR set "MAGNOSMAX_CACHE_DIR=%AQUI%..\cache"
if not exist "%MAGNOSMAX_CACHE_DIR%" mkdir "%MAGNOSMAX_CACHE_DIR%"
if not exist "%AQUI%magnosmax.exe" echo ERRO: magnosmax.exe nao esta ao lado deste arquivo. 1>&2 & pause & exit /b 2
if not defined MAGNOSMAX_GAME_DIR if exist "%AQUI%pasta-do-jogo.txt" set /p MAGNOSMAX_GAME_DIR=<"%AQUI%pasta-do-jogo.txt"
if not defined MAGNOSMAX_GAME_DIR set "MAGNOSMAX_GAME_DIR=%AQUI%."
if not exist "%MAGNOSMAX_GAME_DIR%\game_scarlett_master.exe" echo ERRO: nao achei o jogo em "%MAGNOSMAX_GAME_DIR%" (veja pasta-do-jogo.txt). 1>&2 & pause & exit /b 2
"%AQUI%magnosmax.exe" preload "%MAGNOSMAX_GAME_DIR%"
echo Terminou com codigo %ERRORLEVEL%.
pause
