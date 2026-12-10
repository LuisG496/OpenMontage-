#!/usr/bin/env bash
# Recorta un fragmento entre dos tiempos (HH:MM:SS).
# Uso: trim.sh entrada.mp4 inicio fin salida.mp4
set -euo pipefail
[ $# -eq 4 ] || { echo "Uso: $0 entrada.mp4 inicio fin salida.mp4"; exit 1; }
ffmpeg -y -ss "$2" -to "$3" -i "$1" -c:v libx264 -preset veryfast -crf 23 -c:a aac -movflags +faststart "$4"
