# Copia el ejecutable del servidor y las APK firmadas de almacen.
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$hostPublish = Join-Path $env:USERPROFILE "Desktop\logi-compass\src\AAALogistics.Host\bin\Release\net10.0\LogiCompass.Server.exe"
if (-not (Test-Path $hostPublish)) {
    throw "No esta $hostPublish. Compile Logi Compass Host en Release."
}

$servidor = Join-Path $root "logi\Servidor"
Copy-Item -LiteralPath $hostPublish -Destination (Join-Path $servidor "LogiCompass.Server.exe") -Force

$android = Join-Path $root "android"
New-Item -ItemType Directory -Force -Path $android | Out-Null
$desktop = Join-Path $env:USERPROFILE "Desktop"
$sources = @(
    @{ Path = Join-Path $desktop "GestionAlmacenProductos\dist\android\com.gestionalmacenproductos-Signed.apk"; Name = "GestionAlmacenProductos-Signed.apk" },
    @{ Path = Join-Path $desktop "GestionAlmacenVehiculos\dist\android\com.gestionalmacenvehiculos-Signed.apk"; Name = "GestionAlmacenVehiculos-Signed.apk" },
    @{ Path = Join-Path $desktop "GestionAlmacenOperarios\dist\android\com.gestionalmacenoperarios-Signed.apk"; Name = "GestionAlmacenOperarios-Signed.apk" },
    @{ Path = Join-Path $desktop "logi-compass\dist\android\com.logicompass-Signed.apk"; Name = "LogiCompass-Signed.apk" }
)
foreach ($item in $sources) {
    if (Test-Path $item.Path) {
        Copy-Item $item.Path (Join-Path $android $item.Name) -Force
        Write-Host "APK $($item.Name)"
    }
}

Write-Host "OK LogiCompass.Server.exe y APK copiados."