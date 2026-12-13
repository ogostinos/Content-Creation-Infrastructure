#!/usr/bin/env python3
"""تركيب فيديو من صور مرتّبة + ملف صوت واحد.

الاستخدام:
    python3 02-make-video.py images/ voice.wav out.mp4

المكتبة: MoviePy (MIT) — https://github.com/Zulko/moviepy
"""
import sys
from pathlib import Path

# MoviePy 2.x
from moviepy import ImageClip, AudioFileClip, concatenate_videoclips

# لو عندك MoviePy 1.x استخدم السطرين دول بدال الاستيراد اللي فوق:
# from moviepy.editor import ImageClip, AudioFileClip, concatenate_videoclips


def build(images_dir: str, audio_path: str, out_path: str, size=(1080, 1920)) -> None:
    files = sorted(
        p for p in Path(images_dir).iterdir()
        if p.suffix.lower() in {".png", ".jpg", ".jpeg", ".webp"}
    )
    if not files:
        sys.exit(f"مفيش صور في المجلد: {images_dir}")

    audio = AudioFileClip(audio_path)
    per_image = audio.duration / len(files)

    clips = [
        ImageClip(str(p)).with_duration(per_image).resized(new_size=size)
        for p in files
    ]
    video = concatenate_videoclips(clips, method="compose").with_audio(audio)
    video.write_videofile(out_path, fps=30, codec="libx264", audio_codec="aac")
    print(f"خلص: {out_path} ({len(files)} صورة، {audio.duration:.1f} ثانية)")


if __name__ == "__main__":
    if len(sys.argv) < 4:
        sys.exit(__doc__)
    build(sys.argv[1], sys.argv[2], sys.argv[3])
