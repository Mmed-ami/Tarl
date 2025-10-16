-- ===============================================
-- Import des Tests CE3 - Mathématiques (العربية فقط)
-- ===============================================
\c tarl_assessments;

DELETE FROM placement_test_questions WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce3');
DELETE FROM placement_test_objectives WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce3');
DELETE FROM placement_tests WHERE subject = 'maths' AND level = 'ce3';

INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('maths', 'ce3', 'CE3 (3ème année)', 'اختبار تحديد المستوى في الرياضيات للمستوى CE3', 40, 20, 70.0, 6, true, NOW(), NOW());

DO $$
DECLARE test_id_var BIGINT; obj1_id BIGINT; obj2_id BIGINT; obj3_id BIGINT; obj4_id BIGINT; obj5_id BIGINT; obj6_id BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce3';
    
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'الأعداد وفهم الأعداد', 'قراءة وكتابة وتحليل الأعداد حتى 1000', 4, NOW(), NOW()),
    (test_id_var, 2, 'العمليات الحسابية', 'العمليات الأربع مع أعداد من ثلاثة أرقام', 4, NOW(), NOW()),
    (test_id_var, 3, 'القياسات والمقادير', 'تحويلات بسيطة وحساب المحيطات', 3, NOW(), NOW()),
    (test_id_var, 4, 'الهندسة', 'الزوايا، الخطوط المتوازية والمتعامدة', 2, NOW(), NOW()),
    (test_id_var, 5, 'تنظيم البيانات', 'قراءة الرسوم البيانية وحساب المتوسطات', 3, NOW(), NOW()),
    (test_id_var, 6, 'حل المسائل', 'مسائل ذات خطوتين', 4, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
    SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
    SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
    SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
    SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
    SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
    
    INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at) VALUES
    (test_id_var, obj1_id, 1, 'اكتب بالأرقام: مائتان وخمسة وثلاثون', 'text_input', '235', 'مائتان وخمسة وثلاثون يكتب 235', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 2, 'قارن: 456 ... 465 (استخدم <، > أو =)', 'text_input', '<', '456 < 465', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 3, 'في العدد 782، ما قيمة الرقم 7؟ الخيارات: 7، 70، 700، 7000', 'multiple_choice', '700', 'الرقم 7 في خانة المئات، إذن 700', 1, NOW(), NOW()),
    (test_id_var, obj1_id, 4, 'حلل العدد 539 = الخيارات: 500+30+9، 50+30+9، 500+3+9، 5+3+9', 'multiple_choice', '500+30+9', '539 = 500 + 30 + 9', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 5, 'احسب: 234 + 156 = ؟', 'text_input', '390', '234 + 156 = 390', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 6, 'احسب: 500 - 237 = ؟', 'text_input', '263', '500 - 237 = 263', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 7, 'احسب: 23 × 3 = ؟', 'text_input', '69', '23 × 3 = 69', 1, NOW(), NOW()),
    (test_id_var, obj2_id, 8, 'احسب: 48 ÷ 6 = ؟', 'text_input', '8', '48 ÷ 6 = 8', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 9, 'حول: 3 أمتار = ؟ سنتمتر 💡 مساعدة: 1 م = 100 سم', 'text_input', '300', '3 م = 3 × 100 = 300 سم', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 10, 'مربع ضلعه 5 سم. ما محيطه؟ 💡 مساعدة: المحيط = 4 × الضلع', 'text_input', '20', 'المحيط = 4 × 5 = 20 سم', 1, NOW(), NOW()),
    (test_id_var, obj3_id, 11, '1 كلغ = كم غراما؟ الخيارات: 10، 100، 1000، 10000', 'multiple_choice', '1000', '1 كلغ = 1000 غرام', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 12, 'كم ضلعا للمثلث؟ الخيارات: 2، 3، 4، 5', 'multiple_choice', '3', 'المثلث له 3 أضلاع', 1, NOW(), NOW()),
    (test_id_var, obj4_id, 13, 'خطان لا يلتقيان أبدا يسميان: الخيارات: متوازيان، متعامدان، مائلان، منحنيان', 'multiple_choice', 'متوازيان', 'الخطوط المتوازية لا تلتقي أبدا', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 14, 'احسب المتوسط: 10، 12، 14 💡 مساعدة: المتوسط = المجموع ÷ العدد', 'text_input', '12', '(10+12+14) ÷ 3 = 36 ÷ 3 = 12', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 15, 'المبيعات: التفاح = 15، الموز = 20، البرتقال = 10. ما الأكثر مبيعا؟ الخيارات: التفاح، الموز، البرتقال', 'multiple_choice', 'الموز', 'الموز بـ 20 وحدة هو الأكثر مبيعا', 1, NOW(), NOW()),
    (test_id_var, obj5_id, 16, 'كم فاكهة في المجموع: 15 تفاحة + 20 موزة + 10 برتقالة =', 'text_input', '45', 'المجموع = 15 + 20 + 10 = 45 فاكهة', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 17, 'فصل به 24 تلميذا. يشكلون 6 مجموعات متساوية. كم تلميذا لكل مجموعة؟', 'text_input', '4', '24 ÷ 6 = 4 تلاميذ لكل مجموعة', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 18, 'أحمد لديه 30 درهما. اشترى 3 أقلام بـ 8 دراهم للواحد. كم يبقى؟ 💡 مساعدة: احسب الثمن الكلي أولا', 'text_input', '6', 'الثمن الكلي = 3 × 8 = 24. الباقي = 30 - 24 = 6 دراهم', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 19, 'إذا كان دفتران بـ 10 دراهم، فكم ثمن 5 دفاتر؟ 💡 مساعدة: اوجد ثمن دفتر واحد', 'text_input', '25', 'دفتر واحد = 10 ÷ 2 = 5 دراهم. 5 دفاتر = 5 × 5 = 25 درهما', 1, NOW(), NOW()),
    (test_id_var, obj6_id, 20, 'حديقة مستطيلة طولها 8 م وعرضها 5 م. ما محيطها؟ 💡 مساعدة: المحيط = 2 × (الطول + العرض)', 'text_input', '26', 'المحيط = 2 × (8 + 5) = 2 × 13 = 26 م', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
END $$;

SELECT '✅ Import CE3 (عربي) - 20 questions' AS status;

