#!/usr/bin/env bash
# إعلان بي جوري — ١٠٨٠×١٣٥٠ (بوستات فيسبوك وانستجرام)
#
# الاستخدام:
#   bash Ads/ad.sh --bg "photo.jpg" --headline "التسجيل مفتوح" --out ad.png
#   bash Ads/ad.sh --headline "التسجيل مفتوح" --color navy --out ad.png

set -euo pipefail

REPO="${REPO:-$(cd "$(dirname "$0")/.." && pwd)}"
BG=""; HEAD=""; OUT="ad.png"; COLOR="cream"

while [ $# -gt 0 ]; do
  case "$1" in
    --bg) BG="$2"; shift 2 ;;
    --headline) HEAD="$2"; shift 2 ;;
    --out) OUT="$2"; shift 2 ;;
    --color) COLOR="$2"; shift 2 ;;
    *) echo "خيار غير معروف: $1"; exit 1 ;;
  esac
done

[ -z "$HEAD" ] && { echo "محتاج عنوان: --headline \"...\""; exit 1; }

eval "$(python3 - "$REPO/Brand/brand.json" "$COLOR" <<'PY'
import json, sys
b = json.load(open(sys.argv[1], encoding="utf-8"))
c, l, s = b["colors"], b["layout"], b["sizes"]["ad"]
key = sys.argv[2] if sys.argv[2] in c else "cream"
print(f'BGCOLOR="{c[key]}"')
print(f'ORANGE="{c["orange"]}"')
print(f'BAR_H="{l["bar_height"]}"')
print(f'W="{s[0]}"')
print(f'H="{s[1]}"')
print(f'URL="{b["url"]}"')
lg = b.get("logos", {})
print(f'WM="{lg.get("wordmark_white", "")}"')
print(f'MK="{lg.get("mark_white", "")}"')
PY
)"

TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
python3 "$REPO/Reels/make-ass.py" "$TMP/ad.ass" --canvas ad --headline "$HEAD" --cta "$URL" >/dev/null

if [ -n "$BG" ]; then
  INPUT="-i $BG"
  SRC="[0:v]scale=${W}:${H}:force_original_aspect_ratio=increase,crop=${W}:${H},setsar=1[bg]"
else
  INPUT="-f lavfi -i color=c=${BGCOLOR}:s=${W}x${H}"
  SRC="[0:v]setsar=1[bg]"
fi

# اللوجو على الشريط البرتقالي: الووردمارك الأبيض، ولو مش موجود المارك الأبيض
LOGO_FILE=""
[ -n "$WM" ] && [ -f "$REPO/$WM" ] && LOGO_FILE="$REPO/$WM" && LOGO_H=56
[ -z "$LOGO_FILE" ] && [ -n "$MK" ] && [ -f "$REPO/$MK" ] && LOGO_FILE="$REPO/$MK" && LOGO_H=76

if [ -n "$LOGO_FILE" ]; then
  ffmpeg -y $INPUT -i "$LOGO_FILE" -frames:v 1 \
    -filter_complex "${SRC};[bg]drawbox=x=0:y=0:w=${W}:h=${BAR_H}:color=${ORANGE}:t=fill[bar];[1:v]scale=-1:${LOGO_H}[lg];[bar][lg]overlay=x=44:y=((${BAR_H}-${LOGO_H})/2):format=auto[withlg];[withlg]ass=$TMP/ad.ass[out]" \
    -map "[out]" "$OUT"
else
  ffmpeg -y $INPUT -frames:v 1 \
    -filter_complex "${SRC};[bg]drawbox=x=0:y=0:w=${W}:h=${BAR_H}:color=${ORANGE}:t=fill[bar];[bar]ass=$TMP/ad.ass[out]" \
    -map "[out]" "$OUT"
fi

echo "خلص: $OUT"
echo "افتحه وشوفه بعينك قبل النشر."
