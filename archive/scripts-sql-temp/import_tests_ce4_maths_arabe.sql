-- ===============================================
-- Import des Tests CE4 - Mathématiques (العربية فقط)
-- ===============================================
\c tarl_assessments;

DELETE FROM placement_test_questions WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce4');
DELETE FROM placement_test_objectives WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce4');
DELETE FROM placement_tests WHERE subject = 'maths' AND level = 'ce4';

INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('maths', 'ce4', 'CE4 (4ème année)', 'اختبار تحديد المستوى في الرياضيات للمستوى CE4', 40, 18, 70.0, 6, true, NOW(), NOW());

DO $$
DECLARE test_id_var BIGINT; obj1_id BIGINT; obj2_id BIGINT; obj3_id BIGINT; obj4_id BIGINT; obj5_id BIGINT; obj6_id BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce4';
    
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'الأعداد وفهم الأعداد', 'قراءة وكتابة الأعداد حتى 10000 والكسور البسيطة', 4, NOW(), NOW()),
    (test_id_var, 2, 'العمليات الحسابية', 'الضرب برقمين والقسمة مع باقي', 4, NOW(), NOW()),
    (test_id_var, 3, 'القياسات والمقادير', 'تحويل الوحدات وحساب المساحات', 3, NOW(), NOW()),
    (test_id_var, 4, 'الهندسة', 'خصائص الأشكال والتماثل', 2, NOW(), NOW()),
    (test_id_var, 5, 'تنظيم البيانات', 'جداول معقدة ومخططات بيانية', 2, NOW(), NOW()),
    (test_id_var, 6, 'حل المسائل', 'مسائل بعمليات متعددة', 3, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
    SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
    SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
    SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
    SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
    SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
    
    INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at) VALUES
    (test_id_var, obj1_id, 1, 'اكتب بالأرقام: ثلاثة آلاف ومائتان وأربعون', 'text_input', '3240', 'ثلاثة آلاف ومائتان وأربعون = 3240', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 2, 'قارن: 5 678 ... 5 768', 'text_input', '<', '5678 < 5768', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 3, 'في العدد 8 452، ما قيمة الرقم 4؟ الخيارات: 4، 40، 400، 4000', 'multiple_choice', '400', 'الرقم 4 في خانة المئات = 400', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 4, 'ما الكسر الذي يمثل "النصف"؟ الخيارات: 1/2، 1/3، 1/4، 2/3', 'multiple_choice', '1/2', 'النصف يمثل بالكسر 1/2', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 5, 'احسب: 345 + 278 = ؟', 'text_input', '623', '345 + 278 = 623', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 6, 'احسب: 800 - 456 = ؟', 'text_input', '344', '800 - 456 = 344', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 7, 'احسب: 34 × 5 = ؟ 💡 مساعدة: (30 × 5) + (4 × 5)', 'text_input', '170', '34 × 5 = 170', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 8, 'احسب: 56 ÷ 7 = ؟', 'text_input', '8', '56 ÷ 7 = 8', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 9, 'حول: 2 كلم = ؟ متر 💡 مساعدة: 1 كلم = 1000 م', 'text_input', '2000', '2 كلم = 2000 متر', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 10, 'مستطيل طوله 6 سم وعرضه 4 سم. ما مساحته؟ 💡 مساعدة: المساحة = الطول × العرض', 'text_input', '24', 'المساحة = 6 × 4 = 24 سم²', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 11, 'حول: 2 كلغ و 500 غ = ؟ غرام', 'text_input', '2500', '2 كلغ 500 غ = 2500 غرام', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 12, 'كم ضلعا للخماسي؟ الخيارات: 4، 5، 6، 7', 'multiple_choice', '5', 'الخماسي له 5 أضلاع', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 13, 'هل المربع مستطيل أيضا؟ الخيارات: نعم، لا', 'multiple_choice', 'نعم', 'المربع هو مستطيل خاص بجميع أضلاعه متساوية', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 14, 'احسب المتوسط: 8، 10، 12', 'text_input', '10', '(8+10+12) ÷ 3 = 10', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 15, 'النقط: 15، 18، 12. ما أعلى نقطة؟ الخيارات: 12، 15، 18', 'multiple_choice', '18', '18 هي أعلى نقطة', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 16, 'حافلة بها 45 مقعدا. صعد 18 شخصا ثم 12. كم مقعدا فارغا؟', 'text_input', '15', 'المقاعد المشغولة = 30. الفارغة = 45 - 30 = 15', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 17, 'فاطمة لديها 80 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 12 درهما. كم يبقى؟', 'text_input', '33', 'المصروفات = 47. الباقي = 33 درهما', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 18, 'إذا كانت 4 تفاحات بـ 12 درهما، فكم ثمن 6 تفاحات؟', 'text_input', '18', 'تفاحة واحدة = 3 دراهم. 6 تفاحات = 18 درهما', 1, NOW(), NOW())
    ON CONFLICT DO NOTHING;
END $$;

SELECT '✅ Import CE4 (عربي) - 18 questions' AS status;

