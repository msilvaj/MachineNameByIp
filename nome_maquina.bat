@echo off
title Consulta de Nome de Maquina - WMIC
mode con: cols=60 lines=20
color 0b

:loop
echo.
echo ========================================
set /p target="Digite o IP (ou Ctrl+C para sair): "
echo.

:: Realiza um ping rápido (1 envio) para checar se está online
ping -n 1 -w 500 %target% >nul
if %errorlevel% neq 0 (
    echo [ERRO] Maquina %target% offline ou inacessivel.
    goto loop
)

echo [OK] Maquina online. Consultando nome via WMIC...
wmic /node:%target% computersystem get name /format:list | find "Name="

if %errorlevel% neq 0 (
    echo [ERRO] Sem permissao ou WMI bloqueado no destino.
)

echo ========================================
goto loop