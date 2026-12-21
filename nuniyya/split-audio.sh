#!/usr/bin/env bash
# تقسيم صوتيات النونية الستة إلى 209 مقاطع دروس صغيرة: public/audio/lessons/lesson-001.mp3 ... lesson-209.mp3
# المتطلبات: ffmpeg وffprobe وpython3، والملفات الستة في public/audio (شغّل download-audio.sh أولاً).
# الحدود تقريبية تناسبية بنطاق أبيات كل درس داخل جزئه، كما في نسخة Muse:
# مقدمة الجزء الأول نحو 27.5 ثانية بإزاحة تتناقص حتى نهاية الجزء، ونهاية الدرس الأول
# (الأبيات 1-27) ممدودة 10 ثوانٍ وبداية الدرس الثاني (28-56) مؤخرة 10 ثوانٍ.
set -euo pipefail
cd "$(dirname "$0")"
python3 - <<'PY'
import json, os, re, subprocess, sys

PARTS = {1:(1,1044), 2:(1045,2158), 3:(2159,2962), 4:(2963,4064), 5:(4065,4914), 6:(4915,5821)}
INTRO = 27.5  # مقدمة صوتية قبل البيت الأول في الجزء الأول

def duration(path):
    out = subprocess.check_output(["ffprobe","-v","error","-show_entries","format=duration","-of","csv=p=0",path])
    return float(out)

items = json.load(open("data/seed.json"))["content"]["items"]
os.makedirs("public/audio/lessons", exist_ok=True)
durs = {}
for p in PARTS:
    f = f"public/audio/noneyah_{p:02d}.mp3"
    if not os.path.exists(f):
        sys.exit(f"ناقص: {f} — شغّل download-audio.sh أولاً")
    durs[p] = duration(f)

def boundary(part, verse, is_end):
    a, b = PARTS[part]
    count = b - a + 1
    frac = (verse - a + (1 if is_end else 0)) / count
    frac = min(max(frac, 0.0), 1.0)
    t = frac * durs[part]
    if part == 1:
        t += INTRO * (1 - frac)
    return min(max(t, 0.0), durs[part])

for i, it in enumerate(items, 1):
    m = re.search(r"(\d+)–(\d+)", it["title"])
    s, e = int(m.group(1)), int(m.group(2))
    if i == 1: s, e = 1, 27
    if i == 2: s = 28
    part = int(it["audio"][-5])
    start, end = boundary(part, s, False), boundary(part, e, True)
    if i == 1: end += 10
    if i == 2: start += 10
    out = f"public/audio/lessons/lesson-{i:03d}.mp3"
    if os.path.exists(out) and os.path.getsize(out) > 0:
        continue
    subprocess.run(["ffmpeg","-v","error","-y","-ss",f"{start:.3f}","-to",f"{end:.3f}",
                    "-i",f"public/audio/noneyah_{part:02d}.mp3","-c","copy",out], check=True)
    print(out, f"{start:.1f}-{end:.1f}s")
print("تم: 209 مقاطع في public/audio/lessons (الحدود تقريبية تناسبية)")
PY
