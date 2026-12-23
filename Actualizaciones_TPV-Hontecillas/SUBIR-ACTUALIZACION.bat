@echo off
chcp 65001 >nul
where git >nul 2>nul || (echo Necesita instalar Git: https://git-scm.com/download/win & pause & exit /b)
set "DEST=%TEMP%\tpv-actualizaciones"
rmdir /s /q "%DEST%" 2>nul
git clone https://github.com/reparacioneshontecillas-creator/TPV_Actualizaciones.git "%DEST%" || (echo No se pudo descargar el repositorio. & pause & exit /b)
xcopy /y /e /i "%~dp0nativo" "%DEST%\nativo" >nul
cd /d "%DEST%"
git add nativo
git commit -m "TPV nativo 7.7.7"
git push origin HEAD || (echo No se pudo subir. Inicie sesion en GitHub cuando se lo pida. & pause & exit /b)
echo.
echo Listo: la actualizacion 7.7.7 ya esta publicada.
pause
