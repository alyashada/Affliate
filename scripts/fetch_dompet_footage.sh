#!/usr/bin/env bash
# Re-download the wallet video from Google Drive and make upright 1080x1920 footage (saved landscape → rotate).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p raw5 videos/dompet/assets/footage
[ -f raw5/clip1.mp4 ] || curl -sSL -o raw5/clip1.mp4 "https://drive.usercontent.google.com/download?id=1JAhu1mYq9vI2yVu3EMYNUTVCWMXxjhtz&export=download&confirm=t"
ffmpeg -v error -y -i raw5/clip1.mp4 -an -vf "transpose=1,scale=1080:1920,fps=30" -c:v libx264 -preset fast -crf 20 -g 30 -movflags +faststart videos/dompet/assets/footage/clip1.mp4
