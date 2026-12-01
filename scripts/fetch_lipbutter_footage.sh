#!/usr/bin/env bash
# Re-download the Dherbs lip butter video from Google Drive and make upright 1080x1920 footage (saved landscape → rotate).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p raw9 videos/lip-butter/assets/footage
[ -f raw9/clip1.mp4 ] || curl -sSL -o raw9/clip1.mp4 "https://drive.usercontent.google.com/download?id=1Qa9zi-C0No3lDncrVFQ1eGXtRFzFKSqd&export=download&confirm=t"
ffmpeg -v error -y -i raw9/clip1.mp4 -an -vf "transpose=1,scale=1080:1920,fps=30" -c:v libx264 -preset fast -crf 20 -g 30 -movflags +faststart videos/lip-butter/assets/footage/clip1.mp4
