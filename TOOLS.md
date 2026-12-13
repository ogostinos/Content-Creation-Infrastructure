# الأدوات: إيه هي، رخصتها، ولينكها

كل أداة هنا اتأكدنا منها بنفسنا على GitHub: موجودة، شغالة، ورخصتها واضحة.

## ١) النصوص والأفكار والسكريبتات — مجلد `Scripts`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| Ollama | بيشغّل نماذج لغوية مجانية على جهازك (كتابة أفكار وسكريبتات من غير إنترنت ومن غير فلوس) | MIT | <https://github.com/ollama/ollama> |
| llama.cpp | نفس الفكرة بشكل أخف، بيشتغل على أجهزة ضعيفة | MIT | <https://github.com/ggml-org/llama.cpp> |

## ٢) الصوت — مجلد `Audio`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| Whisper (OpenAI) | تحويل الكلام لمكتوب، ودعم ممتاز للعربي | MIT | <https://github.com/openai/whisper> |
| faster-whisper | نفس Whisper بس أسرع وأخف على الذاكرة | MIT | <https://github.com/SYSTRAN/faster-whisper> |
| whisper.cpp | نفس الفكرة من غير بايثون، بيشتغل على أي جهاز تقريبًا | MIT | <https://github.com/ggml-org/whisper.cpp> |
| DeepFilterNet | تنضيف الصوت من الدوشة والصدى (بيخلي الصوت يبان استوديو) | MIT / Apache-2.0 | <https://github.com/Rikorose/DeepFilterNet> |
| Piper | تحويل النص لصوت (تعليق صوتي) بصوت طبيعي وسريع | GPL-3.0 | <https://github.com/OHF-Voice/piper1-gpl> |
| Kokoro | بديل لتحويل النص لصوت، جودة عالية | Apache-2.0 | <https://github.com/hexgrad/kokoro> |
| FFmpeg | تنضيف وتوحيد مستوى الصوت، وتغيير الصيغ | LGPL-2.1+ | <https://github.com/FFmpeg/FFmpeg> |

## ٣) الصور — مجلد `Visuals`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| rembg | إزالة خلفية الصور في ثانية | MIT | <https://github.com/danielgatis/rembg> |
| backgroundremover | إزالة خلفية من الصور والفيديو | MIT | <https://github.com/nadermx/backgroundremover> |
| diffusers (Hugging Face) | توليد وتعديل صور بنماذج مجانية | Apache-2.0 | <https://github.com/huggingface/diffusers> |
| ComfyUI | واجهة سهلة لتوليد الصور على جهازك | GPL-3.0 | <https://github.com/Comfy-Org/ComfyUI> |
| InvokeAI | بديل بواجهة مرتبة لتوليد الصور | Apache-2.0 | <https://github.com/invoke-ai/InvokeAI> |

## ٤) الفيديو والترجمة — مجلد `Video_Automation`

| الأداة | بتعمل إيه | الرخصة | اللينك |
|---|---|---|---|
| FFmpeg | تركيب الفيديو، حرق الترجمة، قص وتجميع | LGPL-2.1+ | <https://github.com/FFmpeg/FFmpeg> |
| MoviePy | تجميع مشاهد وصور وصوت بكود بايثون قصير | MIT | <https://github.com/Zulko/moviepy> |
| SubtitleEdit | تحرير ملفات الترجمة باليد لما تحتاج تدقيق | MIT | <https://github.com/SubtitleEdit/subtitleedit> |
| LosslessCut | قص سريع للفيديو من غير إعادة معالجة | GPL-2.0 | <https://github.com/mifi/lossless-cut> |

---

## أدوات شائعة استبعدناها (وليه)

عشان القاعدة عندنا: **MIT أو Apache-2.0 أو GPL بس**. الأدوات دي مشهورة لكن رخصتها مختلفة، فمش موجودة في المستودع:

- Automatic1111 (واجهة Stable Diffusion) — رخصتها AGPL-3.0، أشد من GPL. البديل عندنا ComfyUI.
- Coqui TTS — رخصتها MPL-2.0. البديل عندنا Piper و Kokoro.
- auto-editor — رخصتها Unlicense (ملك عام). ممكن نضيفها بعدين لو احتجناها.
- yt-dlp — رخصتها Unlicense. بنستخدمها بس لو احتجنا ننزّل فيديو مرجعي.

> الرخصة مش تفصيلة شكلية: GPL معناها إن أي حد يستخدم الكود لازم يشارك تعديلاته. MIT و Apache-2.0 أسهل وأوسع. كلهم مجانيين.
