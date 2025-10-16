# 🚀 دليل سريع: عرض اختبار الرياضيات حسب مستوى الطالب

## ماذا تم إضافته؟

عندما يدخل الطالب لحسابه، سيشاهد **اختبار رياضيات مخصص** حسب مستواه الدراسي (CE1, CE2, CE3, CE4, CE5, أو CE6).

## 🎯 الميزات

✅ **عرض تلقائي**: يظهر الاختبار المناسب فور تسجيل الدخول  
✅ **تخصيص كامل**: كل طالب يرى اختباره الخاص حسب مستواه  
✅ **واجهة جميلة**: بطاقة كبيرة ملونة مع جميع المعلومات  
✅ **سهولة الاستخدام**: زر واحد لبدء الاختبار  

## 📦 الملفات الجديدة

| الملف | الوصف |
|------|-------|
| `frontend/src/services/studentLevelService.js` | Service للتواصل مع API |
| `database/insert_student_math_levels.sql` | سكريبت لإضافة مستويات الطلاب |
| `docs/STUDENT_MATH_LEVEL_FEATURE.md` | التوثيق الكامل |

## ⚡ التشغيل السريع

### 1️⃣ إضافة مستويات الطلاب في قاعدة البيانات

```bash
# الاتصال بقاعدة البيانات
psql -U postgres -d tarl_assessments

# تشغيل السكريبت
\i database/insert_student_math_levels.sql
```

أو يدوياً:

```sql
-- إضافة مستوى لطالب
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES (1, 'maths', 'CE3', NOW(), NOW(), NOW());
```

### 2️⃣ التأكد من تشغيل الخدمات

```bash
# تأكد من تشغيل assessment-service
cd backend/assessment-service
./mvnw spring-boot:run

# تأكد من تشغيل frontend
cd frontend
npm start
```

### 3️⃣ اختبار الميزة

1. سجل دخول كطالب
2. شاهد البطاقة الكبيرة مع مستواك
3. اضغط على "🚀 Commencer le Test [المستوى]"

## 🔧 إضافة مستوى لطالب جديد

### من قاعدة البيانات مباشرة:

```sql
-- طالب مستوى CE1
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES (10, 'maths', 'CE1', NOW(), NOW(), NOW());

-- طالب مستوى CE4
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES (11, 'maths', 'CE4', NOW(), NOW(), NOW());
```

### تحديث مستوى طالب موجود:

```sql
UPDATE student_levels 
SET level = 'CE5', last_updated = NOW(), updated_at = NOW()
WHERE student_id = 10 AND subject = 'maths';
```

## 📊 المستويات المتاحة

- **CE1** - المستوى الأول
- **CE2** - المستوى الثاني
- **CE3** - المستوى الثالث
- **CE4** - المستوى الرابع
- **CE5** - المستوى الخامس
- **CE6** - المستوى السادس

## 🎨 شكل واجهة الطالب

```
┌─────────────────────────────────────────────┐
│        📊 TON NIVEAU: CE3                   │
│              🔢                              │
│   Test de Mathématiques CE3                 │
│   🎯 Test personnalisé selon ton niveau     │
│                                             │
│   [CE3]  [45 min]  [10 questions]         │
│                                             │
│   [🚀 Commencer le Test CE3]              │
│                                             │
│   ⭐ Ce test est parfaitement adapté !     │
└─────────────────────────────────────────────┘
```

## ✅ التحقق من نجاح العملية

### في Console المتصفح (F12):
```
✅ Niveau math de l'élève: CE3
```

### في DevTools → Network:
```
GET /api/student-levels/1/maths
Response: { studentId: 1, subject: "maths", level: "CE3" }
```

## 🐛 حل المشاكل الشائعة

### المشكلة: لا يظهر مستوى الطالب
```sql
-- تحقق من وجود البيانات
SELECT * FROM student_levels WHERE subject = 'maths';

-- إذا كانت فارغة، أضف بيانات
\i database/insert_student_math_levels.sql
```

### المشكلة: دائماً يظهر CE1
```sql
-- تحقق من مستوى الطالب الحالي
SELECT * FROM student_levels WHERE student_id = [رقم_الطالب] AND subject = 'maths';

-- إذا لم يكن موجود، أضفه
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES ([رقم_الطالب], 'maths', 'CE3', NOW(), NOW(), NOW());
```

## 📞 للمساعدة

راجع التوثيق الكامل في: `docs/STUDENT_MATH_LEVEL_FEATURE.md`

---

## 🎓 مثال عملي كامل

```bash
# 1. إضافة 3 طلاب بمستويات مختلفة
psql -U postgres -d tarl_assessments << EOF
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (1, 'maths', 'CE1', NOW(), NOW(), NOW()),
  (2, 'maths', 'CE3', NOW(), NOW(), NOW()),
  (3, 'maths', 'CE6', NOW(), NOW(), NOW());
EOF

# 2. التحقق
psql -U postgres -d tarl_assessments -c "SELECT * FROM student_levels WHERE subject = 'maths';"

# 3. تسجيل الدخول كطالب رقم 1 → سيرى اختبار CE1
# 4. تسجيل الدخول كطالب رقم 2 → سيرى اختبار CE3
# 5. تسجيل الدخول كطالب رقم 3 → سيرى اختبار CE6
```

---

**تاريخ الإنشاء**: أكتوبر 2025  
**الحالة**: ✅ جاهز للاستخدام

