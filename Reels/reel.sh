#!/usr/bin/env bash
# ريل بي جوري — ١٠٨٠×١٩٢٠ بشريط الهوية والترجمة المحروقة
#
# الاستخدام:
#   bash Reels/reel.sh --bg "image.jpg" --audio "voice.wav" --subs "voice.srt" --out reel.mp4
#   bash Reels/reel.sh --bg "clip.mp4" --duration 8 --out reel.mp4
#
# الخلفية صورة أو فيديو. لو مفيش صوت، حدّد --duration.

set -euo pipefail

REPO="${REPO:-$(cd "$(dirname "$0")/.." && pwd)}"
BG=""; AUDIO=""; SUBS=""; OUT="reel.mp4"; DUR=""

while [ $# -gt 0 ]; do
  case "$1" in
    --bg) BG="$2"; shift 2 ;;
    --audio) AUDIO="$2"; shift 2 ;;
    --subs) SUBS="$2"; shift 2 ;;
    --out) OUT="$2"; shift 2 ;;
    --duration) DUR="$2"; shift 2 ;;
    *) echo "خيار غير معروف: $1"; exit 1 ;;
  esac
done

[ -z "$BG" ] && { echo "محتاج خلفية: --bg \"صورة أو فيديو\""; exit 1; }

eval "$(python3 - "$REPO/Brand/brand.json" <<'PY'
import json, sys
b = json.load(open(sys.argv[1], encoding="utf-8"))
c, l, s = b["colors"], b["layout"], b["sizes"]["reel"]
print(f'ORANGE="{c["orange"]}"')
print(f'BAR_H="{l["bar_height"]}"')
lg = b.get("logos", {})
print(f'LOGO_W="{lg.get("mark_white", b["logo"])}"')
print(f'LOGO_O="{lg.get("mark_orange", b["logo"])}"')
print(f'W="{s[0]}"')
print(f'H="{s[1]}"')
PY
)"

# على الشريط البرتقالي بنستخدم المارك الأبيض، ولو مش موجود البرتقالي
LOGO_PATH="$REPO/$LOGO_W"
[ -f "$LOGO_PATH" ] || LOGO_PATH="$REPO/$LOGO_O"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if [ -z "$DUR" ]; then
  if [ -n "$AUDIO" ]; then
    DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$AUDIO")
  else
    DUR=5
  fi
fi

# شريط الهوية + الترجمة في ملف واحد (libass بيعرف يجيب الحروف الناقصة من خط تاني)
if [ -n "$SUBS" ]; then
  python3 "$REPO/Reels/make-ass.py" "$TMP/subs.ass" --subs "$SUBS" >/dev/null
else
  python3 "$REPO/Reels/make-ass.py" "$TMP/subs.ass" >/dev/null
fi

FC="[0:v]scale=${W}:${H}:force_original_aspect_ratio=increase,crop=${W}:${H},setsar=1[bg]"
FC="${FC};[bg]drawbox=x=0:y=0:w=${W}:h=${BAR_H}:color=${ORANGE}:t=fill[bar]"
LAST="[bar]"; INPUTS="-i $BG"; NEXT=1

if [ -f "$LOGO_PATH" ]; then
  INPUTS="$INPUTS -i $LOGO_PATH"
  FC="${FC};[${NEXT}:v]scale=-1:88[logo]"
  FC="${FC};${LAST}[logo]overlay=x=44:y=((${BAR_H}-88)/2):format=auto[withlogo]"
  LAST="[withlogo]"; NEXT=$((NEXT + 1))
fi

FC="${FC};${LAST}ass=$TMP/subs.ass[out]"

AUDIO_INPUT=""; AUDIO_MAP="-an"
if [ -n "$AUDIO" ]; then
  AUDIO_INPUT="-i $AUDIO"; AUDIO_MAP="-map ${NEXT}:a -c:a aac -b:a 160k"
fi

# shellcheck disable=SC2086
ffmpeg -y -loop 1 $INPUTS $AUDIO_INPUT -t "$DUR" \
  -filter_complex "$FC" -map "[out]" $AUDIO_MAP \
  -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p -movflags +faststart \
  "$OUT"

echo "خلص: $OUT"
echo "افتحه وشوفه بعينك قبل النشر."
