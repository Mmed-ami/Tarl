-- =====================================================
-- TESTS DE POSITIONNEMENT TARL COMPLETS
-- Niveaux CE1-CE6 (المستويات 1-6)
-- =====================================================
-- Date : 11 Octobre 2025
-- Méthodologie : TARL (Teaching at the Right Level)
-- =====================================================

-- Connexion à la base de données
\c tarl_assessments;

BEGIN;

-- =====================================================
-- NIVEAU 1 : CE1 (المستوى الأول)
-- =====================================================

-- Test CE1 - Mathématiques
DO $$
DECLARE
    test_ce1_maths_id BIGINT;
    obj_1_id BIGINT;
    obj_2_id BIGINT;
    obj_3_id BIGINT;
    obj_4_id BIGINT;
    obj_5_id BIGINT;
BEGIN
    -- Créer le test
    INSERT INTO placement_tests (
        subject, level, level_display_name, description,
        duration_minutes, max_questions, passing_threshold, objectives_count, is_active
    ) VALUES (
        'maths', 'CE1', 'CE1 - المستوى الأول', 
        'Test de positionnement mathématiques CE1 selon méthodologie TARL',
        30, 15, 70.00, 5, true
    ) RETURNING id INTO test_ce1_maths_id;

    -- === OBJECTIF 1 : Numération (الأعداد) ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce1_maths_id, 1, 'Numération (الأعداد)',
        'Compter, reconnaître et écrire les nombres de 1 à 100',
        3, 70.00
    ) RETURNING id INTO obj_1_id;

    -- Q1.1 : Reconnaître les nombres
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_1_id, 1,
        'ما هو العدد؟ (Quel est ce nombre ?) 7',
        'multiple_choice',
        '["سبعة (sept)", "ستة (six)", "ثمانية (huit)", "تسعة (neuf)"]'::jsonb,
        'سبعة (sept)',
        'Le nombre 7 se lit "sept" en français et "سبعة" en arabe',
        'easy', 60, 1.0
    );

    -- Q1.2 : Compter jusqu'à 20
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_1_id, 2,
        'عد من 1 إلى 10 | Compte de 1 à 10. Quel nombre vient après 9 ?',
        'text', '10',
        'Après 9 vient 10',
        'easy', 60, 1.0
    );

    -- Q1.3 : Ordre des nombres
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_1_id, 3,
        'رتب الأعداد | Range dans l''ordre : 5, 2, 8',
        'multiple_choice',
        '["2, 5, 8", "8, 5, 2", "5, 2, 8", "2, 8, 5"]'::jsonb,
        '2, 5, 8',
        'L''ordre croissant : 2, 5, 8',
        'medium', 90, 1.0
    );

    -- === OBJECTIF 2 : Opérations de base (العمليات الأساسية) ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce1_maths_id, 2, 'Opérations de base (العمليات)',
        'Addition et soustraction simples (nombres < 20)',
        3, 70.00
    ) RETURNING id INTO obj_2_id;

    -- Q2.1 : Addition simple
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_2_id, 4,
        'احسب | Calcule : 3 + 2 = ?',
        'text', '5',
        '3 + 2 = 5',
        'easy', 60, 1.0
    );

    -- Q2.2 : Addition avec 10
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_2_id, 5,
        'احسب | Calcule : 7 + 3 = ?',
        'text', '10',
        '7 + 3 = 10',
        'easy', 60, 1.0
    );

    -- Q2.3 : Soustraction simple
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_2_id, 6,
        'احسب | Calcule : 8 - 3 = ?',
        'text', '5',
        '8 - 3 = 5',
        'medium', 90, 1.0
    );

    -- === OBJECTIF 3 : Formes géométriques (الأشكال) ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce1_maths_id, 3, 'Formes (الأشكال)',
        'Reconnaître les formes de base',
        3, 70.00
    ) RETURNING id INTO obj_3_id;

    -- Q3.1 : Reconnaître un carré
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_3_id, 7,
        'ما هو هذا الشكل؟ | Quelle est cette forme ? Un carré a :',
        'multiple_choice',
        '["3 côtés", "4 côtés égaux", "5 côtés", "6 côtés"]'::jsonb,
        '4 côtés égaux',
        'Un carré a 4 côtés égaux (مربع له 4 أضلاع متساوية)',
        'easy', 60, 1.0
    );

    -- Q3.2 : Cercle
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_3_id, 8,
        'أي شكل دائري؟ | Quelle forme est ronde ?',
        'multiple_choice',
        '["Carré (مربع)", "Triangle (مثلث)", "Cercle (دائرة)", "Rectangle (مستطيل)"]'::jsonb,
        'Cercle (دائرة)',
        'Le cercle est la forme ronde (الدائرة شكل مستدير)',
        'easy', 60, 1.0
    );

    -- Q3.3 : Triangle
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_3_id, 9,
        'كم ضلعا للمثلث؟ | Combien de côtés a un triangle ?',
        'multiple_choice',
        '["2", "3", "4", "5"]'::jsonb,
        '3',
        'Un triangle a 3 côtés (المثلث له 3 أضلاع)',
        'medium', 90, 1.0
    );

    -- === OBJECTIF 4 : Mesures simples (القياسات) ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce1_maths_id, 4, 'Mesures (القياسات)',
        'Comparer et mesurer (grand, petit, long, court)',
        3, 70.00
    ) RETURNING id INTO obj_4_id;

    -- Q4.1 : Comparer (plus grand)
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_4_id, 10,
        'أيهما أكبر؟ | Quel nombre est plus grand : 5 ou 8 ?',
        'multiple_choice',
        '["5", "8", "Égaux (متساويان)", "Impossible"]'::jsonb,
        '8',
        '8 est plus grand que 5 (8 أكبر من 5)',
        'easy', 60, 1.0
    );

    -- Q4.2 : Comparer (plus petit)
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_4_id, 11,
        'أيهما أصغر؟ | Quel nombre est plus petit : 12 ou 9 ?',
        'multiple_choice',
        '["12", "9", "Égaux", "20"]'::jsonb,
        '9',
        '9 est plus petit que 12 (9 أصغر من 12)',
        'easy', 60, 1.0
    );

    -- Q4.3 : Longueur
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_4_id, 12,
        'ما هو الأطول؟ | Qu''est-ce qui est plus long : 10 cm ou 5 cm ?',
        'multiple_choice',
        '["5 cm", "10 cm", "Pareil", "Aucun"]'::jsonb,
        '10 cm',
        '10 cm est plus long que 5 cm',
        'medium', 90, 1.0
    );

    -- === OBJECTIF 5 : Problèmes simples (المسائل) ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce1_maths_id, 5, 'Problèmes (المسائل)',
        'Résoudre des problèmes simples du quotidien',
        3, 70.00
    ) RETURNING id INTO obj_5_id;

    -- Q5.1 : Problème d'addition
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_5_id, 13,
        'عند أحمد 3 تفاحات. أعطته أمه 2. كم تفاحة عنده الآن؟ | Ahmed a 3 pommes. Sa mère lui en donne 2. Combien en a-t-il maintenant ?',
        'text', '5',
        'Ahmed avait 3 pommes + 2 pommes = 5 pommes',
        'easy', 120, 1.0
    );

    -- Q5.2 : Problème de soustraction
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_5_id, 14,
        'لدى فاطمة 7 أقلام. أعطت 3 لصديقتها. كم قلما بقي؟ | Fatima a 7 stylos. Elle en donne 3 à son amie. Combien lui en reste-t-il ?',
        'text', '4',
        'Fatima avait 7 stylos - 3 stylos = 4 stylos',
        'medium', 120, 1.0
    );

    -- Q5.3 : Problème de comparaison
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce1_maths_id, obj_5_id, 15,
        'عند سارة 6 كتب وعند محمد 4 كتب. من لديه أكثر؟ | Sara a 6 livres et Mohamed en a 4. Qui en a le plus ?',
        'multiple_choice',
        '["Sara (سارة)", "Mohamed (محمد)", "Pareil (نفس العدد)", "On ne sait pas"]'::jsonb,
        'Sara (سارة)',
        'Sara a 6 livres, Mohamed a 4 livres. 6 > 4, donc Sara en a plus',
        'medium', 120, 1.0
    );

    RAISE NOTICE '✅ Test CE1 Mathématiques créé avec 15 questions';
