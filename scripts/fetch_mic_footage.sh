#!/usr/bin/env bash
# Re-download the wireless mic video from Google Drive and make upright 1080x1920 footage (saved landscape → rotate).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p raw6 videos/mic/assets/footage
[ -f raw6/clip1.mp4 ] || curl -sSL -o raw6/clip1.mp4 "https://drive.usercontent.google.com/download?id=19ciKjrjfAj0LxO7d69LkaZunbWOpYJbw&export=download&confirm=t"
ffmpeg -v error -y -i raw6/clip1.mp4 -an -vf "transpose=1,scale=1080:1920,fps=30" -c:v libx264 -preset fast -crf 20 -g 30 -movflags +faststart videos/mic/assets/footage/clip1.mp4
