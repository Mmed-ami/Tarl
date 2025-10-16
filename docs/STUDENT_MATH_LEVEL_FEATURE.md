# 🔢 ميزة عرض اختبار الرياضيات حسب مستوى الطالب

## 📋 نظرة عامة

تم تطوير ميزة جديدة تسمح لكل طالب برؤية اختبار رياضيات مخصص حسب مستواه الدراسي (CE1 - CE6) عند تسجيل الدخول إلى حسابه.

## ✨ الميزات الرئيسية

### 1. **جلب المستوى تلقائياً**
- يتم جلب مستوى الطالب من قاعدة البيانات (`student_levels`)
- API Endpoint: `GET /api/student-levels/{studentId}/maths`
- في حالة عدم وجود مستوى محفوظ، يستخدم النظام المستوى الافتراضي CE1

### 2. **عرض بطاقة الاختبار المخصصة**
- بطاقة كبيرة وملفتة في أعلى الصفحة الرئيسية
- تعرض:
  - 📊 مستوى الطالب الحالي
  - 🔢 نوع الاختبار (رياضيات)
  - ⏱️ مدة الاختبار (45 دقيقة)
  - 📝 عدد الأسئلة (10 أسئلة)
- زر كبير لبدء الاختبار مباشرة

### 3. **تكامل مع المكونات الأخرى**
- `NextStepCard`: يعرض التوصية التالية حسب مستوى الطالب
- `Tests Disponibles`: يميز اختبار الطالب بحدود زرقاء وشارة "TON NIVEAU"

## 🏗️ البنية التقنية

### الملفات المضافة/المعدلة

#### 1. **Service جديد: `studentLevelService.js`**
```javascript
// الموقع: frontend/src/services/studentLevelService.js

// الوظائف:
- getStudentLevel(studentId, subject)     // جلب مستوى طالب لمادة معينة
- getAllStudentLevels(studentId)          // جلب جميع مستويات الطالب
```

#### 2. **تعديل: `StudentHomePage.jsx`**
- إضافة state لحفظ مستوى الرياضيات: `mathLevel`
- دالة `loadStudentMathLevel()` لجلب المستوى من API
- بطاقة عرض الاختبار المخصصة
- تعديل `handleStartTest()` لاستخدام المستوى الحقيقي

#### 3. **تعديل: `NextStepCard.jsx`**
- استقبال prop جديد: `mathLevel`
- استخدام المستوى الحقيقي في التوصيات

## 🗄️ قاعدة البيانات

### جدول `student_levels`

```sql
CREATE TABLE student_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,      -- 'maths', 'arabe', 'français'
    level VARCHAR(10) NOT NULL,        -- 'CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'
    last_updated TIMESTAMP,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);
```

### إضافة بيانات اختبارية

استخدم الملف: `database/insert_student_math_levels.sql`

```bash
# تشغيل السكريبت على قاعدة البيانات
psql -U postgres -d tarl_assessments -f database/insert_student_math_levels.sql
```

## 🚀 كيفية الاستخدام

### للطالب:
1. تسجيل الدخول إلى الحساب
2. في الصفحة الرئيسية، سيظهر اختبار الرياضيات حسب مستواه
3. النقر على زر "🚀 Commencer le Test [المستوى]"
4. بدء الاختبار المخصص

### للمعلم/الإدارة:
1. تحديد مستوى الطالب في قاعدة البيانات:
```sql
-- إضافة مستوى جديد
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES (1, 'maths', 'CE3', NOW(), NOW(), NOW());

-- تحديث مستوى موجود
UPDATE student_levels 
SET level = 'CE4', last_updated = NOW(), updated_at = NOW()
WHERE student_id = 1 AND subject = 'maths';
```

## 🔄 سير العمل (Workflow)

```
1. الطالب يسجل الدخول
   ↓
2. النظام يجلب بيانات الطالب (currentUser.studentId)
   ↓
3. استدعاء API: getStudentLevel(studentId, 'maths')
   ↓
4. حفظ المستوى في state: setMathLevel(level)
   ↓
5. عرض البطاقة المخصصة حسب المستوى
   ↓
6. الطالب ينقر على زر البدء
   ↓
7. الانتقال إلى صفحة الاختبار مع معلومات المستوى
   ↓
8. عرض الاختبار المناسب للمستوى
```

## 📊 واجهة المستخدم (UI)

### البطاقة الرئيسية:
- **الألوان**: تدرج من الأزرق إلى البنفسجي
- **الحدود**: 4px زرقاء مع ظل كبير
- **الحركات**: 
  - Badge متحرك (animate-pulse)
  - Emoji متحرك (animate-bounce)
  - زر يكبر عند hover (scale-110)

### المميزات البصرية:
- 🔢 Emoji كبير (text-7xl)
- 📊 Badge مع النص "TON NIVEAU: [المستوى]"
- 🎯 ثلاث بطاقات معلومات (المستوى، المدة، الأسئلة)
- 🚀 زر كبير بتأثير hover قوي

## 🔍 التحقق من عمل الميزة

### في Console المتصفح:
```javascript
// عند تحميل الصفحة، ستظهر رسائل:
✅ Niveau math de l'élève: CE3
// أو
⚠️ Niveau non trouvé en DB, utilisation de: CE1
```

### في DevTools Network:
- طلب GET إلى: `/api/student-levels/{studentId}/maths`
- الاستجابة: `{ studentId, subject, level, lastUpdated }`

## 🐛 استكشاف الأخطاء

### المشكلة: لا يظهر مستوى الطالب
**الحل:**
1. تحقق من وجود `studentId` في `currentUser`
2. تحقق من وجود بيانات في جدول `student_levels`
3. افحص Console للأخطاء

### المشكلة: API يرجع 404
**الحل:**
1. تأكد من تشغيل `assessment-service`
2. تحقق من URL الصحيح في `API_BASE_URL`
3. تأكد من وجود endpoint في controller

### المشكلة: المستوى دائماً CE1
**الحل:**
- لا توجد بيانات في قاعدة البيانات
- شغّل سكريبت: `database/insert_student_math_levels.sql`

## 📝 ملاحظات مهمة

1. **المستويات المدعومة**: CE1, CE2, CE3, CE4, CE5, CE6 فقط
2. **المادة**: حالياً يدعم الرياضيات ('maths') فقط
3. **التخزين**: البيانات في `student_levels` (assessment-service DB)
4. **الأمان**: يستخدم JWT Token للمصادقة

## 🔮 تطويرات مستقبلية

- [ ] إضافة دعم للغة العربية والفرنسية
- [ ] إضافة إحصائيات عن نتائج الاختبارات السابقة
- [ ] إمكانية تغيير المستوى من واجهة المعلم
- [ ] نظام توصيات ذكي لترقية/تخفيض المستوى
- [ ] إشعارات عند توفر اختبار جديد

## 👥 الفريق

تم تطوير هذه الميزة كجزء من منصة TARL (Teaching at the Right Level)

---

**آخر تحديث**: أكتوبر 2025

