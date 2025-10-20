-- =====================================================
-- TESTS DE POSITIONNEMENT TARL - NIVEAUX CE3-CE6
-- المستويات 3-6
-- =====================================================

\c tarl_assessments;

BEGIN;

-- =====================================================
-- NIVEAU 3 : CE3 (المستوى الثالث)
-- =====================================================

DO $$
DECLARE
    test_ce3_maths_id BIGINT;
    obj_1_id BIGINT;
    obj_2_id BIGINT;
    obj_3_id BIGINT;
    obj_4_id BIGINT;
    obj_5_id BIGINT;
BEGIN
    INSERT INTO placement_tests (
        subject, level, level_display_name, description,
        duration_minutes, max_questions, passing_threshold, objectives_count, is_active
    ) VALUES (
        'maths', 'CE3', 'CE3 - المستوى الثالث',
        'Test de positionnement mathématiques CE3 selon méthodologie TARL',
        30, 20, 70.00, 5, true
    ) RETURNING id INTO test_ce3_maths_id;

    -- === OBJECTIF 1 : Grands nombres ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce3_maths_id, 1, 'Numération (الأعداد)',
        'Nombres jusqu''à 10 000, décimaux simples',
        4, 70.00
    ) RETURNING id INTO obj_1_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce3_maths_id, obj_1_id, 1, 'اكتب بالأرقام | Écris : deux mille quatre cent cinquante', 'text', NULL, '2450', '2450', 'easy', 90, 1.0),
    (test_ce3_maths_id, obj_1_id, 2, 'قارن | Compare : 3 456 ... 3 465', 'multiple_choice', '["<", ">", "="]'::jsonb, '<', '3456 < 3465', 'medium', 90, 1.0),
    (test_ce3_maths_id, obj_1_id, 3, 'ما قيمة 5 في 5 842؟ | Valeur du 5 dans 5842 ?', 'multiple_choice', '["5", "50", "500", "5000"]'::jsonb, '5000', 'Position des milliers', 'medium', 90, 1.0),
    (test_ce3_maths_id, obj_1_id, 4, 'اكتب كسر | Écris : 5 dixièmes (0,5)', 'text', NULL, '0.5', '5 dixièmes = 0,5', 'medium', 120, 1.0);

    -- === OBJECTIF 2 : Opérations complexes ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce3_maths_id, 2, 'Opérations (العمليات)',
        'Multiplication à 2 chiffres, division',
        4, 70.00
    ) RETURNING id INTO obj_2_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce3_maths_id, obj_2_id, 5, 'احسب | Calcule : 234 + 567 = ?', 'text', NULL, '801', '234 + 567 = 801', 'easy', 120, 1.0),
    (test_ce3_maths_id, obj_2_id, 6, 'احسب | Calcule : 23 × 4 = ?', 'text', NULL, '92', '23 × 4 = 92', 'medium', 150, 1.0),
    (test_ce3_maths_id, obj_2_id, 7, 'احسب | Calcule : 72 ÷ 8 = ?', 'text', NULL, '9', '72 ÷ 8 = 9', 'medium', 150, 1.0),
    (test_ce3_maths_id, obj_2_id, 8, 'احسب | Calcule : 15 × 12 = ?', 'text', NULL, '180', '15 × 12 = 180', 'hard', 180, 2.0);

    -- === OBJECTIF 3 : Géométrie avancée ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce3_maths_id, 3, 'Géométrie (الهندسة)',
        'Périmètre, aire, parallélogramme',
        4, 70.00
    ) RETURNING id INTO obj_3_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce3_maths_id, obj_3_id, 9, 'كم ضلعا للسداسي؟ | Combien de côtés a un hexagone ?', 'multiple_choice', '["4", "5", "6", "8"]'::jsonb, '6', 'Hexagone = 6 côtés', 'easy', 60, 1.0),
    (test_ce3_maths_id, obj_3_id, 10, 'محيط مستطيل | Périmètre rectangle L=10cm, l=6cm', 'text', '32', '2×(10+6) = 32 cm', 'medium', 150, 2.0),
    (test_ce3_maths_id, obj_3_id, 11, 'مساحة مستطيل | Aire rectangle L=8m, l=5m', 'text', '40', '8 × 5 = 40 m²', 'medium', 150, 2.0),
    (test_ce3_maths_id, obj_3_id, 12, 'زاوية قائمة تساوي | Un angle droit = ? degrés', 'multiple_choice', '["45", "60", "90", "180"]'::jsonb, '90', 'Angle droit = 90°', 'medium', 90, 1.0);

    -- === OBJECTIF 4 : Mesures et conversions ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce3_maths_id, 4, 'Mesures (القياسات)',
        'Conversions m/cm/mm, kg/g, L/mL',
        4, 70.00
    ) RETURNING id INTO obj_4_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce3_maths_id, obj_4_id, 13, 'حول | Convertis : 4,5 m = ? cm', 'text', '450', '4,5 m = 450 cm', 'medium', 120, 1.0),
    (test_ce3_maths_id, obj_4_id, 14, 'حول | Convertis : 3 kg 250 g = ? g', 'text', '3250', '3000 + 250 = 3250 g', 'medium', 150, 2.0),
    (test_ce3_maths_id, obj_4_id, 15, 'حول | Convertis : 2,5 L = ? mL', 'text', '2500', '2,5 L = 2500 mL', 'medium', 120, 1.0),
    (test_ce3_maths_id, obj_4_id, 16, 'الساعة | Durée entre 9h30 et 11h15 ?', 'text', '105', '1h45 = 105 minutes', 'hard', 180, 2.0);

    -- === OBJECTIF 5 : Problèmes complexes ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce3_maths_id, 5, 'Résolution de problèmes',
        'Problèmes à plusieurs étapes',
        4, 70.00
    ) RETURNING id INTO obj_5_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce3_maths_id, obj_5_id, 17, 'اشترى محمد 5 دفاتر بـ 8 دراهم للواحد. كم دفع؟ | 5 cahiers à 8 DH chacun. Total ?', 'text', '40', '5 × 8 = 40 DH', 'medium', 150, 2.0),
    (test_ce3_maths_id, obj_5_id, 18, 'قطار به 245 راكبا. نزل 89. كم بقي؟ | Train : 245 passagers, 89 descendent. Reste ?', 'text', '156', '245 - 89 = 156', 'medium', 150, 2.0),
    (test_ce3_maths_id, obj_5_id, 19, 'حديقة طولها 20م وعرضها 15م. ما مساحتها؟ | Jardin 20m×15m. Aire ?', 'text', '300', '20 × 15 = 300 m²', 'hard', 180, 3.0),
    (test_ce3_maths_id, obj_5_id, 20, 'متوسط 12، 15، 18 هو | Moyenne de 12, 15, 18 ?', 'text', '15', '(12+15+18)÷3 = 15', 'hard', 180, 3.0);

    RAISE NOTICE '✅ Test CE3 Mathématiques créé avec 20 questions';
