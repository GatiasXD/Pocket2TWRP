# TWRP para Samsung Galaxy Pocket 2 (SM-G110M, pocket23g / SC7715A)

Árbol de dispositivo + workflow de GitHub Actions. NO está probado en el teléfono.

## Compilar
1. Creá un repositorio en GitHub y subí TODO el contenido de esta carpeta (incluida `.github`).
2. Pestaña **Actions** -> "Build TWRP" -> **Run workflow**.
3. Cuando termine (1 a 3 horas), bajá el artifact `twrp-pocket23g`: trae `recovery.img` y `twrp-pocket23g.tar.md5`.

## Antes de flashear (importante)
- RECOVERY es `mmcblk0p21` (16 MB), ya verificado en el equipo; `recovery.img` debe pesar menos de 16 MB.
- Guardá tu `recovery.img` stock para poder volver atrás.

## Flashear
Odin -> modo Download -> pestaña AP -> `twrp-pocket23g.tar.md5`. Desmarcá "Auto Reboot".
Al terminar, reiniciá directo a recovery (Vol+ + Home + Encendido).

## Ajustes pendientes de probar en el equipo
- Formato de pixel / colores de pantalla (`TARGET_RECOVERY_PIXEL_FORMAT`).
- Brillo máximo (`cat /sys/class/backlight/sprd_backlight/max_brightness`).
- Dónde está el almacenamiento interno (ahora solo se define la microSD).
