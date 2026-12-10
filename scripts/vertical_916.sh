#!/usr/bin/env bash
# Convierte un video a 9:16 (1080x1920) con fondo desenfocado.
# Uso: vertical_916.sh entrada.mp4 salida.mp4
set -euo pipefail
[ $# -eq 2 ] || { echo "Uso: $0 entrada.mp4 salida.mp4"; exit 1; }
ffmpeg -y -i "$1" -filter_complex \
"[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=20:5[bg];\
[0:v]scale=1080:1920:force_original_aspect_ratio=decrease[fg];\
[bg][fg]overlay=(W-w)/2:(H-h)/2,format=yuv420p" \
-c:v libx264 -preset veryfast -crf 23 -c:a aac -b:a 128k -movflags +faststart "$2"
