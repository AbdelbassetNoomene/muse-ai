#!/usr/bin/env bash
# تنزيل صوتيات النونية بصوت طه الفهد (6 ملفات، نحو 147MB) إلى public/audio
# الاستعمال: bash download-audio.sh   (من داخل مجلد nuniyya، محلياً أو على الخادم)
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p public/audio
for i in 01 02 03 04 05 06; do
  f="public/audio/noneyah_${i}.mp3"
  if [ -s "$f" ]; then echo "موجود: $f"; continue; fi
  echo "تنزيل noneyah_${i}.mp3 ..."
  curl -L --fail --retry 3 -o "$f.part" "https://archive.org/download/noneyah_06/noneyah_${i}.mp3"
  mv "$f.part" "$f"
done
ls -lh public/audio
echo "تم. الصوتيات في public/audio وتُقدَّم من الخادم نفسه على /audio/..."
