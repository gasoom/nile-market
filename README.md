# Nile Market Platform

متجر كتب إلكتروني مكوّن من API وقاعدة بيانات وذاكرة مؤقتة وبوابة Nginx، يعمل عبر Docker Compose.

## التشغيل
    cp .env.example .env
    docker compose up -d --build --wait
    bash scripts/smoke-test.sh
    open http://localhost:8080

## النسخ الاحتياطي
    bash scripts/backup.sh

## ملاحظات أمنية
- الخدمات الداخلية (API وPostgreSQL وRedis) غير منشورة على المضيف، والدخول يمر عبر Nginx فقط.
- ملف `.env` لا يُرفع إلى Git.
