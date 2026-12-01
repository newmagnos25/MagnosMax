@echo off
rem MagnosMax-Mercy - perfil para placas de 8 GB (ex.: RTX 5060, 4060, 3070).
rem Igual ao Jogar-Melhor, mas sem o Resizable BAR de 1 GB (WINDOWS_BAR_MB) para sobrar
rem VRAM para as texturas; as janelas do jogo vao para a VRAM pela politica padrao do
rem codigo (cerca de 9%% do orcamento da placa).
rem Imagem: "sd" = 720p interno com DLSS Quality. Para DLSS Balanced (626p interno),
rem escolha 1113X626 em SERIES S PICTURE no menu F1 (720p e sempre Quality).
setlocal
set "threads="
if %NUMBER_OF_PROCESSORS% GEQ 16 set "threads=--set MAGNOSMAX_WIDE_THREADS=16"
call "%~dp0Jogar.cmd" sd --set MAGNOSMAX_PORT_CONSTANTS=0 --set MAGNOSMAX_FRAMEGEN=0 %threads% --set MAGNOSMAX_FRAME_INTERVAL_US=33333
