#!/usr/bin/env python3
"""تجهيز ملف ASS بهوية بي جوري: شريط الهوية + عنوان + ترجمة.

ليه ASS مش SRT؟ لأن ASS بيشيل الخط والألوان والمسافات جواه، فالشكل بيطلع
نفسه في كل مرة من غير إعدادات زيادة.

أمثلة:
    python3 make-ass.py out.ass --subs voice.srt
    python3 make-ass.py out.ass --canvas ad --headline "التسجيل مفتوح"
"""
import argparse
import json
import re
from pathlib import Path

REPO = Path(__file__).resolve().parent.parent


def load_brand() -> dict:
    with open(REPO / "Brand" / "brand.json", encoding="utf-8") as f:
        return json.load(f)


def clean(text: str) -> str:
    """الخط العربي مابيدعمش «…» وبعض الرموز، وبتطلع مربعات. بنستبدلها هنا."""
    return (
        text.replace("\u2026", "...")
        .replace("\u2013", "-")
        .replace("\u2014", "-")
        .replace("\u00b7", ".")
        .replace("\u2022", "-")
    )


def parse_srt(text: str):
    out = []
    for block in re.split(r"\n\s*\n", text.strip()):
        lines = [l for l in block.splitlines() if l.strip()]
        if len(lines) < 3:
            continue
        m = re.match(r"(\d+:\d+:\d+[,.]\d+)\s*-->\s*(\d+:\d+:\d+[,.]\d+)", lines[1])
        if not m:
            continue
        body = "\\N".join(clean(l) for l in lines[2:])
        out.append((m.group(1).replace(",", "."), m.group(2).replace(",", "."), body))
    return out


def to_ass_time(t: str) -> str:
    h, m, s = t.split(":")
    s, ms = s.split(".")
    return f"{int(h)}:{int(m):02d}:{int(s):02d}.{ms[:2]}"


def style(name, font, size, colour, outline_colour, bold, outline, shadow, align, margin_v):
    return (
        f"Style: {name},{font},{size},{colour},&H00FFFFFF,{outline_colour},&H80000000,"
        f"{bold},0,0,0,100,100,0,0,1,{outline},{shadow},{align},72,72,{margin_v},1"
    )


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("out")
    ap.add_argument("--subs")
    ap.add_argument("--canvas", default="reel", choices=["reel", "ad", "square"])
    ap.add_argument("--headline")
    ap.add_argument("--cta")
    a = ap.parse_args()

    brand = load_brand()
    lay = brand["layout"]
    font = brand["fonts"]["arabic"]
    w, h = brand["sizes"][a.canvas]
    tagline = clean(brand.get("tagline_render", brand["tagline"]))

    styles = [
        style("BegoreyTop", font, int(h * 0.023), "&H00FFFFFF", "&H00000000", -1, 0, 0, 8, int(h * 0.012)),
        style("BegoreyHead", font, int(h * 0.062), "&H00FFFFFF", "&H00000000", -1, 4, 2, 5, 0),
        style("BegoreyCTA", font, int(h * 0.026), "&H00FFFFFF", "&H00000000", -1, 3, 1, 2, int(h * 0.05)),
        style("Begorey", font, lay["subtitle_font_size"], "&H00FFFFFF", "&H00000000", -1, lay["subtitle_outline"], 1, 2, lay["subtitle_margin_v"]),
    ]

    header = f"""[Script Info]
ScriptType: v4.00+
PlayResX: {w}
PlayResY: {h}
WrapStyle: 0
ScaledBorderAndShadow: yes
YCbCr Matrix: TV.709

[V4+ Styles]
Format: Name, Fontname, Fontsize, PrimaryColour, SecondaryColour, OutlineColour, BackColour, Bold, Italic, Underline, StrikeOut, ScaleX, ScaleY, Spacing, Angle, BorderStyle, Outline, Shadow, Alignment, MarginL, MarginR, MarginV, Encoding
""" + "\n".join(styles) + """

[Events]
Format: Layer, Start, End, Style, Name, MarginL, MarginR, MarginV, Effect, Text
"""

    full = "0:00:00.00,9:59:59.99"
    events = [f"Dialogue: 0,{full},BegoreyTop,,0,0,0,,{tagline}"]
    if a.headline:
        events.append(f"Dialogue: 0,{full},BegoreyHead,,0,0,0,,{clean(a.headline)}")
    if a.cta:
        events.append(f"Dialogue: 0,{full},BegoreyCTA,,0,0,0,,{clean(a.cta)}")

    if a.subs:
        for start, end, body in parse_srt(Path(a.subs).read_text(encoding="utf-8-sig")):
            events.append(
                f"Dialogue: 0,{to_ass_time(start)},{to_ass_time(end)},Begorey,,0,0,0,,{body}"
            )

    Path(a.out).write_text(header + "\n".join(events) + "\n", encoding="utf-8")
    print(f"خلص: {a.out}")


if __name__ == "__main__":
    main()
