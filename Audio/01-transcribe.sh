#!/usr/bin/env bash
# تحويل الكلام لمكتوب باستخدام Whisper (MIT)
# الاستخدام: bash 01-transcribe.sh "ملف_الصوت" [اللغة]
# مثال: bash 01-transcribe.sh "interview.mp3" ar

set -euo pipefail

INPUT="${1:-}"
LANG="${2:-ar}"
OUTDIR="${3:-out}"

if [ -z "$INPUT" ]; then
  echo "استخدم: bash 01-transcribe.sh \"ملف_الصوت\" [اللغة]"
  exit 1
fi

mkdir -p "$OUTDIR"

# whisper: أداة OpenAI المفتوحة المصدر — https://github.com/openai/whisper
# لو مش منصّبة: pip install -U openai-whisper
# موديلات: tiny / base / small / medium / large
# medium توازن كويس بين الدقة والسرعة للعربي
whisper "$INPUT" \
  --model medium \
  --language "$LANG" \
  --task transcribe \
  --output_format srt \
  --output_dir "$OUTDIR"

echo "خلص. الملفات في مجلد: $OUTDIR"
echo "نصيحة: راجع الترجمة بالعين قبل ما تحرقها على الفيديو."
