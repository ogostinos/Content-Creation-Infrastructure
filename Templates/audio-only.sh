#!/usr/bin/env bash
# وصفة صوت بس: نص → تعليق صوتي نضيف
#
# عدّل المتغيرات دي بس، وبعدين: bash audio-only.sh

set -euo pipefail

SCRIPT_FILE="script.txt"
VOICE_MODEL="voices/ar.onnx"
OUTPUT="voice_final.wav"

# مسار مجلد المستودع على جهازك — غيّره لو حطيته في مكان تاني
REPO="$HOME/Content-Creation-Infrastructure"

echo "١/٢ تعليق صوتي..."
bash "$REPO/Audio/03-tts.sh" "$SCRIPT_FILE" "$VOICE_MODEL" voice_raw.wav

echo "٢/٢ تنضيف..."
bash "$REPO/Audio/02-clean-audio.sh" voice_raw.wav "$OUTPUT"

echo "خلص: $OUTPUT"
