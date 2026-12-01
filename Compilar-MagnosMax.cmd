@echo off
rem Compila o MagnosMax a partir da pasta deste arquivo.
rem O executavel vai para a pasta teste ao lado deste arquivo.
setlocal EnableExtensions DisableDelayedExpansion
set "ROOT=%~dp0"
set "SRC=%ROOT%MagnosMax-src"
set "LOG=%ROOT%compilar.log"
if exist "%USERPROFILE%\.cargo\bin\cargo.exe" set "PATH=%USERPROFILE%\.cargo\bin;%PATH%"
where cargo >nul 2>&1
if errorlevel 1 (echo  cargo nao esta no PATH. & pause & exit /b 1)
set "CARGO_PROFILE_RELEASE_LTO=thin"
set "CARGO_PROFILE_RELEASE_CODEGEN_UNITS=1"
set "RUSTFLAGS=-C target-cpu=x86-64-v3 -C target-feature=+crt-static"
echo  Compilando o MagnosMax (alguns minutos)...
pushd "%SRC%"
cargo build --release -p magnosmax > "%LOG%" 2>&1
if errorlevel 1 (popd & echo  NAO compilou. Veja "%LOG%". & pause & exit /b 1)
popd
copy /y "%SRC%\target\release\magnosmax.exe" "%ROOT%teste\magnosmax.exe" >nul
if errorlevel 1 (echo  Nao consegui copiar o executavel. & pause & exit /b 1)
echo.
echo  Pronto. Pronto para jogar: "%ROOT%teste\Jogar-Melhor.cmd"
pause
