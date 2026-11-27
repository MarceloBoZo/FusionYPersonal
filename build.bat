@echo off
setlocal
set "ROOT=%~dp0"
set "TOOLBOX=C:\Playnite\Toolbox.exe"
if not exist "%TOOLBOX%" set "TOOLBOX=%LOCALAPPDATA%\Playnite\Toolbox.exe"

if not exist "%TOOLBOX%" goto no_toolbox
if not exist "%ROOT%Source\theme.yaml" goto no_source
if not exist "%ROOT%build" mkdir "%ROOT%build"

"%TOOLBOX%" pack "%ROOT%Source" "%ROOT%build"
echo.
echo Codigo de saida do Toolbox: %ERRORLEVEL%
echo Pasta de saida: "%ROOT%build"
dir /b "%ROOT%build\*.pthm"
goto end

:no_toolbox
echo ERRO: Toolbox.exe nao encontrado em:
echo "C:\Playnite\Toolbox.exe"
echo "%TOOLBOX%"
echo Verifique em qual pasta o Playnite esta instalado.
goto end

:no_source
echo ERRO: pasta Source nao encontrada ao lado do build.bat.
echo Extraia o ZIP inteiro antes de executar o script.

:end
echo.
pause
