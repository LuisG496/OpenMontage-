#!/usr/bin/env bash
# Extrae el audio de un video a MP3.
# Uso: extract_audio.sh entrada.mp4 salida.mp3
set -euo pipefail
[ $# -eq 2 ] || { echo "Uso: $0 entrada.mp4 salida.mp3"; exit 1; }
ffmpeg -y -i "$1" -vn -c:a libmp3lame -q:a 2 "$2"
