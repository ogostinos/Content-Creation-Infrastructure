# الأدوات والهوية: إيه هي، رخصتها، ولينكها

كل أداة هنا اتأكدنا منها بنفسنا على GitHub: موجودة، شغالة، ورخصتها واضحة. مفيش أداة مدفوعة.

## هوية بي جوري (مش أداة، بس جزء من الأساس)

| الحاجة | القيمة | فين |
|---|---|---|
| السطر الرسمي | بي جوري... بيتي وجمهوري | `Brand/brand.json` |
| البرتقالي | `#F76903` | `colors.orange` |
| الأزرق | `#0F4BFF` | `colors.blue` |
| البينك | `#F600A3` | `colors.pink` |
| الليموني | `#CAFD02` | `colors.lemon` |
| الكريمي | `#FFF6E9` | `colors.cream` |
| الكحلي | `#101B4B` | `colors.navy` |
| الخط | Noto Sans Arabic | <https://fonts.google.com/noto/specimen/Noto+Sans+Arabic> |

**الخط:** Noto Sans Arabic — مجاني ومفتوح المصدر برخصة OFL. ليه هو؟ لأنه بيدعم تشكيل الحروف العربية، وبيدي نفس الشكل على ويندوز وماك ولينكس.

**ملاحظة تقنية عن العربي في الفيديو:** FFmpeg بيرسم العربي صح لما بيستخدم libass (ملفات ASS) أو libharfbuzz. عشان كده القوالب بتحوّل الترجمة لـ ASS الأول بدل ما تحرق SRT مباشرة. ولو حرف معين مش موجود في الخط (زي علامة «…») بيطلع مربع، فالقوالب بتستبدله بتلات نقط تلقائيًا.

## ١) النصوص والأفكار — مجلد `Scripts`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| Ollama | موديل لغوي مجاني على جهازك | MIT | <https://github.com/ollama/ollama> |
| llama.cpp | نفس الفكرة بشكل أخف | MIT | <https://github.com/ggml-org/llama.cpp> |

## ٢) الصوت — مجلد `Audio`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| Whisper (OpenAI) | تحويل الكلام لمكتوب، عربي كويس | MIT | <https://github.com/openai/whisper> |
| faster-whisper | نفس Whisper بس أسرع | MIT | <https://github.com/SYSTRAN/faster-whisper> |
| whisper.cpp | نفس الفكرة من غير بايثون | MIT | <https://github.com/ggml-org/whisper.cpp> |
| DeepFilterNet | تنضيف الصوت من الدوشة والصدى | MIT / Apache-2.0 | <https://github.com/Rikorose/DeepFilterNet> |
| Piper | تحويل النص لصوت (تعليق صوتي) | GPL-3.0 | <https://github.com/OHF-Voice/piper1-gpl> |
| Kokoro | بديل لتحويل النص لصوت | Apache-2.0 | <https://github.com/hexgrad/kokoro> |
| FFmpeg | تنضيف الصوت، القص، والتركيب | LGPL-2.1+ | <https://github.com/FFmpeg/FFmpeg> |

## ٣) الصور — مجلد `Visuals`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| rembg | إزالة خلفية صورة | MIT | <https://github.com/danielgatis/rembg> |
| backgroundremover | إزالة خلفية من صورة أو فيديو | MIT | <https://github.com/nadermx/backgroundremover> |
| diffusers | توليد وتعديل صور بنماذج مجانية | Apache-2.0 | <https://github.com/huggingface/diffusers> |
| ComfyUI | واجهة توليد صور على جهازك | GPL-3.0 | <https://github.com/Comfy-Org/ComfyUI> |
| InvokeAI | بديل بواجهة مرتبة | Apache-2.0 | <https://github.com/invoke-ai/InvokeAI> |

## ٤) الفيديو والترجمة — مجلدات `Reels` و `Ads` و `Cartoon` و `Video_Automation`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| FFmpeg | تركيب، قص، حرق ترجمة، رسم النص العربي | LGPL-2.1+ | <https://github.com/FFmpeg/FFmpeg> |
| libass | محرك رسم الترجمة (بيتشغل جوه FFmpeg) | ISC | <https://github.com/libass/libass> |
| HarfBuzz | تشكيل الحروف العربية (جوه FFmpeg) | MIT | <https://github.com/harfbuzz/harfbuzz> |
| MoviePy | تجميع مشاهد وصور وصوت بكود بايثون | MIT | <https://github.com/Zulko/moviepy> |
| SubtitleEdit | تحرير الترجمة باليد | MIT | <https://github.com/SubtitleEdit/subtitleedit> |
| LosslessCut | قص سريع من غير إعادة معالجة | GPL-2.0 | <https://github.com/mifi/lossless-cut> |

---

## أدوات شائعة استبعدناها (وليه)

- Automatic1111 (واجهة Stable Diffusion) — رخصتها AGPL-3.0، أشد من GPL. البديل عندنا ComfyUI.
- Coqui TTS — رخصتها MPL-2.0. البديل عندنا Piper و Kokoro.
- auto-editor و yt-dlp — رخصتهم Unlicense (ملك عام).

> الرخصة مش تفصيلة: MIT و Apache-2.0 أسهل وأوسع، GPL بتلزم أي حد يستخدم الكود يشارك تعديلاته. كلهم مجانيين.
