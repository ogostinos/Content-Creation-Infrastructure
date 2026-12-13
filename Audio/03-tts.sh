#!/usr/bin/env bash
# تعليق صوتي من نص باستخدام Piper (GPL-3.0)
# الاستخدام: bash 03-tts.sh "script.txt" [مسار_الموديل] [الناتج]
# مثال: bash 03-tts.sh "script.txt" voices/ar_JO-kareem-medium.onnx voice.wav

set -euo pipefail

TEXT_FILE="${1:-}"
MODEL="${2:-}"
OUT="${3:-voice.wav}"

if [ -z "$TEXT_FILE" ]; then
  echo "استخدم: bash 03-tts.sh \"ملف_النص\" [مسار_الموديل] [الناتج]"
  exit 1
fi

if [ -z "$MODEL" ] || [ ! -f "$MODEL" ]; then
  echo "محتاج ملف صوت (موديل) بصيغة .onnx."
  echo "نزّل صوت عربي مرة واحدة من صفحة الأصوات، وحط مساره في الأمر."
  echo "الأداة: https://github.com/OHF-Voice/piper1-gpl"
  echo "الأصوات: https://huggingface.co/rhasspy/piper-voices"
  exit 1
fi

# النص بيتقرأ من الملف وبيتبعت للأداة
cat "$TEXT_FILE" | piper --model "$MODEL" --output_file "$OUT"

echo "خلص: $OUT"
echo "بعد كده ممكن تنضّفه: bash Audio/02-clean-audio.sh \"$OUT\" voice_clean.wav"
