# Realidad tecnica: "desde cero" y sin depender de otro OS

Hay dos cosas distintas:

## 1. Lo que vive el usuario final

El usuario final no debe necesitar instalar Debian, Kubuntu, Windows, una maquina virtual ni ningun sistema previo para usar Hydra OS. Debe poder:

1. Descargar la ISO de Hydra OS.
2. Crear un USB arrancable.
3. Arrancar el PC desde el USB.
4. Instalar Hydra OS con Calamares.
5. Reiniciar y usar Hydra OS instalado en disco.

Ese es el objetivo correcto para la v1.

## 2. Como se fabrica la ISO

Una ISO Linux no aparece de la nada. Para construirla hace falta una herramienta de fabricacion: `live-build`, `debootstrap`, `apt`, `squashfs-tools`, `xorriso` y utilidades similares. Esas herramientas corren en un entorno Linux.

Eso significa que el proyecto necesita una de estas opciones para compilar:

- Una maquina Debian/Ubuntu dedicada a builds.
- Un servidor CI Linux.
- Un VPS o servidor de compilacion.
- WSL2 solo para desarrollo preliminar, aunque para ISOs completas es mejor un Linux real.

Esto no contradice el objetivo. El usuario final recibe una ISO independiente. La maquina de build solo es el taller donde se fabrica.

## Enfoque limpio elegido

Este repo usa `live-build` para generar el sistema desde repositorios Debian. No parte de una ISO de Kubuntu ya hecha, no necesita instalar Kubuntu antes y no depende de una maquina virtual como producto final.

Ventajas:

- Construccion reproducible.
- Paquetes declarados en listas.
- Personalizacion visible en archivos versionables.
- Menos deuda tecnica que remasterizar una instalacion manual.

Limites:

- Hay que probar cada ISO en hardware real y en al menos una VM de validacion.
- Calamares requiere configuracion cuidadosa para particionado, UEFI/BIOS y bootloader.
- Drivers propietarios y gaming deben manejarse con prudencia para no romper estabilidad.

