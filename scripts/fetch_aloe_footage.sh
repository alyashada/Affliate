#!/usr/bin/env bash
# Re-download the aloe vera video from Google Drive and make upright 1080x1920 footage (saved landscape → rotate).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p raw4 videos/aloe-vera/assets/footage
[ -f raw4/clip1.mp4 ] || curl -sSL -o raw4/clip1.mp4 "https://drive.usercontent.google.com/download?id=1F7zd4CTXfvyLnkn_hCXnmBanpmG143yt&export=download&confirm=t"
ffmpeg -v error -y -i raw4/clip1.mp4 -an -vf "transpose=1,scale=1080:1920,fps=30" -c:v libx264 -preset fast -crf 20 -g 30 -movflags +faststart videos/aloe-vera/assets/footage/clip1.mp4
