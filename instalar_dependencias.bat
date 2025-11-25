@echo off
echo Instalando dependencias Python...
echo.

pip install pyserial
pip install pywin32
pip install pypiwin32

echo.
echo Dependencias instaladas correctamente.
echo Presiona cualquier tecla para continuar...
pause >nul