# Muse AI — مواقع Noomene

كل موقع جديد يُبنى مع Muse يُدفع إلى هذا المستودع، مجلد لكل موقع، وملف `index.html` مكتمل يشتغل وحده.

## المواقع الثابتة المدفوعة

| المجلد | الموقع |
|---|---|
| `free-deploy/` | النشر المجاني بلا بطاقة — Free Deploy |
| `animation-reference/` | مرجع الأنيميشن — Animation Reference |
| `ai-fluency/` | AI Fluency for Creative Work — الطلاقة في الذكاء الاصطناعي للعمل الإبداعي |
| `odoo-zero-to-hero/` | Odoo: Zero to Hero |
| `spec-frameworks/` | أطر المواصفات: OpenSpec وKiro وGSD |
| `my-project-workspace/` | My Project Workspace / مكان عمل المشاريع |
| `french-game-4th/` | لعبة فرنسية السنة الرابعة — المحوران 1 و2 |

## تطبيقات بقاعدة بيانات (لا تُصدَّر ملفاً واحداً)

هذه تعيش داخل Muse مع بياناتها المحفوظة، ودفعها إلى GitHub يحتاج بنية مصدر منفصلة:

- تدريب مبرمج 2027 — Auto Training
- شرح نونية ابن القيم — الكافية الشافية
- مركز قيادة الأتمتة والمشاريع
- التقرير التقني اليومي — Daily Tech Report

## تطبيقات بقاعدة بيانات — حزم نشر كاملة

كل تطبيق مجلد مستقل: خادم Node بلا تبعيات، `Dockerfile` و`docker-compose.yml` و`.env.example`، وREADME فيه التشغيل المحلي والنشر على خادم والموارد والحدود.

| المجلد | التطبيق | المنفذ المحلي |
|---|---|---|
| `training-2027/` | تدريب مبرمج 2027 — Auto Training | 3101 |
| `nuniyya/` | شرح نونية ابن القيم — الكافية الشافية | 3102 |
| `command-center/` | مركز قيادة الأتمتة والمشاريع | 3103 |
| `daily-tech-report/` | التقرير التقني اليومي — Daily Tech Report | 3104 |

تشغيل سريع لأي واحد: `cd training-2027 && docker compose up --build` ثم افتح المنفذ في الجدول.
