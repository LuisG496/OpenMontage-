# Usar OpenMontage en Android con Termux

1. Instalá **Termux** desde F-Droid (la versión de Play Store está desactualizada).
2. Abrí Termux y ejecutá:
   ```bash
   pkg update && pkg install ffmpeg git
   termux-setup-storage
   ```
   Aceptá el permiso de almacenamiento.
3. Cloná el repo:
   ```bash
   git clone https://github.com/LuisG496/OpenMontage-.git
   cd OpenMontage-
   chmod +x scripts/*.sh
   ```
4. Tus videos del celular están en `~/storage/dcim/Camera` o `~/storage/downloads`. Ejemplo:
   ```bash
   ./scripts/vertical_916.sh ~/storage/dcim/Camera/video.mp4 ~/storage/downloads/video_vertical.mp4
   ```
5. El resultado aparece en la carpeta Descargas de tu celular, listo para subir.
