# الصور

٣ حاجات بنحتاجها في أي مشروع: نجيب صورة، نشيل خلفيتها، ونجهّزها بالمقاس الصح للنشر.

## ١) إزالة الخلفية

`bash 01-remove-background.sh "photo.jpg"` بيطلع `photo.png` بخلفية شفافة.

```bash
pip install rembg
bash 01-remove-background.sh "product.jpg"
```

الأداة: **rembg** — <https://github.com/danielgatis/rembg> (MIT). بتشتغل على الجهاز من غير إنترنت بعد أول تحميل للموديل.

لو محتاج تشيل خلفية **فيديو** مش صورة: **backgroundremover** — <https://github.com/nadermx/backgroundremover> (MIT).

## ٢) توليد صور جديدة

- **ComfyUI** — <https://github.com/Comfy-Org/ComfyUI> (GPL-3.0) — واجهة سهلة، بتشتغل على جهازك، ومناسبة لو عايز تتحكم في كل تفصيلة.
- **diffusers** — <https://github.com/huggingface/diffusers> (Apache-2.0) — مكتبة بايثون، مناسبة لو عايز توليد صور جوه سكريبت تلقائي.
- **InvokeAI** — <https://github.com/invoke-ai/InvokeAI> (Apache-2.0) — بديل بواجهة مرتبة.

> النماذج نفسها بتتحمّل مرة واحدة وبتتخزن على الجهاز. راجع صفحة كل أداة عشان تعرف النماذج المتاحة وحجمها، لأن ده بيتغير مع الوقت.

## ٣) تجهيز الصورة للنشر

بنستخدم FFmpeg (موجود في المستودع) لتغيير المقاس والضغط:

```bash
# مقاس مربع للانستجرام 1080×1080
ffmpeg -y -i photo.png -vf "scale=1080:1080:force_original_aspect_ratio=decrease,pad=1080:1080:(ow-iw)/2:(oh-ih)/2:white" -q:v 2 post.jpg
```
