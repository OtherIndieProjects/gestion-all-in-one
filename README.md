# Gestion All-In-One

Paquete de Windows para tener en un solo PC el servidor y los puestos de trabajo:

- Logi Compass, con servidor y cliente Studio
- Gestión almacén de productos
- Gestión almacén de vehículos
- Gestión almacén de operarios
- PostgreSQL, sin Docker
- Las APK de Android de los tres puestos, y la de Logi Compass cuando está en `android/`

![Inicio de Studio](docs/presentacion/logi-inicio.png)

La presentación con capturas está en [`docs/presentacion.md`](docs/presentacion.md).

Sirve para probar el conjunto y también para un negocio pequeño que trabaja en un solo equipo. Se arranca el servidor, se abren los clientes y se empieza a operar. Cada programa sigue siendo independiente: los puestos se hablan solo a través de Logi Compass.

Si la empresa ya usa SAP, Logi Compass puede enlazar materiales y entregas. Esa conexión viene apagada.

El código de cada programa está en su repositorio:

| Pieza | Repositorio |
| --- | --- |
| Servidor y Studio | [logi-compass](https://github.com/OtherIndieProjects/logi-compass) |
| Almacén de productos | [gestion-almacen-productos](https://github.com/OtherIndieProjects/gestion-almacen-productos) |
| Campa de vehículos | [gestion-almacen-vehiculos](https://github.com/OtherIndieProjects/gestion-almacen-vehiculos) |
| Puesto de operarios | [gestion-almacen-operarios](https://github.com/OtherIndieProjects/gestion-almacen-operarios) |

## Qué hay en esta carpeta

| Carpeta o acceso | Contenido |
| --- | --- |
| `Iniciar Servidor.bat` | Arranca PostgreSQL, espera a que acepte conexiones y abre Logi Compass |
| `Cliente Logi.bat` | Cliente Studio |
| `Cliente Productos.bat` | Puesto del almacén de productos |
| `Cliente Vehiculos.bat` | Puesto de la campa |
| `Cliente Operarios.bat` | Puesto de recepción, preparación y expedición |
| `postgres\` | PostgreSQL 17, solo en este PC, puerto 5432 |
| `logi\` | Servidor, cliente y portal ya compilados |
| `productos\`, `vehiculos\`, `operarios\` | Clientes de PC ya compilados |
| `android\` | APK para instalar en el móvil |
| `puesto-servidor.json` | Entorno del servidor: prueba o producción |

## Requisitos

- Windows de 64 bits
- [.NET 10](https://dotnet.microsoft.com/download), runtime, para Logi Compass
- [.NET 8 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/8.0) para los tres puestos
- La herramienta `empg`:

```text
dotnet tool install -g empg
```

## Cómo arrancar

1. Abra **Iniciar Servidor.bat**. Primero arranca PostgreSQL en `127.0.0.1:5432`. Cuando acepta conexiones, abre el servidor. En la consola verá que Logi Compass está en marcha, con la API interna y el portal.
2. Abra **Cliente Logi.bat** e inicie sesión.
3. Abra los puestos que necesite. Apuntan a `http://127.0.0.1:5088`.
4. En el móvil, instale las APK de `android\`. Si el servidor no está en ese mismo PC, use la IP del equipo y el puerto 5088.

Cuenta de prueba. Cámbiela cuando deje de ser una prueba.

| | |
| --- | --- |
| Usuario | `admin` |
| Contraseña | `AdminLocalDev2026!` |

El primer arranque crea ese administrador y deja la base lista. No carga un catálogo inventado: los documentos se crean desde Studio y desde los puestos.

Si el puerto `5432` lo está usando otro PostgreSQL, ciérrelo y vuelva a abrir el servidor.

## SAP

La integración viene apagada. Para usarla:

1. Edite `logi\Servidor\appsettings.json`, sección `Sap`.
2. Ponga `Enabled` en `true` y rellene `BaseUrl`, usuario y contraseña, o el token.
3. Ajuste las rutas OData si su sistema no usa las de ejemplo.
4. Reinicie el servidor. En Studio, abra **Sistema → Integraciones SAP**.

## Puertos en este PC

| Puerto | Uso |
| --- | --- |
| 5432 | PostgreSQL |
| 5088 | API interna, clientes y la consulta en `http://127.0.0.1:5088/scalar` |
| 5089 | API del portal |

## Otra máquina o un VPS

Para dejar de usar solo `127.0.0.1`:

1. Copie `logi\Servidor\appsettings.Production.json.example` a `appsettings.Production.json` y rellene la base de datos, las direcciones de escucha y SAP si hace falta.
2. En `puesto-servidor.json` ponga el entorno en `Production`.
3. Cambie las cuentas de prueba y las claves que ya se hayan usado en demostraciones.
4. No abra el puerto `5432` a Internet. La API `5088` debe quedar en una red privada o en una VPN.

La guía detallada está en [despliegue en VPS](https://github.com/OtherIndieProjects/logi-compass/blob/main/docs/es/despliegue-vps.md), en el repositorio de Logi Compass.

## Licencia

El código y la licencia de cada programa están en su repositorio. Las cuentas de este paquete son de prueba: cámbielas antes de trabajar con datos reales.
