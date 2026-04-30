# Hydra OS

Hydra OS es una distribucion Linux basada en Debian con KDE Plasma, pensada para usuarios normales, gaming, ofimatica y workstation. La v1 busca una experiencia familiar para usuarios de Windows sin copiar marcas, iconografia protegida ni elementos propietarios.

## Objetivo v1

- ISO instalable y arrancable desde USB.
- Escritorio KDE Plasma preconfigurado.
- Barra inferior, menu de aplicaciones y flujo visual familiar.
- Instalador grafico Calamares.
- Apps esenciales preinstaladas.
- Buen soporte para drivers, gaming, multimedia y productividad.
- Scripts simples, legibles y documentados.

## Principio clave

Hydra OS no debe requerir que el usuario instale Debian, Kubuntu u otro sistema antes. La meta es una ISO propia que arranque en hardware real y permita instalar Hydra OS directamente.

Para construir la ISO, en cambio, si hace falta una maquina de construccion con Linux o un CI Linux. Eso no es una dependencia del usuario final: es la herramienta de fabricacion de la ISO. El enfoque limpio de este repo evita remasterizar una instalacion existente.

## Estructura

```text
.
|-- config/                         # Configuracion de live-build
|   |-- includes.chroot/             # Archivos que entran dentro del sistema final
|   `-- package-lists/               # Paquetes preinstalados
|-- docs/                            # Decisiones, limitaciones y roadmap
|-- scripts/                         # Scripts de construccion y validacion
|-- Makefile                         # Atajos para Linux
`-- README.md
```

## Construccion de ISO

En una maquina Debian/Ubuntu limpia:

```bash
sudo scripts/install-build-deps.sh
scripts/build-iso.sh
```

Variables utiles:

```bash
HYDRA_SUITE=trixie scripts/build-iso.sh
HYDRA_ARCH=amd64 scripts/build-iso.sh
HYDRA_IMAGE_NAME=hydra-os-v1 scripts/build-iso.sh
```

El resultado esperado sera una imagen `.iso` generada por `live-build` en la raiz del proyecto.

Desde Windows con WSL Debian/Ubuntu ya instalado:

```powershell
powershell -ExecutionPolicy Bypass -File scripts\build-iso-wsl.ps1
```

Sin instalar Debian localmente, usa GitHub Actions:

```text
docs/BUILD_SIN_DEBIAN_LOCAL.md
```

Guia para grabarla: [docs/CREAR_USB_RUFUS.md](docs/CREAR_USB_RUFUS.md).

## Validacion rapida desde Windows

Este repo incluye una validacion basica que no construye la ISO:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/validate-tree.ps1
```

## Estado

Base inicial del proyecto. Todavia queda probar el build completo en un host Linux, ajustar Calamares en hardware/VM de test, firmar decisiones de marca y cerrar la seleccion final de paquetes.
