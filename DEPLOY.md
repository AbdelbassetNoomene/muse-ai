# نشر كل المواقع دفعة واحدة

المستودع فيه 11 موقعاً: 7 ثابتة (ملف `index.html` مكتمل لكل واحد) و4 تطبيقات
Node بلا تبعيات تحفظ بياناتها في ملف JSON داخل volume.

## الموارد المطلوبة للكل معاً

| المكوّن | RAM | قرص |
|---|---|---|
| المواقع الثابتة (nginx) | حتى 128MB | ~9MB ملفات |
| كل تطبيق من الأربعة | 128–256MB | بيانات JSON صغيرة |
| **المجموع العملي** | **512MB–1GB** | **أقل من 500MB مع الصور** |

خادم بـ1 vCPU و1GB RAM يكفي للتشغيل، و2GB أريح للبناء والتحديثات.
لا قاعدة بيانات خارجية ولا مفاتيح API مطلوبة.

## محلياً (أمر واحد)

```bash
git clone https://github.com/AbdelbassetNoomene/muse-ai.git
cd muse-ai
docker compose up --build -d
```

ثم افتح <http://localhost:8080> — صفحة تجمع الكل:
المواقع الثابتة تحت نفس المنفذ، والتطبيقات على 3101–3104
(تدريب 2027، النونية، مركز القيادة، التقرير التقني).

- منفذ مشغول؟ انسخ `.env.example` إلى `.env` وغيّر المنافذ.
- بلا Docker: افتح أي `index.html` ثابت مباشرة، أو شغّل تطبيقاً وحده
  بـ`cd training-2027 && node server.js` (Node 18+، بلا `npm install`).
- الإيقاف: `docker compose down` — البيانات تبقى في الـvolumes.
  الحذف الكامل للبيانات: `docker compose down -v` (لا رجعة فيه).

## على خادم

1. ثبّت Docker على الخادم، وانسخ المستودع (`git clone` كما فوق).
2. `docker compose up --build -d` — نفس الأمر المحلي.
3. افتح المنافذ في الجدار الناري، أو الأفضل: نطاق فرعي لكل خدمة
   خلف Caddy لشهادات HTTPS تلقائية، باستعمال `Caddyfile` في الجذر:

```bash
export DOMAIN_SITES=sites.example.com
export DOMAIN_TRAINING=training.example.com
export DOMAIN_NUNIYYA=nuniyya.example.com
export DOMAIN_COMMAND_CENTER=command.example.com
export DOMAIN_DAILY_TECH=tech.example.com
caddy run
```

وجّه سجلات DNS (A) للنطاقات الفرعية الخمسة إلى IP الخادم قبل التشغيل.

تنبيه أمان: التطبيقات الأربعة بلا مصادقة مستخدمين (مستخدم واحد).
لا تعرّض منافذها للإنترنت مباشرة؛ خلف Caddy بنطاق خاص، أو VPN،
أو جدار ناري يقصرها على IP متاعك.

## النسخ الاحتياطي والتحديث

```bash
# نسخة من بيانات التطبيقات الأربعة
docker run --rm -v muse-ai_training-data:/data -v "$PWD":/backup alpine \
  tar czf /backup/training-data.tgz -C /data .
# كرّر لبقية الـvolumes: nuniyya-data, command-center-data, daily-tech-data

# التحديث بعد دفع جديد للمستودع
git pull && docker compose up --build -d
```

أسماء الـvolumes تبدأ باسم مجلد المشروع؛ تحقق بـ`docker volume ls`.

## حدود صريحة

نسخ التطبيقات الأربعة هنا وظيفية أساسية (عرض، بحث، إنجاز، ملاحظات
محفوظة) لا نسخ مطابقة لنسخ Muse: المحتوى التفصيلي الكامل والجدولة
والأتمتة تبقى في Muse. تفاصيل كل تطبيق وحدوده في README متاعه.
