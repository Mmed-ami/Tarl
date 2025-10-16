-- ===============================================
-- Import des Tests CE5 - Mathématiques (العربية فقط)
-- ===============================================
\c tarl_assessments;

DELETE FROM placement_test_questions WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce5');
DELETE FROM placement_test_objectives WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce5');
DELETE FROM placement_tests WHERE subject = 'maths' AND level = 'ce5';

INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('maths', 'ce5', 'CE5 (5ème année)', 'اختبار تحديد المستوى في الرياضيات للمستوى CE5', 45, 20, 70.0, 6, true, NOW(), NOW());

DO $$
DECLARE test_id_var BIGINT; obj1_id BIGINT; obj2_id BIGINT; obj3_id BIGINT; obj4_id BIGINT; obj5_id BIGINT; obj6_id BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce5';
    
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'الأعداد وفهم الأعداد', 'الأعداد العشرية والكسور المتكافئة', 4, NOW(), NOW()),
    (test_id_var, 2, 'العمليات الحسابية', 'عمليات على الأعداد العشرية ومقدمة في الجبر', 4, NOW(), NOW()),
    (test_id_var, 3, 'القياسات والمقادير', 'تحويلات معقدة والحجوم', 3, NOW(), NOW()),
    (test_id_var, 4, 'الهندسة', 'حساب المساحات وحجوم المجسمات', 2, NOW(), NOW()),
    (test_id_var, 5, 'تنظيم البيانات', 'الوسيط، المدى والنسب المئوية', 3, NOW(), NOW()),
    (test_id_var, 6, 'حل المسائل', 'التناسب ومسائل معقدة', 4, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
    SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
    SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
    SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
    SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
    SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
    
    INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at) VALUES
    (test_id_var, obj1_id, 1, 'اكتب بالأرقام: ثلاثة آلاف وسبعمائة واثنان وخمسون', 'text_input', '3752', 'ثلاثة آلاف وسبعمائة واثنان وخمسون = 3752', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 2, 'قارن: 4,25 ... 4,3', 'text_input', '<', '4,25 < 4,30', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 3, 'ما الكسر المكافئ لـ 1/2؟ الخيارات: 2/4، 1/3، 3/5، 2/3', 'multiple_choice', '2/4', '1/2 = 2/4', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 4, 'في العدد 25 847، ما قيمة الرقم 5؟ الخيارات: 5، 50، 500، 5000', 'multiple_choice', '5000', 'الرقم 5 في خانة الآلاف = 5000', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 5, 'احسب: 234,5 + 67,8 = ؟', 'text_input', '302.3', '234,5 + 67,8 = 302,3', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 6, 'احسب: 45 × 12 = ؟', 'text_input', '540', '45 × 12 = 540', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 7, 'حل المعادلة: x + 8 = 20', 'text_input', '12', 'x = 20 - 8 = 12', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 8, 'احسب: 2/5 + 1/5 = ؟ الخيارات: 3/10، 3/5، 1/5، 2/5', 'multiple_choice', '3/5', '2/5 + 1/5 = 3/5', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 9, 'حول: 1,5 متر = ؟ سنتمتر', 'text_input', '150', '1,5 م = 150 سم', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 10, 'مكعب حرفه 3 سم. ما حجمه؟ 💡 مساعدة: الحجم = الحرف³', 'text_input', '27', 'الحجم = 3 × 3 × 3 = 27 سم³', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 11, 'احسب مساحة مستطيل 9 سم × 6 سم', 'text_input', '54', 'المساحة = 9 × 6 = 54 سم²', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 12, 'في مثلث، زاويتان تقيسان 50° و 60°. ما الزاوية الثالثة؟ 💡 مساعدة: المجموع = 180°', 'text_input', '70', 'الزاوية الثالثة = 180 - 50 - 60 = 70°', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 13, 'كم وجها للمكعب؟ الخيارات: 4، 5، 6، 8', 'multiple_choice', '6', 'المكعب له 6 وجوه', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 14, 'احسب المتوسط: 10، 14، 16، 20', 'text_input', '15', '(10+14+16+20) ÷ 4 = 15', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 15, 'احسب: 20% من 50 = ؟', 'text_input', '10', '50 × 0,20 = 10', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 16, 'ما الوسيط: 5، 8، 10، 12، 15؟ الخيارات: 8، 10، 12، 15', 'multiple_choice', '10', 'الوسيط (القيمة الوسطى) هو 10', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 17, 'قطار يسير بسرعة 80 كلم/س لمدة 2,5 ساعة. ما المسافة؟ 💡 مساعدة: المسافة = السرعة × الوقت', 'text_input', '200', 'المسافة = 80 × 2,5 = 200 كلم', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 18, 'أحمد قرأ 2/5 من كتاب 150 صفحة. كم صفحة قرأ؟', 'text_input', '60', '150 × 2/5 = 60 صفحة', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 19, 'إذا بنى 3 عمال جدارا في 6 أيام، كم يوما لـ 6 عمال؟', 'text_input', '3', '6 عمال = ضعف العدد. الوقت ÷ 2 = 3 أيام', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 20, 'قميص ثمنه 120 درهما. مع تخفيض 25%، ما الثمن النهائي؟', 'text_input', '90', 'التخفيض = 30. الثمن = 120 - 30 = 90 درهما', 1, NOW(), NOW())
    ON CONFLICT DO NOTHING;
END $$;

SELECT '✅ Import CE5 (عربي) - 20 questions' AS status;

