#!/usr/bin/env bash
# Installs every skill in this repo into Codex's user skills folder.
# Usage (inside a Codex web environment setup script):
#   bash install.sh            # skills only
#   WITH_TOOLS=1 bash install.sh   # skills + ffmpeg, yt-dlp, whisper
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
DEST="${HOME}/.agents/skills"

mkdir -p "$DEST"
cp -r "$HERE"/skills/* "$DEST"/
echo "Installed $(ls -1 "$DEST" | wc -l) skills into $DEST"

if [ "${WITH_TOOLS:-0}" = "1" ]; then
  if command -v apt-get >/dev/null 2>&1; then
    (sudo -n true 2>/dev/null && SUDO=sudo) || SUDO=""
    $SUDO apt-get update -y && $SUDO apt-get install -y ffmpeg
  fi
  pip install -q -U yt-dlp openai-whisper || true
fi
