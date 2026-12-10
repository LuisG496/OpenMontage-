# OpenMontage

Herramientas simples para editar y automatizar video desde la terminal, pensadas para crear contenido corto (TikTok, Reels, Shorts) incluso desde un celular Android con Termux.

Simple command-line tools to edit and automate short-form video (TikTok, Reels, Shorts), built to run even on an Android phone with Termux.

## Qué hace / Features

| Script | Qué hace |
|---|---|
| `scripts/vertical_916.sh` | Convierte cualquier video a formato vertical 9:16 (1080x1920) con fondo desenfocado. |
| `scripts/burn_subs.sh` | Quema subtítulos `.srt` dentro del video. |
| `scripts/concat_clips.sh` | Une varios clips en un solo video. |
| `scripts/extract_audio.sh` | Extrae el audio de un video a MP3. |
| `scripts/trim.sh` | Recorta un fragmento entre dos tiempos. |
| `scripts/cut_silence.sh` | Corta automáticamente los silencios (ideal para videos hablados). |

## Requisitos / Requirements

- [FFmpeg](https://ffmpeg.org/)
- Bash

En Android (Termux):

```bash
pkg update && pkg install ffmpeg git
termux-setup-storage
git clone https://github.com/LuisG496/OpenMontage-.git
cd OpenMontage-
chmod +x scripts/*.sh
```

Más detalles en [docs/termux.md](docs/termux.md).

## Uso / Usage

```bash
# Vertical 9:16 con fondo desenfocado
./scripts/vertical_916.sh input/clip.mp4 output/clip_vertical.mp4

# Subtítulos
./scripts/burn_subs.sh input/clip.mp4 input/clip.srt output/clip_subs.mp4

# Unir clips
./scripts/concat_clips.sh output/final.mp4 input/parte1.mp4 input/parte2.mp4

# Extraer audio
./scripts/extract_audio.sh input/clip.mp4 output/audio.mp3

# Recortar de 00:00:05 a 00:00:20
./scripts/trim.sh input/clip.mp4 00:00:05 00:00:20 output/recorte.mp4

# Cortar silencios (opcional: umbral dB, silencio mínimo, margen)
./scripts/cut_silence.sh input/clip.mp4 output/sin_silencios.mp4
./scripts/cut_silence.sh input/clip.mp4 output/sin_silencios.mp4 -30 0.5 0.15
```

## Estructura / Structure

```
OpenMontage-/
├── scripts/   # herramientas
├── docs/      # guías
├── input/     # tus videos originales (no se suben a GitHub)
└── output/    # resultados (no se suben a GitHub)
```

## Autor / Author

Luis E. Gaetán · [@LuisG496](https://github.com/LuisG496)
