#!/usr/bin/env bash
# Génère une vidéo YouTube (image fixe + audio) prête à l'upload.
#
# Usage :  ./make_video.sh <cover.png> <audio.mp3|wav> [sortie.mp4]
# Exemple : ../../tools/make_video.sh cover.png beat_tagged.mp3 beat.mp4
#
# Nécessite ffmpeg (https://ffmpeg.org).
set -euo pipefail

cover="${1:?Usage: make_video.sh <cover> <audio> [sortie.mp4]}"
audio="${2:?Usage: make_video.sh <cover> <audio> [sortie.mp4]}"
out="${3:-beat.mp4}"

command -v ffmpeg >/dev/null 2>&1 || { echo "❌ ffmpeg introuvable. Installe-le d'abord."; exit 1; }

ffmpeg -loop 1 -i "$cover" -i "$audio" \
  -c:v libx264 -tune stillimage -c:a aac -b:a 320k \
  -pix_fmt yuv420p -shortest "$out"

echo "✅ Vidéo prête : $out"
