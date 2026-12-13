#!/usr/bin/env bash
# حرق الترجمة على الفيديو باستخدام FFmpeg (LGPL-2.1+)
# الاستخدام: bash 01-subtitles.sh "video.mp4" "subs.srt" [الناتج]

set -euo pipefail

VIDEO="${1:-}"
SUBS="${2:-}"
OUT="${3:-}"

if [ -z "$VIDEO" ] || [ -z "$SUBS" ]; then
  echo "استخدم: bash 01-subtitles.sh \"الفيديو\" \"ملف_الترجمة.srt\" [الناتج]"
  exit 1
fi

if [ -z "$OUT" ]; then
  OUT="${VIDEO%.*}_subtitled.mp4"
fi

# force_style: الخط والمقاس والحدود. غيّر FontName لو عايز خط تاني مثبت على الجهاز.
ffmpeg -y -i "$VIDEO" \
  -vf "subtitles=${SUBS}:force_style='FontName=Cairo,FontSize=20,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,BorderStyle=1,Outline=2,Shadow=0,MarginV=40'" \
  -c:v libx264 -preset veryfast -crf 20 \
  -c:a copy \
  "$OUT"

echo "خلص: $OUT"
