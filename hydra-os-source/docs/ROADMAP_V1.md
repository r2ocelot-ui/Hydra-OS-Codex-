# Roadmap v1

## Fase 0: Base limpia

- Crear repo con estructura reproducible.
- Definir base Debian estable con KDE Plasma.
- Declarar paquetes por area: core, escritorio, productividad, gaming.
- Incluir configuracion inicial de Plasma y Calamares.
- Documentar como construir y validar.

## Fase 1: Primera ISO arrancable

- Construir ISO amd64.
- Confirmar arranque en BIOS y UEFI.
- Confirmar sesion live con KDE Plasma.
- Confirmar red, audio, idioma espanol y teclado.
- Confirmar que Calamares abre desde el escritorio.

## Fase 2: Instalacion

- Probar instalacion en disco limpio.
- Probar instalacion con UEFI.
- Probar instalacion con BIOS/Legacy.
- Verificar que SDDM arranca despues de instalar.
- Verificar usuario, zona horaria, locales y teclado.

## Fase 3: Experiencia Hydra

- Ajustar tema visual sin copiar Windows.
- Barra inferior y menu de aplicaciones familiar.
- Doble clic por defecto.
- Accesos directos esenciales.
- Fondo, branding e iconos propios.
- Pantalla de bienvenida simple.

## Fase 4: Hardware y multimedia

- Firmware comun.
- Microcodigos Intel/AMD.
- Codecs multimedia.
- Impresion y escaneo.
- Bluetooth.
- Gestion grafica de drivers cuando sea posible.

## Fase 5: Gaming y workstation

- Vulkan y Mesa.
- GameMode.
- MangoHud.
- Lutris.
- Steam como paquete opcional si la licencia/repositorio lo permite.
- Flatpak y Flathub preparado para apps modernas.

## Criterio de salida v1

Hydra OS v1 esta lista cuando:

- La ISO arranca en UEFI y BIOS.
- La sesion live carga KDE Plasma.
- Calamares instala correctamente en disco limpio.
- El sistema instalado arranca sin intervencion manual.
- Red, audio, idioma, teclado y actualizaciones funcionan.
- La seleccion de apps es util sin estar inflada.
- El look es familiar, moderno y legalmente propio.

