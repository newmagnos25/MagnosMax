@echo off
rem vibeflow-port v3: MagnosMax com DLSS e geracao de quadros, ajustado para placas de 8 GB
rem (medido numa RTX 3070 Ti com um i9-10900K).
rem
rem   Jogar.cmd [sdf|sd|sdb|x|s] [opcoes extras do "victory play"]
rem
rem   sdf  Series S + DLSS Quality + geracao de quadros 2x   (padrao)
rem   sd   o mesmo, sem geracao de quadros
rem   sdb  Series S + DLSS Balanced, sem geracao de quadros
rem   x    Series X 1080p -> 1440p + DLSS Quality   (mais bonito, usa a VRAM toda)
rem   s    Series S sem DLSS   (placas AMD/Intel ou NVIDIA sem DLSS)
rem
rem Onde esta o jogo: a variavel MAGNOSMAX_GAME_DIR, senao a primeira linha de
rem pasta-do-jogo.txt (ao lado deste arquivo), senao esta mesma pasta.
rem
rem Nao edite este arquivo com o jogo aberto: o Windows rele o arquivo e abre o
rem jogo de novo quando ele fechar. Ao editar, salve com quebras de linha do
rem Windows (CRLF); so com LF o cmd deixa de achar os rotulos.
setlocal EnableExtensions DisableDelayedExpansion
set "AQUI=%~dp0"
rem Cache separado do nosso projeto (D:\GTA-main-victory); o mesmo para Jogar e Preparar.
if not defined MAGNOSMAX_CACHE_DIR set "MAGNOSMAX_CACHE_DIR=%AQUI%..\cache"
if not exist "%MAGNOSMAX_CACHE_DIR%" mkdir "%MAGNOSMAX_CACHE_DIR%"
set "RUNNER=%AQUI%magnosmax.exe"
if not exist "%RUNNER%" echo ERRO: magnosmax.exe nao esta ao lado deste arquivo. 1>&2 & goto falha

if not defined MAGNOSMAX_GAME_DIR if exist "%AQUI%pasta-do-jogo.txt" set /p MAGNOSMAX_GAME_DIR=<"%AQUI%pasta-do-jogo.txt"
if not defined MAGNOSMAX_GAME_DIR set "MAGNOSMAX_GAME_DIR=%AQUI%."
set "GAME_EXE=%MAGNOSMAX_GAME_DIR%\game_scarlett_master.exe"
if exist "%GAME_EXE%" goto tem_jogo
echo ERRO: nao achei game_scarlett_master.exe em "%MAGNOSMAX_GAME_DIR%". 1>&2
echo Escreva o caminho da pasta do seu dump na primeira linha de pasta-do-jogo.txt 1>&2
echo (ao lado deste arquivo) ou copie esta pasta para dentro da pasta do jogo. 1>&2
goto falha

:tem_jogo
if not defined MAGNOSMAX_STREAMLINE_DIR if exist "%LOCALAPPDATA%\magnosmax\nvidia-sdk\Streamline\bin\x64\sl.interposer.dll" set "MAGNOSMAX_STREAMLINE_DIR=%LOCALAPPDATA%\magnosmax\nvidia-sdk\Streamline\bin\x64"
if not defined MAGNOSMAX_STREAMLINE_DIR if exist "%LOCALAPPDATA%\MagnosMax\nvidia-sdk\Streamline\bin\x64\sl.interposer.dll" set "MAGNOSMAX_STREAMLINE_DIR=%LOCALAPPDATA%\MagnosMax\nvidia-sdk\Streamline\bin\x64"
if not defined MAGNOSMAX_STREAMLINE_DIR set "MAGNOSMAX_STREAMLINE_DIR=%LOCALAPPDATA%\magnosmax\nvidia-sdk\Streamline\bin\x64"
rem Os dois arquivos da AMD para a geracao de quadros FSR 3 vem na pasta fidelityfx.
if not defined MAGNOSMAX_FIDELITYFX_DIR set "MAGNOSMAX_FIDELITYFX_DIR=%AQUI%fidelityfx"

set "perfil=%~1"
if not defined perfil set "perfil=sdf"
set "extras="
for /f "tokens=1,* delims= " %%a in ("%*") do set "extras=%%b"

rem Os quatro ajustes medidos (os extras vem depois e valem por cima):
rem  - espera por shaders de 24 ms em vez de 500: com 500 o jogo fica em 3 fps
rem    enquanto houver shader compilando;
rem  - fila de texturas ate 93 % da VRAM: com menos, as texturas novas ficam
rem    esperando e os objetos aparecem pretos ou verdes;
rem  - estimativa da luz indireta em 1 em vez de 0,8: sombras menos pretas;
rem  - constantes do jogo lidas pela placa onde ele as escreve, sem copia
rem    (PORT_CONSTANTS): de 12 a 16 ms a menos de preparo por quadro.
set "medidos=--set MAGNOSMAX_PIPELINE_WAIT_MS=24 --set MAGNOSMAX_TEXTURE_ROOM_PERCENT=93 --set MAGNOSMAX_AMBIENT=1 --set MAGNOSMAX_PORT_CONSTANTS=1"

rem Geracao de quadros: "auto" usa a do DLSS nas RTX 40 e mais novas e a FSR 3 da AMD
rem nas outras (2x). A tela recebe o dobro dos quadros; o jogo continua nos reais.
if /i "%perfil%"=="sdf" set "opcoes=--series-s --dlss quality --no-framegen-ready --fg-type auto --framegen 2" & goto precisa_dlss
if /i "%perfil%"=="sd" set "opcoes=--series-s --dlss quality --no-framegen-ready" & goto precisa_dlss
if /i "%perfil%"=="sdb" set "opcoes=--series-s --dlss balanced --no-framegen-ready" & goto precisa_dlss
if /i "%perfil%"=="x" set "opcoes=--res 1080to1440 --dlss quality --no-framegen-ready" & goto precisa_dlss
if /i "%perfil%"=="s" set "opcoes=--series-s --dlss off --no-framegen-ready" & goto abrir
echo Uso: Jogar.cmd [sdf^|sd^|sdb^|x^|s] [opcoes do "victory play"] 1>&2
goto falha

:precisa_dlss
if exist "%MAGNOSMAX_STREAMLINE_DIR%\sl.interposer.dll" goto abrir
echo Baixando os arquivos do DLSS da NVIDIA (cerca de 70 MB, uma vez so)...
"%RUNNER%" get-dlss
if exist "%MAGNOSMAX_STREAMLINE_DIR%\sl.interposer.dll" goto abrir
echo ERRO: nao consegui baixar o DLSS. Em placa AMD ou Intel use:  Jogar.cmd s 1>&2
goto falha

:abrir
echo MagnosMax, perfil %perfil%: victory play %opcoes% %medidos% %extras%
echo F1 = menu de ajustes, F3 = painel de estatisticas.
"%RUNNER%" play "%GAME_EXE%" %opcoes% %medidos% %extras%
set "code=%ERRORLEVEL%"
if not "%code%"=="0" echo O MagnosMax fechou com codigo %code%. Os logs ficam em %%LOCALAPPDATA%%\magnosmax\logs. 1>&2 & pause
exit /b %code%

:falha
pause
exit /b 2