END $$;

-- =====================================================
-- NIVEAU 4 : CE4 (المستوى الرابع)
-- =====================================================

DO $$
DECLARE
    test_ce4_maths_id BIGINT;
    obj_1_id BIGINT;
    obj_2_id BIGINT;
    obj_3_id BIGINT;
    obj_4_id BIGINT;
    obj_5_id BIGINT;
BEGIN
    INSERT INTO placement_tests (
        subject, level, level_display_name, description,
        duration_minutes, max_questions, passing_threshold, objectives_count, is_active
    ) VALUES (
        'maths', 'CE4', 'CE4 - المستوى الرابع',
        'Test de positionnement mathématiques CE4 selon méthodologie TARL',
        30, 20, 70.00, 5, true
    ) RETURNING id INTO test_ce4_maths_id;

    -- === OBJECTIF 1 : Nombres et fractions ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce4_maths_id, 1, 'Numération (الأعداد)',
        'Grands nombres, fractions, décimaux',
        4, 70.00
    ) RETURNING id INTO obj_1_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce4_maths_id, obj_1_id, 1, 'اكتب | Écris : quinze mille trois cent vingt', 'text', '15320', '15320', 'easy', 90, 1.0),
    (test_ce4_maths_id, obj_1_id, 2, 'ما يساوي 3/4 ؟ | 3/4 en décimal ?', 'multiple_choice', '["0.25", "0.5", "0.75", "1.5"]'::jsonb, '0.75', '3÷4 = 0.75', 'medium', 120, 1.0),
    (test_ce4_maths_id, obj_1_id, 3, 'قارن | Compare : 2/3 ... 3/4', 'multiple_choice', '["<", ">", "="]'::jsonb, '<', '2/3 ≈ 0.67 < 3/4 = 0.75', 'hard', 150, 2.0),
    (test_ce4_maths_id, obj_1_id, 4, 'بسط | Simplifie : 4/8', 'multiple_choice', '["1/2", "2/4", "4/8", "8/4"]'::jsonb, '1/2', '4/8 = 1/2', 'medium', 120, 1.0);

    -- === OBJECTIF 2 : Calculs avancés ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce4_maths_id, 2, 'Calcul (الحساب)',
        'Multiplication, division avec reste, décimaux',
        4, 70.00
    ) RETURNING id INTO obj_2_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce4_maths_id, obj_2_id, 5, 'احسب | Calcule : 456 + 789 = ?', 'text', '1245', '456 + 789 = 1245', 'easy', 120, 1.0),
    (test_ce4_maths_id, obj_2_id, 6, 'احسب | Calcule : 35 × 24 = ?', 'text', '840', '35 × 24 = 840', 'medium', 180, 2.0),
    (test_ce4_maths_id, obj_2_id, 7, 'احسب | Calcule : 156 ÷ 12 = ?', 'text', '13', '156 ÷ 12 = 13', 'medium', 180, 2.0),
    (test_ce4_maths_id, obj_2_id, 8, 'احسب | Calcule : 4,5 + 2,75 = ?', 'text', '7.25', '4,5 + 2,75 = 7,25', 'medium', 150, 2.0);

    -- === OBJECTIF 3 : Géométrie et mesures ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce4_maths_id, 3, 'Géométrie (الهندسة)',
        'Aires, volumes, angles',
        4, 70.00
    ) RETURNING id INTO obj_3_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce4_maths_id, obj_3_id, 9, 'مساحة مربع ضلعه 8 سم | Aire carré côté 8cm', 'text', '64', '8 × 8 = 64 cm²', 'medium', 150, 2.0),
    (test_ce4_maths_id, obj_3_id, 10, 'محيط دائرة قطرها 10 سم (π=3,14) | Circonférence cercle d=10cm', 'text', '31.4', '10 × 3,14 = 31,4 cm', 'hard', 180, 3.0),
    (test_ce4_maths_id, obj_3_id, 11, 'حجم مكعب ضلعه 5 سم | Volume cube côté 5cm', 'text', '125', '5×5×5 = 125 cm³', 'hard', 180, 3.0),
    (test_ce4_maths_id, obj_3_id, 12, 'زاوية مستقيمة | Angle plat = ? degrés', 'multiple_choice', '["90", "180", "270", "360"]'::jsonb, '180', 'Angle plat = 180°', 'medium', 90, 1.0);

    -- === OBJECTIF 4 : Mesures et conversions ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce4_maths_id, 4, 'Mesures (القياسات)',
        'Conversions complexes, échelles',
        4, 70.00
    ) RETURNING id INTO obj_4_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce4_maths_id, obj_4_id, 13, 'حول | Convertis : 2,8 km = ? m', 'text', '2800', '2,8 km = 2800 m', 'medium', 120, 1.0),
    (test_ce4_maths_id, obj_4_id, 14, 'حول | Convertis : 4,5 tonnes = ? kg', 'text', '4500', '4,5 t = 4500 kg', 'medium', 120, 1.0),
    (test_ce4_maths_id, obj_4_id, 15, 'سلم | Échelle 1/100. 5cm sur plan = ? m réel', 'text', '5', '5cm × 100 = 500cm = 5m', 'hard', 180, 3.0),
    (test_ce4_maths_id, obj_4_id, 16, 'سرعة | Vitesse : 120 km en 2h = ? km/h', 'text', '60', '120 ÷ 2 = 60 km/h', 'hard', 180, 2.0);

    -- === OBJECTIF 5 : Problèmes et proportionnalité ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce4_maths_id, 5, 'Résolution de problèmes',
        'Proportionnalité, pourcentages',
        4, 70.00
    ) RETURNING id INTO obj_5_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce4_maths_id, obj_5_id, 17, '3 كتب بـ 45 درهم. ثمن 5 كتب؟ | 3 livres=45 DH. 5 livres=?', 'text', '75', '45÷3=15, 15×5=75 DH', 'medium', 180, 2.0),
    (test_ce4_maths_id, obj_5_id, 18, '25% من 80 | 25% de 80 = ?', 'text', '20', '80 × 0.25 = 20', 'hard', 180, 3.0),
    (test_ce4_maths_id, obj_5_id, 19, 'حقل 150م×80م. مساحته بالهكتار؟ | Champ 150m×80m en hectares', 'text', '1.2', '12000m² = 1,2 ha', 'hard', 240, 3.0),
    (test_ce4_maths_id, obj_5_id, 20, 'متوسط 15، 18، 21، 22 | Moyenne de 15, 18, 21, 22', 'text', '19', '(15+18+21+22)÷4=19', 'hard', 180, 3.0);

    RAISE NOTICE '✅ Test CE4 Mathématiques créé avec 20 questions';
END $$;

-- À continuer pour CE5 et CE6...

COMMIT;

SELECT 
    level,
    subject,
    max_questions,
    objectives_count,
    duration_minutes
FROM placement_tests
WHERE level IN ('CE3', 'CE4')
ORDER BY level;

\echo ''
\echo '========================================='
\echo 'TESTS TARL CE3-CE4 CRÉÉS !'
\echo '========================================='
\echo ''

