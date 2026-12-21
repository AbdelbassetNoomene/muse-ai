# شرح نونية ابن القيم — الكافية الشافية

نسخة قابلة للنشر محلياً وعلى خادم من التطبيق الأصلي داخل Muse.
خادم Node.js بلا تبعيات خارجية، تخزين JSON في `data/state.json`، واجهة عربية RTL بخطي Amiri وCairo.

## التشغيل المحلي
المتطلبات: Node.js 20+ فقط.
```bash
cd nuniyya
cp .env.example .env   # اختياري
node server.js
# افتح http://localhost:3102
```
أو بـDocker:
```bash
docker compose up --build
# افتح http://localhost:3102
```

## النشر على خادم
1. انسخ المجلد إلى الخادم (git clone للمستودع ثم cd nuniyya).
2. `docker compose up -d --build` — الحاوية تستمع داخلياً على 3000 وتُربط بـ3102، والبيانات في volume باسم app-data.
3. ضع Caddy أو Nginx أمامها لـHTTPS. مثال Caddyfile:
```
example.com {
    reverse_proxy localhost:3102
}
```
4. النسخ الاحتياطي: انسخ ملف البيانات دورياً، مثلاً
`docker compose cp app:/app/data/state.json ./backup-$(date +%F).json`
5. التحديث: `git pull && docker compose up -d --build` (البيانات تبقى في الـvolume).
6. فحص الصحة: `curl http://localhost:3102/healthz` يرد `ok`.

## الموارد المطلوبة
- CPU: 0.25 vCPU تكفي (خادم Node خفيف بلا تبعيات).
- RAM: ‏128–256MB.
- قرص: ‏100MB للصورة والكود + حجم ملف البيانات (كيلوبايتات عادة).
- شبكة: منفذ واحد خلف reverse proxy.

## حدود هذه النسخة مقارنة بنسخة Muse
- حدود المقاطع الصوتية الدقيقة لكل درس وضبطها بالثواني في نسخة Muse؛ هنا رابط الجزء الصوتي الكامل لكل درس.
- الشروح الموسعة الـ209 لم تُصدَّر نصياً (لا تصدير جماعي متاح)؛ حالتها في Muse: 209/209 جاهزة.
- نص الأبيات الكامل يبقى في نسخة Muse.
- لا مصادقة مستخدمين: انشرها خلف حماية (Caddy basicauth أو VPN) إن كانت على الإنترنت.
- التخزين ملف JSON واحد: مناسب لمستخدم واحد، لا لكتابة متزامنة كثيفة.

## الصوتيات MP3 — أين هي؟

ملفات MP3 الستة بصوت طه الفهد **ليست داخل مستودع GitHub**: مجموعها نحو 147MB وهي ملفات ثنائية كبيرة، وGitHub لا يقبل دفعها بهذه الطريقة. عندك خياران:

1. **البث المباشر (الافتراضي):** المشغّل مربوط بروابط archive.org في `data/seed.json` ويشتغل دون تنزيل شيء.
2. **التنزيل المحلي أو على الخادم:** من داخل مجلد `nuniyya` شغّل `bash download-audio.sh` على Linux/macOS أو `.\download-audio.ps1` على Windows، فتنزل الملفات الستة إلى `public/audio/` وتُقدَّم من خادمك نفسه. القائمة الكاملة بالأحجام ونطاقات الأبيات في `resources/audio-manifest.json`، والمصدر: https://archive.org/details/noneyah_06
