# Crear USB de Hydra OS con Rufus

Cuando tengas la ISO generada, puedes grabarla con Rufus desde Windows.

## ISO esperada

El script de WSL genera una ISO con nombre parecido a:

```text
hydra-os-v1-rufus.iso
```

## Pasos en Rufus

1. Abre Rufus.
2. Selecciona tu USB.
3. En "Seleccion de arranque", elige la ISO de Hydra OS.
4. Para equipos modernos, usa:
   - Esquema de particion: GPT
   - Sistema destino: UEFI
5. Para equipos antiguos, usa:
   - Esquema de particion: MBR
   - Sistema destino: BIOS o UEFI-CSM
6. Pulsa "Empezar".
7. Si Rufus pregunta entre modo ISO y modo DD, prueba primero modo ISO. Si el USB no arranca, repite en modo DD.

## Aviso

Rufus borrara el contenido del USB. Haz copia antes si tiene archivos importantes.

