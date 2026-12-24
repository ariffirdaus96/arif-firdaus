#!/bin/bash
# Installs yt-dlp, Whisper, HyperFrames and Three.js, plus FFmpeg when it is missing (Debian/Ubuntu).
# Needs Python 3 with pip, and Node.js 22.19 or newer.
# The HyperFrames skills are already in .claude/skills.
set -e
if ! command -v ffmpeg >/dev/null; then
  apt-get update && apt-get install -y ffmpeg
fi
pip install -q yt-dlp faster-whisper whisper-ctranslate2
npm install -g hyperframes three
hyperframes telemetry disable
