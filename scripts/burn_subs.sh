#!/usr/bin/env bash
# Quema subtítulos .srt dentro del video.
# Uso: burn_subs.sh entrada.mp4 subtitulos.srt salida.mp4
set -euo pipefail
[ $# -eq 3 ] || { echo "Uso: $0 entrada.mp4 subtitulos.srt salida.mp4"; exit 1; }
ffmpeg -y -i "$1" -vf "subtitles='$2':force_style='FontSize=14,Outline=2,Alignment=2,MarginV=60'" \
-c:v libx264 -preset veryfast -crf 23 -c:a copy -movflags +faststart "$3"
