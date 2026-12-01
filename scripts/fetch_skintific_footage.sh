#!/usr/bin/env bash
# Re-download the Skintific spray video from Google Drive and make upright 1080x1920 footage (saved landscape → rotate).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p raw8 videos/skintific/assets/footage
[ -f raw8/clip1.mp4 ] || curl -sSL -o raw8/clip1.mp4 "https://drive.usercontent.google.com/download?id=1Qr8BESfMqWycYRTeUUgjoNizi2779_Xd&export=download&confirm=t"
ffmpeg -v error -y -i raw8/clip1.mp4 -an -vf "transpose=1,scale=1080:1920,fps=30" -c:v libx264 -preset fast -crf 20 -g 30 -movflags +faststart videos/skintific/assets/footage/clip1.mp4
