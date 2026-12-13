#!/usr/bin/env bash
# تنضيف الصوت وتوحيد مستواه باستخدام FFmpeg (LGPL-2.1+)
# الاستخدام: bash 02-clean-audio.sh "raw.wav"

set -euo pipefail

INPUT="${1:-}"
OUT="${2:-clean.wav}"

if [ -z "$INPUT" ]; then
  echo "استخدم: bash 02-clean-audio.sh \"ملف_الصوت\" [الناتج]"
  exit 1
fi

# highpass: بيشيل دوشة التكييف والمروحة (تحت 80 هرتز)
# lowpass: بيشيل الصفير والترددات العالية المزعجة
# loudnorm: بيوحّد مستوى الصوت على مستوى مناسب للنشر
ffmpeg -y -i "$INPUT" \
  -af "highpass=f=80,lowpass=f=12000,loudnorm=I=-16:TP=-1.5:LRA=11" \
  -ar 48000 -ac 1 \
  "$OUT"

echo "خلص: $OUT"
echo "لو لسه فيه دوشة، استخدم DeepFilterNet: https://github.com/Rikorose/DeepFilterNet"
