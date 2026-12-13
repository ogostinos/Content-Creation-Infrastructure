#!/usr/bin/env bash
# إزالة خلفية صورة باستخدام rembg (MIT)
# الاستخدام: bash 01-remove-background.sh "photo.jpg" [الناتج]

set -euo pipefail

INPUT="${1:-}"
OUT="${2:-}"

if [ -z "$INPUT" ]; then
  echo "استخدم: bash 01-remove-background.sh \"الصورة\" [الناتج]"
  exit 1
fi

if [ -z "$OUT" ]; then
  OUT="${INPUT%.*}.png"
fi

# لو rembg مش منصّبة: pip install rembg
rembg i "$INPUT" "$OUT"

echo "خلص: $OUT (خلفية شفافة)"
echo "الأداة: https://github.com/danielgatis/rembg"
