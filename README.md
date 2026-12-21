# KarazGram — كرزجرام

عميل تيليجرام لسطح المكتب، نسخة معدّلة من [AyuGramDesktop](https://github.com/AyuGram/AyuGramDesktop) المبني على [Telegram Desktop](https://github.com/telegramdesktop/tdesktop).

> شكراً لفريق أيروجرام (AyuGram) على الكود المصدري الرائع، هذا المشروع مفتوح المصدر ومبني على جهودهم.

الرخصة: GPL-3.0 (انظر `LICENSE` و`LEGAL`). عند توزيع الملف التنفيذي يجب إتاحة كوده المصدري.

المصدر: AyuGram، الإيداع `b4ae06c3e4b9831027c863e5dbb0a70fe8b66404`. تاريخ التعديل: 2026-12-21.

## البناء عبر GitHub Actions
1. احصل على `api_id` و`api_hash` من https://my.telegram.org (API development tools).
2. أنشئ مستودعاً **عاماً** فارغاً على GitHub.
3. في المستودع: Settings ← Secrets and variables ← Actions، وأضف `TDESKTOP_API_ID` و`TDESKTOP_API_HASH`. افعل ذلك **قبل** رفع الكود.
4. فك الضغط في مسار قصير (مثل `C:\K`) ثم ارفع بأوامر Git (رفع المتصفح لا يتحمل هذا العدد من الملفات):

```
cd C:\K\KarazGram
git init -b main
git config core.autocrlf false
git config core.longpaths true
git add -A -f
git commit -m "KarazGram"
git remote add origin https://github.com/USERNAME/KarazGram.git
git push -u origin main
```
5. يبدأ البناء تلقائياً من تبويب Actions. أول بناء يستغرق عدة ساعات. إن توقف بسبب المهلة اضغط **Re-run failed jobs** ليكمل من المخزن المؤقت.
6. حمّل الناتج `KarazGram-Windows-x64` من صفحة التشغيل.

ملاحظة: الـ workflow لم يُجرَّب تشغيله بعد. إن فشل فأرسل سجل الخطوة الفاشلة.

## البناء محلياً
اتبع `docs/building-win.md` (Visual Studio 2026، وتحتاج مساحة تخزين كبيرة)، ومرّر مفاتيحك:
`configure.bat x64 -D TDESKTOP_API_ID=... -D TDESKTOP_API_HASH=...`

## أماكن التعديل
| المطلوب | الملف |
|---|---|
| اسم التطبيق ومعرّفاته | `Telegram/SourceFiles/core/version.h` |
| اسم الملف التنفيذي | `Telegram/CMakeLists.txt` (`output_name`) |
| خيارات مفاتيح API | `Telegram/cmake/telegram_options.cmake` |
| صفحة حول التطبيق | `Telegram/SourceFiles/boxes/about_box.cpp` |
| اسم التطبيق في الترجمات المنزّلة | `Telegram/SourceFiles/ayu/ayu_lang.cpp` |
| خصائص ملف exe | `Telegram/Resources/winrc/Telegram.rc` |
| الأيقونات (ما زالت أيقونات AyuGram) | `Telegram/Resources/art` |

## ملاحظات
- التحديث التلقائي وتقارير الأعطال معطّلة.
- الأسماء الداخلية (مجلد `ayu`، مفاتيح `ayu_`) لم تتغير لتسهيل دمج تحديثات AyuGram.
- بعض الروابط ما زالت تشير إلى قنوات AyuGram، وخدماتهم (الترجمات والشارات) ما زالت مستخدمة.
- ملفات الوحدات الفرعية مضمّنة مباشرة؛ إصداراتها في `SUBMODULES.txt`. حُذفت ملفات اختبار test262 و`cppgir` الخاصة بلينكس.
