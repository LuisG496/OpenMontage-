#!/usr/bin/env bash
# Une varios clips (re-codifica para que funcione aunque tengan formatos distintos).
# Uso: concat_clips.sh salida.mp4 clip1.mp4 clip2.mp4 [...]
set -euo pipefail
[ $# -ge 3 ] || { echo "Uso: $0 salida.mp4 clip1.mp4 clip2.mp4 [...]"; exit 1; }
out="$1"; shift
inputs=(); filter=""; i=0
for f in "$@"; do
  inputs+=(-i "$f")
  filter+="[$i:v]scale=1080:1920:force_original_aspect_ratio=decrease,pad=1080:1920:(ow-iw)/2:(oh-ih)/2,setsar=1,fps=30[v$i];[$i:a]aresample=44100[a$i];"
  i=$((i+1))
done
for ((j=0; j<i; j++)); do filter+="[v$j][a$j]"; done
filter+="concat=n=$i:v=1:a=1[v][a]"
ffmpeg -y "${inputs[@]}" -filter_complex "$filter" -map "[v]" -map "[a]" \
-c:v libx264 -preset veryfast -crf 23 -c:a aac -b:a 128k -movflags +faststart "$out"
