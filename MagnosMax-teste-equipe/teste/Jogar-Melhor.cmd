@echo off
rem Configuracao principal (28/11, noite). Qualidade da versao nova, sem geracao de quadros:
rem  - PORT_CONSTANTS=0: constantes do jogo na VRAM (12,7 -^> 25,5 fps na cidade);
rem  - WIDE_THREADS=16: mais threads para as copias (285K tem 24 nucleos);
rem  - WINDOWS_BAR_MB=1024: Resizable BAR, a CPU escreve direto na VRAM (menos copias);
rem  - FRAME_INTERVAL_US=33333: travado em 30, o ritmo do jogo (sem sensacao de acelerado).
call "%~dp0Jogar.cmd" sd --set MAGNOSMAX_PORT_CONSTANTS=0 --set MAGNOSMAX_FRAMEGEN=0 --set MAGNOSMAX_WIDE_THREADS=16 --set MAGNOSMAX_WINDOWS_BAR_MB=1024 --set MAGNOSMAX_FRAME_INTERVAL_US=33333
