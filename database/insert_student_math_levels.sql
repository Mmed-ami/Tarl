-- ========================================
-- إضافة مستويات الرياضيات للطلاب
-- ========================================
-- هذا الملف يضيف مستويات الرياضيات للطلاب في جدول student_levels
-- كل طالب سيحصل على مستوى من CE1 إلى CE6

-- حذف البيانات القديمة للرياضيات (إذا وجدت)
DELETE FROM student_levels WHERE subject = 'maths';

-- إدراج مستويات الرياضيات للطلاب
-- ملاحظة: يجب تعديل student_id حسب الطلاب الموجودين في قاعدة البيانات

-- مثال: إذا كان عندك طلاب بأرقام من 1 إلى 20
-- يمكنك توزيعهم على المستويات المختلفة

-- طلاب المستوى CE1 (أرقام 1-3)
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (1, 'maths', 'CE1', NOW(), NOW(), NOW()),
  (2, 'maths', 'CE1', NOW(), NOW(), NOW()),
  (3, 'maths', 'CE1', NOW(), NOW(), NOW());

-- طلاب المستوى CE2 (أرقام 4-6)
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (4, 'maths', 'CE2', NOW(), NOW(), NOW()),
  (5, 'maths', 'CE2', NOW(), NOW(), NOW()),
  (6, 'maths', 'CE2', NOW(), NOW(), NOW());

-- طلاب المستوى CE3 (أرقام 7-9)
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (7, 'maths', 'CE3', NOW(), NOW(), NOW()),
  (8, 'maths', 'CE3', NOW(), NOW(), NOW()),
  (9, 'maths', 'CE3', NOW(), NOW(), NOW());

-- طلاب المستوى CE4 (أرقام 10-12)
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (10, 'maths', 'CE4', NOW(), NOW(), NOW()),
  (11, 'maths', 'CE4', NOW(), NOW(), NOW()),
  (12, 'maths', 'CE4', NOW(), NOW(), NOW());

-- طلاب المستوى CE5 (أرقام 13-15)
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (13, 'maths', 'CE5', NOW(), NOW(), NOW()),
  (14, 'maths', 'CE5', NOW(), NOW(), NOW()),
  (15, 'maths', 'CE5', NOW(), NOW(), NOW());

-- طلاب المستوى CE6 (أرقام 16-20)
INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at)
VALUES 
  (16, 'maths', 'CE6', NOW(), NOW(), NOW()),
  (17, 'maths', 'CE6', NOW(), NOW(), NOW()),
  (18, 'maths', 'CE6', NOW(), NOW(), NOW()),
  (19, 'maths', 'CE6', NOW(), NOW(), NOW()),
  (20, 'maths', 'CE6', NOW(), NOW(), NOW());

-- التحقق من النتائج
SELECT 
  sl.student_id,
  sl.subject,
  sl.level,
  sl.last_updated
FROM student_levels sl
WHERE sl.subject = 'maths'
ORDER BY sl.level, sl.student_id;

-- ========================================
-- ملاحظات:
-- ========================================
-- 1. يجب تشغيل هذا الملف على قاعدة البيانات tarl_assessments
-- 2. تأكد من أن أرقام student_id موجودة في جدول students
-- 3. يمكنك إضافة المزيد من الطلاب بنفس الطريقة
-- 4. المستويات المتاحة: CE1, CE2, CE3, CE4, CE5, CE6
-- 5. هذا يعمل مع جدول student_levels في assessment-service

-- مثال: للحصول على مستوى طالب معين
-- SELECT * FROM student_levels WHERE student_id = 1 AND subject = 'maths';

-- مثال: لتحديث مستوى طالب معين
-- UPDATE student_levels 
-- SET level = 'CE3', last_updated = NOW(), updated_at = NOW()
-- WHERE student_id = 1 AND subject = 'maths';

