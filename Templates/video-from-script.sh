#!/usr/bin/env bash
# وصفة كاملة: نص → تعليق صوتي → تنضيف → فيديو → ترجمة محروقة
#
# عدّل المتغيرات دي بس، وبعدين: bash video-from-script.sh

set -euo pipefail

# ===== عدّل هنا =====
SCRIPT_FILE="script.txt"        # ملف النص
IMAGES_DIR="images"             # مجلد الصور مرتّبة بالأرقام
VOICE_MODEL="voices/ar.onnx"    # ملف الصوت (موديل Piper)
OUTPUT="final.mp4"              # اسم الفيديو النهائي
# =====================

# مسار مجلد المستودع على جهازك — غيّره لو حطيته في مكان تاني
REPO="$HOME/Content-Creation-Infrastructure"

echo "١/٥ تعليق صوتي..."
bash "$REPO/Audio/03-tts.sh" "$SCRIPT_FILE" "$VOICE_MODEL" voice_raw.wav

echo "٢/٥ تنضيف الصوت..."
bash "$REPO/Audio/02-clean-audio.sh" voice_raw.wav voice.wav

echo "٣/٥ تركيب الفيديو من الصور..."
python3 "$REPO/Video_Automation/02-make-video.py" "$IMAGES_DIR" voice.wav video_raw.mp4

echo "٤/٥ استخراج الترجمة من الصوت..."
bash "$REPO/Audio/01-transcribe.sh" voice.wav ar out

echo "٥/٥ حرق الترجمة..."
bash "$REPO/Video_Automation/01-subtitles.sh" video_raw.mp4 out/voice.srt "$OUTPUT"

echo "خلص: $OUTPUT"
echo "راجع الفيديو بعينك قبل النشر."
