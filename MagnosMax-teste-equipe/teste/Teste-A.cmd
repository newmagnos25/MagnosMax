@echo off
rem TESTE A (referencia): o Jogar-Melhor SEM a trava de 30, para medir o maximo.
rem Va a um lugar da cidade, fique PARADO 1 minuto olhando para a mesma direcao, e feche.
setlocal
set "threads="
if %NUMBER_OF_PROCESSORS% GEQ 16 set "threads=--set MAGNOSMAX_WIDE_THREADS=16"
call "%~dp0Jogar.cmd" sd --set MAGNOSMAX_PORT_CONSTANTS=0 --set MAGNOSMAX_FRAMEGEN=0 %threads% --set MAGNOSMAX_WINDOWS_BAR_MB=1024 --set MAGNOSMAX_FRAME_INTERVAL_US=1000
