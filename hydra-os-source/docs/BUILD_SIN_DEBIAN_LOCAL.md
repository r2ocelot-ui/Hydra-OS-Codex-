# Construir la ISO sin instalar Debian localmente

La alternativa limpia es usar GitHub Actions. Tu PC no instala Debian: GitHub crea una maquina temporal, construye la ISO y te la deja como descarga.

## Requisitos

- Cuenta de GitHub.
- Este proyecto subido a un repositorio.
- GitHub Actions habilitado en el repositorio.

## Pasos

1. Crea un repositorio nuevo en GitHub.
2. Sube todos los archivos de este proyecto.
3. En GitHub, entra en la pestana "Actions".
4. Selecciona "Build Hydra OS ISO".
5. Pulsa "Run workflow".
6. Deja:
   - `image_name`: `hydra-os-v1-rufus`
   - `suite`: `trixie`
7. Pulsa "Run workflow" otra vez para confirmar.
8. Espera a que termine. Puede tardar bastante.
9. En la pagina del workflow terminado, baja a "Artifacts".
10. Descarga `hydra-os-v1-rufus.iso`.

## Despues

Graba la ISO con Rufus siguiendo:

```text
docs/CREAR_USB_RUFUS.md
```

## Notas

- El artefacto se conserva 14 dias.
- La ISO puede pesar varios GB.
- Si GitHub corta la build por tiempo, conviene usar un VPS o servidor Linux de build.
- Esta via no instala Debian en tu PC, pero si usa Debian temporalmente dentro de GitHub para fabricar la ISO.

