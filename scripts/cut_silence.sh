#!/usr/bin/env bash
# Corta automáticamente los silencios de un video.
# Uso: cut_silence.sh entrada.mp4 salida.mp4 [umbral_dB] [duracion_min_seg] [margen_seg]
#   umbral_dB: volumen considerado silencio (por defecto -35)
#   duracion_min_seg: silencio mínimo a cortar (por defecto 0.6)
#   margen_seg: aire que se deja antes y después de cada corte (por defecto 0.1)
set -euo pipefail
[ $# -ge 2 ] || { echo "Uso: $0 entrada.mp4 salida.mp4 [umbral_dB] [duracion_min_seg] [margen_seg]"; exit 1; }
in="$1"; out="$2"; th="${3:--35}"; dur="${4:-0.6}"; pad="${5:-0.1}"

total=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$in")

# Detecta silencios y arma los tramos con voz a conservar.
keep=$(ffmpeg -hide_banner -nostats -i "$in" -af "silencedetect=noise=${th}dB:d=${dur}" -f null - 2>&1 |
  awk -v total="$total" -v pad="$pad" '
    BEGIN { n=0 }
    /silence_start/ { for (i=1;i<=NF;i++) if ($i=="silence_start:") s=$(i+1); starts[n]=s }
    /silence_end/   { for (i=1;i<=NF;i++) if ($i=="silence_end:") e=$(i+1); ends[n]=e; n++ }
    END {
      cur=0; out=""
      for (i=0;i<n;i++) {
        a=cur; b=starts[i]+pad; if (b>total) b=total
        if (b-a>0.05) out=out sprintf("between(t,%.3f,%.3f)+", a, b)
        cur=ends[i]-pad; if (cur<0) cur=0
      }
      if (total-cur>0.05) out=out sprintf("between(t,%.3f,%.3f)+", cur, total)
      sub(/\+$/, "", out); print out
    }')

if [ -z "$keep" ]; then echo "No se encontró audio con voz para conservar."; exit 1; fi

ffmpeg -y -i "$in" \
  -vf "select='${keep}',setpts=N/FRAME_RATE/TB" \
  -af "aselect='${keep}',asetpts=N/SR/TB" \
  -c:v libx264 -preset veryfast -crf 23 -c:a aac -b:a 128k -movflags +faststart "$out"

new=$(ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 "$out")
printf "Listo: %.1f s -> %.1f s\n" "$total" "$new"
