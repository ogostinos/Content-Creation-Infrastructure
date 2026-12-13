#!/usr/bin/env bash
# وصفة صورة للنشر: إزالة خلفية + مقاس المنصة
#
# الاستخدام: bash image-post.sh "photo.jpg" [square|story|wide]

set -euo pipefail

INPUT="${1:-}"
SHAPE="${2:-square}"

if [ -z "$INPUT" ]; then
  echo "استخدم: bash image-post.sh \"الصورة\" [square|story|wide]"
  exit 1
fi

case "$SHAPE" in
  square) SIZE="1080:1080" ;;   # بوست مربع
  story)  SIZE="1080:1920" ;;   # ستوري / ريلز
  wide)   SIZE="1920:1080" ;;   # يوتيوب
  *) echo "المقاس لازم يكون square أو story أو wide"; exit 1 ;;
esac

# مسار مجلد المستودع على جهازك — غيّره لو حطيته في مكان تاني
REPO="$HOME/Content-Creation-Infrastructure"

echo "١/٢ إزالة الخلفية..."
bash "$REPO/Visuals/01-remove-background.sh" "$INPUT" cutout.png

echo "٢/٢ تجهيز المقاس..."
ffmpeg -y -i cutout.png \
  -vf "scale=${SIZE}:force_original_aspect_ratio=decrease,pad=${SIZE}:(ow-iw)/2:(oh-ih)/2:white" \
  -q:v 2 "post_${SHAPE}.jpg"

echo "خلص: post_${SHAPE}.jpg"
