-- ===============================================
-- Import des Tests CE1 - Mathématiques (العربية فقط)
-- ===============================================
\c tarl_assessments;

-- Supprimer l'ancien test CE1
DELETE FROM placement_test_questions WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce1');
DELETE FROM placement_test_objectives WHERE test_id IN (SELECT id FROM placement_tests WHERE subject = 'maths' AND level = 'ce1');
DELETE FROM placement_tests WHERE subject = 'maths' AND level = 'ce1';

INSERT INTO placement_tests (
    subject, level, level_display_name, description, duration_minutes, max_questions, 
    passing_threshold, objectives_count, is_active, created_at, updated_at
) VALUES (
    'maths', 'ce1', 'CE1 (1ère année)',
    'Test de positionnement en mathématiques pour le niveau CE1. Évaluation adaptée aux enfants de 6-7 ans.',
    30, 15, 70.0, 6, true, NOW(), NOW()
);

DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce1';
    
    -- Créer les 6 objectifs
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'الأعداد وفهم الأعداد', 'العد والتعرف على الأعداد من 1 إلى 20', 3, NOW(), NOW()),
    (test_id_var, 2, 'العمليات الحسابية', 'الجمع والطرح البسيط مع أعداد حتى 10', 3, NOW(), NOW()),
    (test_id_var, 3, 'القياسات والمقادير', 'التعرف على الأطوال البسيطة ومقارنة الأحجام', 2, NOW(), NOW()),
    (test_id_var, 4, 'الهندسة', 'التعرف على الأشكال الأساسية (دائرة، مربع، مثلث، مستطيل)', 2, NOW(), NOW()),
    (test_id_var, 5, 'تنظيم البيانات', 'قراءة بيانات بسيطة في جدول أو صورة', 2, NOW(), NOW()),
    (test_id_var, 6, 'حل المسائل', 'حل مسائل بسيطة من الحياة اليومية', 3, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    -- OBJECTIF 1: الأعداد (3 questions)
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'عد من 1 إلى 10. ما العدد بعد 7؟', 'text_input', '8', 'بعد 7 يأتي 8', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'اكتب بالأرقام: خمسة', 'text_input', '5', 'العدد خمسة يكتب 5', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'ما العدد الأكبر؟ الخيارات: 3، 7، 5، 2', 'multiple_choice', '7', '7 هو أكبر عدد بين 3، 7، 5 و 2', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- OBJECTIF 2: العمليات (3 questions)
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 4, 'احسب: 2 + 3 = ؟', 'text_input', '5', '2 + 3 = 5', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 5, 'احسب: 5 + 4 = ؟', 'text_input', '9', '5 + 4 = 9', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'احسب: 7 - 2 = ؟', 'text_input', '5', '7 - 2 = 5', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- OBJECTIF 3: القياسات (2 questions)
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 7, 'ما الشيء الأطول؟ الخيارات: قلم (10 سم)، مسطرة (20 سم)، ممحاة (3 سم)', 'multiple_choice', 'مسطرة (20 سم)', 'المسطرة 20 سم أطول', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 8, 'كم عدد الأصابع في اليد؟ الخيارات: 3، 4، 5، 6', 'multiple_choice', '5', 'اليد لها 5 أصابع', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- OBJECTIF 4: الهندسة (2 questions)
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 9, 'ما الشكل ذو الأربعة جوانب متساوية؟ الخيارات: مثلث، مربع، دائرة، مستطيل', 'multiple_choice', 'مربع', 'المربع له 4 جوانب متساوية', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 10, 'كم زاوية للمثلث؟ الخيارات: 2، 3، 4، 5', 'multiple_choice', '3', 'المثلث له 3 زوايا (رؤوس)', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- OBJECTIF 5: البيانات (2 questions)
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 11, 'الجدول: التفاح = 3، الموز = 5. كم عدد الفواكه؟ الخيارات: 2، 5، 8، 10', 'multiple_choice', '8', 'المجموع = 3 + 5 = 8 فواكه', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 12, 'أحمد لديه 4 كرات. علي لديه 3. من لديه أكثر؟ الخيارات: أحمد، علي، متساوي', 'multiple_choice', 'أحمد', 'أحمد لديه 4 كرات، أكثر من 3', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- OBJECTIF 6: المسائل (3 questions)
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 13, 'سارة لديها 5 حلوى. أمها أعطتها 3. كم لديها الآن؟', 'text_input', '8', 'سارة كان لديها 5، حصلت على 3: 5 + 3 = 8 حلوى', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 14, 'هناك 6 طيور على شجرة. طارت 2. كم بقي؟', 'text_input', '4', 'كان هناك 6 طيور، طارت 2: 6 - 2 = 4 طيور', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 15, 'أحمد لديه 3 تفاحات و 2 برتقالة. كم فاكهة لديه؟', 'text_input', '5', 'مجموع الفواكه = 3 تفاحات + 2 برتقالة = 5 فواكه', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

SELECT '✅ Import CE1 (عربي) terminé - 15 questions' AS status;

