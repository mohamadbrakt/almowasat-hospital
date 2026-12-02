# مشفى المواساة

تخصصات ← أطباء ← مرضى، بتوريث `Person ← Group<T> ← Hospital / Specialty / Doctor`.

## التشغيل
```
dart pub get
dart run bin/main.dart                                    # نسخة الـ terminal
dart compile js web/main.dart -o docs/main.dart.js -O2    # توليد الواجهة
```
بعد التوليد افتح `docs/index.html` (أو بـ Live Server بـ VS Code).

## الربط مع GitHub
```
git init
git add .
git commit -m "مشفى المواساة"
git branch -M main
git remote add origin https://github.com/USERNAME/almowasat-hospital.git
git push -u origin main
```
ثم: Settings ← Pages ← Branch: `main` ← Folder: `/docs`.
بعد كل تعديل على `web/main.dart` أعد أمر `dart compile js` ثم commit وpush.
