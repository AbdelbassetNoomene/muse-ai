# التقرير التقني اليومي — Daily Tech Report

نسخة قابلة للنشر محلياً وعلى خادم من التطبيق الأصلي داخل Muse.
خادم Node.js بلا تبعيات خارجية، تخزين JSON في `data/state.json`، واجهة عربية RTL بخطي Amiri وCairo.

## التشغيل المحلي
المتطلبات: Node.js 20+ فقط.
```bash
cd daily-tech-report
cp .env.example .env   # اختياري
node server.js
# افتح http://localhost:3104
```
أو بـDocker:
```bash
docker compose up --build
# افتح http://localhost:3104
```

## النشر على خادم
1. انسخ المجلد إلى الخادم (git clone للمستودع ثم cd daily-tech-report).
2. `docker compose up -d --build` — الحاوية تستمع داخلياً على 3000 وتُربط بـ3104، والبيانات في volume باسم app-data.
3. ضع Caddy أو Nginx أمامها لـHTTPS. مثال Caddyfile:
```
example.com {
    reverse_proxy localhost:3104
}
```
4. النسخ الاحتياطي: انسخ ملف البيانات دورياً، مثلاً
`docker compose cp app:/app/data/state.json ./backup-$(date +%F).json`
5. التحديث: `git pull && docker compose up -d --build` (البيانات تبقى في الـvolume).
6. فحص الصحة: `curl http://localhost:3104/healthz` يرد `ok`.

## الموارد المطلوبة
- CPU: 0.25 vCPU تكفي (خادم Node خفيف بلا تبعيات).
- RAM: ‏128–256MB.
- قرص: ‏100MB للصورة والكود + حجم ملف البيانات (كيلوبايتات عادة).
- شبكة: منفذ واحد خلف reverse proxy.

## حدود هذه النسخة مقارنة بنسخة Muse
- التوليد اليومي التلقائي والبحث والمصادر الكاملة داخل Muse؛ هنا أرشيف العناوين المصدّرة.
- عناصر التقارير الثلاثين لم تُنسخ كاملة هنا؛ التصدير الكامل يحتاج إجراء تصدير من التطبيق.
- لا مصادقة مستخدمين: انشرها خلف حماية (Caddy basicauth أو VPN) إن كانت على الإنترنت.
- التخزين ملف JSON واحد: مناسب لمستخدم واحد، لا لكتابة متزامنة كثيفة.
