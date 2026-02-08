@echo off
:: ==========================================
:: INICIADOR DO CURSOR RESET 
:: ==========================================
cd /d "%~dp0"

:: --- CONFIGURAÇÃO ---
:: Caminho relativo para o script (dentro da pasta 'so')
set "SCRIPT_PATH=so\cursor_reset_tool.ps1"

:: 1. Verifica se o script principal existe
if not exist "%SCRIPT_PATH%" (
    color 0C
    echo.
    echo [ERRO CRITICO] O arquivo "%SCRIPT_PATH%" nao foi encontrado!
    echo.
    echo Certifique-se de que a pasta 'so' existe e o arquivo 'cursor_reset_tool.ps1'
    echo esta dentro dela.
    echo.
    pause
    exit
)

:: 2. Executa o PowerShell como Administrador
echo A iniciar o procedimento...
:: O comando abaixo monta o caminho absoluto (%~dp0 + so\script.ps1) e pede Admin
powershell -Command "Start-Process powershell -Verb RunAs -ArgumentList '-NoProfile -ExecutionPolicy Bypass -File ""%~dp0%SCRIPT_PATH%""'"

exit