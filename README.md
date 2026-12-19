# Gestion All-In-One

Paquete Windows que reúne en un solo sitio lo necesario para probar y trabajar en un PC de empresa:

- **Logi Compass** (servidor + cliente Studio)
- **Gestión almacén de productos**
- **Gestión almacén de vehículos**
- **Gestión almacén de operarios**
- **PostgreSQL embebido** (sin Docker)
- **APK Android** de los tres almacenes (y Logi Compass Mobile cuando esté en `android/`)

![Inicio de Studio](docs/presentacion/logi-inicio.png)

Presentación con capturas de cada programa: [`docs/presentacion.md`](docs/presentacion.md).

Es una reunificación de prueba del stack completo. También sirve como instalación de un solo PC para un negocio pequeño: arrancas el servidor, abres los clientes y empiezas a operar. Si tu empresa ya usa SAP, Logi Compass puede conectarse por OData (opt-in) para materiales y entregas.

Los programas fuente viven en repositorios aparte:

| Pieza | Repositorio |
| --- | --- |
| Servidor / Studio | [logi-compass](https://github.com/OtherIndieProjects/logi-compass) |
| Almacén de productos | [gestion-almacen-productos](https://github.com/OtherIndieProjects/gestion-almacen-productos) |
| Campa de vehículos | [gestion-almacen-vehiculos](https://github.com/OtherIndieProjects/gestion-almacen-vehiculos) |
| Puesto de operarios | [gestion-almacen-operarios](https://github.com/OtherIndieProjects/gestion-almacen-operarios) |

## Qué incluye esta carpeta

| Carpeta / acceso | Contenido |
| --- | --- |
| `Iniciar Servidor.bat` | Arranca PostgreSQL, espera a que acepte conexiones y abre Logi Compass |
| `Cliente Logi.bat` | Cliente Studio de Logi Compass |
| `Cliente Productos.bat` | Consola de almacén de productos |
| `Cliente Vehiculos.bat` | Consola de campa |
| `Cliente Operarios.bat` | Puesto de recepción, preparación y expedición |
| `postgres\` | PostgreSQL 17 embebido (solo este PC, puerto 5432) |
| `logi\` | Servidor, cliente y portal ya compilados |
| `productos\`, `vehiculos\`, `operarios\` | Clientes PC ya compilados |
| `android\` | APK firmadas para instalar en el móvil |
| `puesto-servidor.json` | Entorno del servidor (`Development` lab / `Production` VPS) |

## Requisitos

- Windows x64
- [.NET 10](https://dotnet.microsoft.com/download) (runtime) para Logi Compass
- [.NET 8 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/8.0) para los tres clientes de almacén
- Herramienta `empg` (PostgreSQL embebido):  
  `dotnet tool install -g empg`

No hace falta Docker.

## Cómo arrancar

1. Abre **Iniciar Servidor.bat**  
   Primero arranca PostgreSQL en `127.0.0.1:5432`. Cuando acepta conexiones, abre el servidor Logi (APIs en `5088` y `5089`).
2. Abre **Cliente Logi.bat** e inicia sesión.
3. Abre los clientes de nave que necesites. Apuntan a `http://127.0.0.1:5088`.
4. En el móvil, instale las APK de `android\` (misma IP/puerto del servidor si no está en este PC).

El servidor usa `LogiCompass.Server.exe` y el cliente `LogiCompass.Client.exe`. Si faltan, ejecute `tools\restore-binaries.ps1`.

Credenciales de laboratorio (cámbialas en cuanto puedas):

| | |
| --- | --- |
| Usuario | `admin` |
| Contraseña | `AdminLocalDev2026!` |

El primer arranque crea ese administrador y deja la base lista. No carga un catálogo inventado: los documentos se crean desde Studio y desde los puestos.

Si el puerto `5432` está ocupado por otro PostgreSQL, ciérralo y vuelve a abrir el servidor.

## SAP (negocio real)

La integración SAP va desactivada por defecto. Para usarla en un PC de empresa:

1. Edita `logi\Servidor\appsettings.json`, sección `Sap`.
2. Pon `Enabled` a `true` y rellena `BaseUrl`, usuario/contraseña o `BearerToken`.
3. Ajusta las rutas OData si tu sistema no usa las rutas de ejemplo (`API_PRODUCT_SRV`, `API_OUTBOUND_DELIVERY_SRV`).
4. Reinicia el servidor. En el cliente Logi, **Sistema → Integraciones SAP**.

Así puedes empezar a trabajar en tu almacén o campa y enlazar con SAP cuando lo tengas listo, sin montar un parque de servidores.

## Puertos (solo este PC)

| Puerto | Uso |
| --- | --- |
| 5432 | PostgreSQL |
| 5088 | API interna (clientes + Scalar: `http://127.0.0.1:5088/scalar`) |
| 5089 | API portal |

## VPS o red separada

Para dejar de usar solo `127.0.0.1`:

1. Copie `logi\Servidor\appsettings.Production.json.example` a `appsettings.Production.json` y rellene Postgres, `Listeners` (`0.0.0.0`) y SAP si aplica.
2. En `puesto-servidor.json` ponga `AspNetCoreEnvironment` en `Production`.
3. Cambie las credenciales de laboratorio y rote los secretos que ya hayan circulado en demos.
4. No abra el puerto `5432` a Internet; use VPN o red privada para la API `5088`.

Guía detallada: [despliegue-vps.md](https://github.com/OtherIndieProjects/logi-compass/blob/main/docs/es/despliegue-vps.md) en el repositorio de Logi Compass.

Para refrescar el servidor (`LogiCompass.Server.exe`) y las APK tras compilar en los repos fuente: `tools\restore-binaries.ps1`.

## Licencia y alcance

Este paquete es una reunificación operativa para demostración y para un puesto individual. El código fuente y las licencias de cada programa están en sus repositorios. Las claves de laboratorio no son de producción: cámbialas antes de usarlo con datos reales.
