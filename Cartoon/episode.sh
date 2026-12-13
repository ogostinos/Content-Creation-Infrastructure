#!/usr/bin/env bash
# حلقة كرتون بي جوري — صور مشاهد + صوت + موسيقى → فيديو بهوية بي جوري
#
# الاستخدام:
#   bash Cartoon/episode.sh --scenes scenes/ --voice voice.wav --music music.mp3 \
#                           --subs voice.srt --out episode.mp4
#
# الصور بتترتب بالاسم (01.png, 02.png, ...). مدة كل مشهد = مدة الصوت ÷ عدد الصور.
# الموسيقى اختيارية وبتتحط تحت الصوت بمستوى واطي.

set -euo pipefail

REPO="${REPO:-$(cd "$(dirname "$0")/.." && pwd)}"
SCENES=""; VOICE=""; MUSIC=""; SUBS=""; OUT="episode.mp4"; MUSIC_VOL="0.12"

while [ $# -gt 0 ]; do
  case "$1" in
    --scenes) SCENES="$2"; shift 2 ;;
    --voice) VOICE="$2"; shift 2 ;;
    --music) MUSIC="$2"; shift 2 ;;
    --subs) SUBS="$2"; shift 2 ;;
    --out) OUT="$2"; shift 2 ;;
    *) echo "خيار غير معروف: $1"; exit 1 ;;
  esac
done

[ -z "$SCENES" ] && { echo "محتاج مجلد المشاهد: --scenes \"scenes/\""; exit 1; }
[ -z "$VOICE" ] && { echo "محتاج الصوت: --voice \"voice.wav\""; exit 1; }

eval "$(python3 - "$REPO/Brand/brand.json" <<'PY'
import json, sys
b = json.load(open(sys.argv[1], encoding="utf-8"))
c, l, s = b["colors"], b["layout"], b["sizes"]["reel"]
print(f'ORANGE="{c["orange"]}"')
print(f'BAR_H="{l["bar_height"]}"')
print(f'W="{s[0]}"')
print(f'H="{s[1]}"')
PY
)"

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

DUR=$(ffprobe -v error -show_entries format=duration -of csv=p=0 "$VOICE")
COUNT=$(find "$SCENES" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) | wc -l)
[ "$COUNT" -eq 0 ] && { echo "مفيش صور في: $SCENES"; exit 1; }
PER=$(python3 -c "print(f'{$DUR/$COUNT:.3f}')")

: > "$TMP/list.txt"
while IFS= read -r img; do
  printf "file '%s'\nduration %s\n" "$(realpath "$img")" "$PER" >> "$TMP/list.txt"
done < <(find "$SCENES" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' \) | sort)

if [ -n "$SUBS" ]; then
  python3 "$REPO/Reels/make-ass.py" "$TMP/ass.ass" --subs "$SUBS" >/dev/null
else
  python3 "$REPO/Reels/make-ass.py" "$TMP/ass.ass" >/dev/null
fi

FC="[0:v]scale=${W}:${H}:force_original_aspect_ratio=increase,crop=${W}:${H},setsar=1[bg]"
FC="${FC};[bg]drawbox=x=0:y=0:w=${W}:h=${BAR_H}:color=${ORANGE}:t=fill[bar]"
FC="${FC};[bar]ass=$TMP/ass.ass[vout]"

INPUTS="-f concat -safe 0 -i $TMP/list.txt -i $VOICE"
AMAP='-map 1:a -c:a aac -b:a 160k'
if [ -n "$MUSIC" ]; then
  INPUTS="$INPUTS -stream_loop -1 -i $MUSIC"
  FC="${FC};[1:a]volume=1.0[voice];[2:a]volume=${MUSIC_VOL}[bed];[voice][bed]amix=inputs=2:duration=first:dropout_transition=2[aout]"
  AMAP='-map [aout] -c:a aac -b:a 160k'
fi

# shellcheck disable=SC2086
ffmpeg -y $INPUTS -t "$DUR" \
  -filter_complex "$FC" -map "[vout]" $AMAP \
  -c:v libx264 -preset veryfast -crf 20 -pix_fmt yuv420p -movflags +faststart \
  "$OUT"

echo "خلص: $OUT ($COUNT مشهد، $PER ثانية للمشهد)"
echo "افتحه وشوفه بعينك قبل النشر."
