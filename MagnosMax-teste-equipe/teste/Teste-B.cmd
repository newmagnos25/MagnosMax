@echo off
rem TESTE B: o A + Resizable BAR completo so em buffers de 1 MB ou mais (WC_BAR_MIN_KB).
rem Mesmo lugar e direcao do A, parado 1 minuto. Repare se o SOL PISCA.
setlocal
set "threads="
if %NUMBER_OF_PROCESSORS% GEQ 16 set "threads=--set MAGNOSMAX_WIDE_THREADS=16"
call "%~dp0Jogar.cmd" sd --set MAGNOSMAX_PORT_CONSTANTS=0 --set MAGNOSMAX_FRAMEGEN=0 %threads% --set MAGNOSMAX_WINDOWS_BAR_MB=1024 --set MAGNOSMAX_FRAME_INTERVAL_US=1000 --set MAGNOSMAX_WC_BAR=1 --set MAGNOSMAX_WC_BAR_MIN_KB=1024