END $$;

-- =====================================================
-- NIVEAU 2 : CE2 (المستوى الثاني)
-- =====================================================

DO $$
DECLARE
    test_ce2_maths_id BIGINT;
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
        'maths', 'CE2', 'CE2 - المستوى الثاني',
        'Test de positionnement mathématiques CE2 selon méthodologie TARL',
        30, 18, 70.00, 5, true
    ) RETURNING id INTO test_ce2_maths_id;

    -- === OBJECTIF 1 : Numération avancée ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce2_maths_id, 1, 'Numération (الأعداد)',
        'Lire, écrire et comparer les nombres jusqu''à 1000',
        4, 70.00
    ) RETURNING id INTO obj_1_id;

    -- Q1.1 : Écrire en chiffres
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_1_id, 1,
        'اكتب بالأرقام | Écris en chiffres : cent vingt-trois (مئة وثلاثة وعشرون)',
        'text', '123',
        'Cent vingt-trois = 123',
        'easy', 90, 1.0
    );

    -- Q1.2 : Comparer avec <, >, =
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_1_id, 2,
        'قارن | Compare : 256 ... 265',
        'multiple_choice',
        '["<", ">", "="]'::jsonb,
        '<',
        '256 est plus petit que 265, donc 256 < 265',
        'medium', 90, 1.0
    );

    -- Q1.3 : Décomposer
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_1_id, 3,
        'حلل العدد | 345 = 300 + 40 + ?',
        'multiple_choice',
        '["5", "4", "3", "45"]'::jsonb,
        '5',
        '345 = 300 + 40 + 5',
        'medium', 90, 1.0
    );

    -- Q1.4 : Valeur de position
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_1_id, 4,
        'في العدد 728، ما قيمة الرقم 7؟ | Dans 728, quelle est la valeur du chiffre 7 ?',
        'multiple_choice',
        '["7", "70", "700", "7000"]'::jsonb,
        '700',
        'Le 7 est à la position des centaines : 700',
        'medium', 90, 1.0
    );

    -- === OBJECTIF 2 : Multiplication et division ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce2_maths_id, 2, 'Multiplication et Division',
        'Tables de multiplication et divisions simples',
        4, 70.00
    ) RETURNING id INTO obj_2_id;

    -- Q2.1 : Table de 2
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_2_id, 5,
        'احسب | Calcule : 2 × 5 = ?',
        'text', '10',
        '2 × 5 = 10',
        'easy', 60, 1.0
    );

    -- Q2.2 : Table de 3
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_2_id, 6,
        'احسب | Calcule : 3 × 4 = ?',
        'text', '12',
        '3 × 4 = 12',
        'easy', 90, 1.0
    );

    -- Q2.3 : Table de 5
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_2_id, 7,
        'احسب | Calcule : 5 × 6 = ?',
        'text', '30',
        '5 × 6 = 30',
        'medium', 90, 1.0
    );

    -- Q2.4 : Division simple
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_2_id, 8,
        'احسب | Calcule : 20 ÷ 4 = ?',
        'text', '5',
        '20 ÷ 4 = 5',
        'medium', 120, 1.0
    );

    -- === OBJECTIF 3 : Géométrie ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce2_maths_id, 3, 'Géométrie (الهندسة)',
        'Propriétés des figures, périmètre',
        3, 70.00
    ) RETURNING id INTO obj_3_id;

    -- Q3.1 : Côtés d'un rectangle
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_3_id, 9,
        'كم ضلعا للمستطيل؟ | Combien de côtés a un rectangle ?',
        'multiple_choice',
        '["3", "4", "5", "6"]'::jsonb,
        '4',
        'Un rectangle a 4 côtés',
        'easy', 60, 1.0
    );

    -- Q3.2 : Périmètre simple
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_3_id, 10,
        'أوجد المحيط | Périmètre d''un carré de côté 5 cm = ?',
        'text', '20',
        'Périmètre = 4 × côté = 4 × 5 = 20 cm',
        'medium', 120, 2.0
    );

    -- Q3.3 : Angles droits
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_3_id, 11,
        'كم زاوية قائمة في المربع؟ | Combien d''angles droits dans un carré ?',
        'multiple_choice',
        '["2", "3", "4", "5"]'::jsonb,
        '4',
        'Un carré a 4 angles droits',
        'medium', 90, 1.0
    );

    -- === OBJECTIF 4 : Mesures et unités ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce2_maths_id, 4, 'Mesures (القياسات)',
        'Longueurs, masses, conversions simples',
        3, 70.00
    ) RETURNING id INTO obj_4_id;

    -- Q4.1 : Conversion m → cm
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_4_id, 12,
        'حول | Convertis : 3 m = ? cm',
        'text', '300',
        '3 m = 3 × 100 = 300 cm',
        'medium', 120, 1.0
    );

    -- Q4.2 : Kg → g
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_4_id, 13,
        'حول | Convertis : 2 kg = ? g',
        'text', '2000',
        '2 kg = 2 × 1000 = 2000 g',
        'medium', 120, 1.0
    );

    -- Q4.3 : Lire l'heure
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_4_id, 14,
        'اقرأ الساعة | Il est 3:30. Dans 30 minutes, il sera :',
        'multiple_choice',
        '["3:00", "4:00", "3:30", "5:00"]'::jsonb,
        '4:00',
        '3:30 + 30 minutes = 4:00',
        'medium', 120, 2.0
    );

    -- === OBJECTIF 5 : Problèmes ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce2_maths_id, 5, 'Résolution de problèmes',
        'Problèmes à 1 ou 2 étapes',
        4, 70.00
    ) RETURNING id INTO obj_5_id;

    -- Q5.1 : Problème d'achat
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_5_id, 15,
        'اشترى أحمد 3 أقلام بـ 5 دراهم للواحد. كم دفع؟ | Ahmed achète 3 stylos à 5 DH chacun. Combien paie-t-il ?',
        'text', '15',
        '3 stylos × 5 DH = 15 DH',
        'medium', 150, 2.0
    );

    -- Q5.2 : Problème de partage
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_5_id, 16,
        'قسم 24 تفاحة على 6 أطفال بالتساوي. كم يأخذ كل طفل؟ | Partage 24 pommes entre 6 enfants. Combien chacun ?',
        'text', '4',
        '24 ÷ 6 = 4 pommes par enfant',
        'medium', 150, 2.0
    );

    -- Q5.3 : Problème en 2 étapes
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_5_id, 17,
        'عند فاطمة 50 درهما. اشترت كتابا بـ 15 درهما. كم بقي؟ | Fatima a 50 DH. Elle achète un livre à 15 DH. Combien reste-t-il ?',
        'text', '35',
        '50 DH - 15 DH = 35 DH',
        'medium', 150, 2.0
    );

    -- Q5.4 : Problème logique
    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, options, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES (
        test_ce2_maths_id, obj_5_id, 18,
        'في الصف 12 ولدا و 15 بنتا. كم طفلا في المجموع؟ | Dans la classe : 12 garçons et 15 filles. Combien d''élèves au total ?',
        'multiple_choice',
        '["25", "27", "28", "30"]'::jsonb,
        '27',
        '12 + 15 = 27 élèves',
        'medium', 150, 2.0
    );

    RAISE NOTICE '✅ Test CE2 Mathématiques créé avec 18 questions';
END $$;

COMMIT;

-- =====================================================
-- AFFICHAGE DES RÉSULTATS
-- =====================================================

SELECT 
    'Tests créés' as statut,
    COUNT(*) as nombre_tests,
    SUM(max_questions) as total_questions
FROM placement_tests
WHERE level IN ('CE1', 'CE2');

SELECT 
    level,
    subject,
    max_questions,
    objectives_count
FROM placement_tests
WHERE level IN ('CE1', 'CE2')
ORDER BY level;

\echo ''
\echo '========================================='
\echo 'TESTS TARL CE1-CE2 CRÉÉS AVEC SUCCÈS !'
\echo '========================================='
\echo ''
\echo 'CE1 : 15 questions (5 objectifs)'
\echo 'CE2 : 18 questions (5 objectifs)'
\echo ''
\echo 'Prochaines étapes :'
\echo '1. Créer les tests CE3, CE4, CE5, CE6'
\echo '2. Ajouter les tests en Français et Arabe'
\echo '3. Importer dans la plateforme'
\echo ''

