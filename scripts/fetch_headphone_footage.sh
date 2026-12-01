#!/usr/bin/env bash
# Re-download the headphone video from Google Drive and make upright 1080x1920 footage (saved landscape → rotate).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p raw7 videos/headphone/assets/footage
[ -f raw7/clip1.mp4 ] || curl -sSL -o raw7/clip1.mp4 "https://drive.usercontent.google.com/download?id=1S_nDQPJEgQE8xllugzbGX2ML8OadBgBi&export=download&confirm=t"
ffmpeg -v error -y -i raw7/clip1.mp4 -an -vf "transpose=1,scale=1080:1920,fps=30" -c:v libx264 -preset fast -crf 20 -g 30 -movflags +faststart videos/headphone/assets/footage/clip1.mp4
