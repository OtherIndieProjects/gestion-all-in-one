@echo off
setlocal
cd /d "%~dp0"
title Servidor Logi
set "EMPG=%USERPROFILE%\.dotnet\tools\empg.exe"
set "PG=%~dp0postgres"
set "ASPNETCORE_ENVIRONMENT=Development"
if exist "%~dp0puesto-servidor.json" (
  for /f "usebackq delims=" %%E in (`powershell -NoProfile -Command "try { (Get-Content '%~dp0puesto-servidor.json' -Raw | ConvertFrom-Json).AspNetCoreEnvironment } catch { 'Development' }"`) do set "ASPNETCORE_ENVIRONMENT=%%E"
)

if not exist "%EMPG%" (
  echo No se encuentra empg en %USERPROFILE%\.dotnet\tools\empg.exe
  echo Instale:  dotnet tool install -g empg
  echo Este paquete arranca PostgreSQL en local. No usa Docker.
  pause
  exit /b 1
)

if not exist "%PG%\bin\pg_ctl.exe" (
  echo No esta PostgreSQL dentro de esta carpeta.
  pause
  exit /b 1
)

echo [1/2] Arrancando PostgreSQL...
"%EMPG%" -C "%PG%" start -c aaalogistics -w -t 90
if errorlevel 1 (
  echo.
  echo PostgreSQL no acepta conexiones en 127.0.0.1:5432.
  echo Si ese puerto ya lo usa otro programa, cierralo y vuelve a abrir este acceso.
  echo No se inicia Logi Compass.
  pause
  exit /b 1
)

echo PostgreSQL acepta conexiones.
echo [2/2] Arrancando Logi Compass (entorno %ASPNETCORE_ENVIRONMENT%)...

powershell -NoProfile -Command "try { $c = New-Object System.Net.Sockets.TcpClient; $c.Connect('127.0.0.1',5088); $c.Close(); exit 0 } catch { exit 1 }"
if not errorlevel 1 (
  echo El servidor Logi ya esta en marcha en http://127.0.0.1:5088
  echo Puedes abrir los clientes.
  pause
  exit /b 0
)

cd /d "%~dp0logi\Servidor"
if exist "LogiCompass.Server.exe" (
  LogiCompass.Server.exe
) else if exist "LogiServer.exe" (
  LogiServer.exe
) else if exist "AAALogistics.Server.exe" (
  AAALogistics.Server.exe
) else (
  dotnet LogiCompass.Server.dll
)
echo.
echo El servidor se ha cerrado.
pause