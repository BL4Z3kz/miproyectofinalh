@echo off
echo Desinstalando sistema...
echo.

:: Quitar del inicio
echo Removiendo del inicio automatico...
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "WindowsUpdateService" /f >nul 2>&1

:: Terminar procesos
echo Terminando procesos...
taskkill /f /im pythonw.exe >nul 2>&1
taskkill /f /im python.exe >nul 2>&1

echo.
echo Sistema desinstalado correctamente.
echo Presiona cualquier tecla para salir...
pause >nul