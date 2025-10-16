-- ===============================================
-- Import des Tests CE2 - Mathématiques (العربية فقط)
-- ===============================================
\c tarl_assessments;

DELETE FROM placement_test_questions WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce2');
DELETE FROM placement_test_objectives WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce2');
DELETE FROM placement_tests WHERE subject = 'maths' AND level = 'ce2';

INSERT INTO placement_tests (
    subject, level, level_display_name, description, duration_minutes, max_questions, 
    passing_threshold, objectives_count, is_active, created_at, updated_at
) VALUES (
    'maths', 'ce2', 'CE2 (2ème année)',
    'Test de positionnement en mathématiques pour le niveau CE2.',
    35, 16, 70.0, 6, true, NOW(), NOW()
);

DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce2';
    
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'الأعداد وفهم الأعداد', 'قراءة وكتابة ومقارنة الأعداد حتى 100', 3, NOW(), NOW()),
    (test_id_var, 2, 'العمليات الحسابية', 'الجمع والطرح مع أعداد من رقمين', 4, NOW(), NOW()),
    (test_id_var, 3, 'القياسات والمقادير', 'القياس بالسنتيمتر ومقارنة الأطوال', 2, NOW(), NOW()),
    (test_id_var, 4, 'الهندسة', 'تحديد خصائص الأشكال الهندسية', 2, NOW(), NOW()),
    (test_id_var, 5, 'تنظيم البيانات', 'قراءة وتفسير الجداول البسيطة', 2, NOW(), NOW()),
    (test_id_var, 6, 'حل المسائل', 'حل مسائل بعملية واحدة', 3, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    DECLARE obj1_id BIGINT; obj2_id BIGINT; obj3_id BIGINT; obj4_id BIGINT; obj5_id BIGINT; obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at) VALUES
        -- الأعداد
        (test_id_var, obj1_id, 1, 'اكتب بالأرقام: اثنان وأربعون', 'text_input', '42', 'اثنان وأربعون يكتب 42', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'قارن: 35 ... 53 (استخدم <، > أو =)', 'text_input', '<', '35 < 53 لأن 35 أصغر من 53', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'ما العدد الذي يأتي قبل 50؟ الخيارات: 48، 49، 51، 52', 'multiple_choice', '49', 'قبل 50 يأتي 49', 1, NOW(), NOW()),
        -- العمليات
        (test_id_var, obj2_id, 4, 'احسب: 23 + 14 = ؟', 'text_input', '37', '23 + 14 = 37', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 5, 'احسب: 45 + 32 = ؟', 'text_input', '77', '45 + 32 = 77', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'احسب: 58 - 23 = ؟', 'text_input', '35', '58 - 23 = 35', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 7, 'احسب: 3 × 4 = ؟ الخيارات: 7، 10، 12، 15', 'multiple_choice', '12', '3 × 4 = 12', 1, NOW(), NOW()),
        -- القياسات
        (test_id_var, obj3_id, 8, 'قلم طوله 15 سم. ممحاة طولها 5 سم. ما الفرق؟', 'text_input', '10', '15 - 5 = 10 سم', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 9, '1 متر = كم سنتمتر؟ الخيارات: 10، 50، 100، 1000', 'multiple_choice', '100', '1 متر = 100 سنتمتر', 1, NOW(), NOW()),
        -- الهندسة
        (test_id_var, obj4_id, 10, 'كم ضلعا للمستطيل؟ الخيارات: 3، 4، 5، 6', 'multiple_choice', '4', 'المستطيل له 4 أضلاع', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 11, 'ما الشكل بدون زوايا؟ الخيارات: مربع، مثلث، دائرة، مستطيل', 'multiple_choice', 'دائرة', 'الدائرة ليس لها زوايا', 1, NOW(), NOW()),
        -- البيانات
        (test_id_var, obj5_id, 12, 'الجدول: الاثنين = 5 تلاميذ، الثلاثاء = 8 تلاميذ. أي يوم أكثر؟ الخيارات: الاثنين، الثلاثاء، متساوي', 'multiple_choice', 'الثلاثاء', 'الثلاثاء به 8 تلاميذ، أكثر من 5', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 13, 'عد النجوم: ⭐⭐⭐⭐⭐⭐⭐', 'text_input', '7', 'هناك 7 نجوم', 1, NOW(), NOW()),
        -- المسائل
        (test_id_var, obj6_id, 14, 'فاطمة لديها 20 درهما. اشترت دفترا بـ 12 درهما. كم يبقى؟', 'text_input', '8', 'الباقي = 20 - 12 = 8 دراهم', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 15, 'حافلة بها 15 مقعدا. يوجد 9 أشخاص. كم مقعدا فارغا؟', 'text_input', '6', 'المقاعد الفارغة = 15 - 9 = 6 مقاعد', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 16, 'علي لديه 4 أكياس، كل كيس به 5 حلوى. كم حلوى؟ 💡 مساعدة: اضرب 4 × 5', 'text_input', '20', '4 × 5 = 20 حلوى', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

SELECT '✅ Import CE2 (عربي) - 16 questions' AS status;

