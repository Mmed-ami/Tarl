-- =====================================================
-- TESTS DE POSITIONNEMENT TARL - NIVEAUX CE5-CE6
-- المستويات 5-6 (النهائية)
-- =====================================================

\c tarl_assessments;

BEGIN;

-- =====================================================
-- NIVEAU 5 : CE5 (المستوى الخامس)
-- =====================================================

DO $$
DECLARE
    test_ce5_maths_id BIGINT;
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
        'maths', 'CE5', 'CE5 - المستوى الخامس',
        'Test de positionnement mathématiques CE5 selon méthodologie TARL',
        50, 22, 70.00, 5, true
    ) RETURNING id INTO test_ce5_maths_id;

    -- === OBJECTIF 1 : Calcul numérique avancé ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce5_maths_id, 1, 'Calcul numérique (الحساب العددي)',
        'Fractions, décimaux, puissances',
        5, 70.00
    ) RETURNING id INTO obj_1_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce5_maths_id, obj_1_id, 1, 'احسب | Calcule : 2/5 + 1/5 = ?', 'multiple_choice', '["3/10", "3/5", "1/5", "2/5"]'::jsonb, '3/5', '2/5 + 1/5 = 3/5', 'medium', 120, 2.0),
    (test_ce5_maths_id, obj_1_id, 2, 'احسب | Calcule : 2/3 × 3/4 = ?', 'multiple_choice', '["1/2", "5/7", "6/12", "5/12"]'::jsonb, '1/2', '(2×3)/(3×4) = 6/12 = 1/2', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_1_id, 3, 'احسب | Calcule : 5,4 × 3,2 = ?', 'text', '17.28', '5,4 × 3,2 = 17,28', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_1_id, 4, 'ما قيمة 2³ ؟ | Valeur de 2³ = ?', 'text', '8', '2³ = 2×2×2 = 8', 'medium', 90, 2.0),
    (test_ce5_maths_id, obj_1_id, 5, 'احسب | Calcule : √64 = ?', 'text', '8', '√64 = 8', 'medium', 120, 2.0);

    -- === OBJECTIF 2 : Algèbre de base ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce5_maths_id, 2, 'Algèbre (الجبر)',
        'Équations simples, expressions',
        4, 70.00
    ) RETURNING id INTO obj_2_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce5_maths_id, obj_2_id, 6, 'حل | Résous : x + 5 = 12', 'text', '7', 'x = 12 - 5 = 7', 'medium', 150, 2.0),
    (test_ce5_maths_id, obj_2_id, 7, 'حل | Résous : 3x = 21', 'text', '7', 'x = 21 ÷ 3 = 7', 'medium', 150, 2.0),
    (test_ce5_maths_id, obj_2_id, 8, 'بسط | Simplifie : 2x + 3x = ?', 'text', '5x', '2x + 3x = 5x', 'medium', 120, 2.0),
    (test_ce5_maths_id, obj_2_id, 9, 'احسب | Si a=3, b=5, calcule : 2a + b', 'text', '11', '2×3 + 5 = 11', 'hard', 150, 3.0);

    -- === OBJECTIF 3 : Géométrie plane et espace ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce5_maths_id, 3, 'Géométrie (الهندسة)',
        'Aires composées, volumes, théorème',
        5, 70.00
    ) RETURNING id INTO obj_3_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce5_maths_id, obj_3_id, 10, 'مساحة مثلث | Aire triangle : base=10cm, hauteur=6cm', 'text', '30', 'A = (10×6)÷2 = 30 cm²', 'medium', 150, 2.0),
    (test_ce5_maths_id, obj_3_id, 11, 'مساحة دائرة | Aire cercle rayon=5cm (π=3,14)', 'text', '78.5', 'A = π×r² = 3,14×25 = 78,5 cm²', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_3_id, 12, 'حجم متوازي مستطيلات | Volume parallélépipède : L=10, l=5, h=4', 'text', '200', 'V = 10×5×4 = 200 cm³', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_3_id, 13, 'في مثلث قائم: الساق=3 والساق=4. ما الوتر؟ | Triangle rectangle : côtés 3 et 4. Hypoténuse ?', 'text', '5', 'Pythagore : 3²+4²=9+16=25, √25=5', 'hard', 240, 4.0),
    (test_ce5_maths_id, obj_3_id, 14, 'زاوية كاملة | Angle complet = ? degrés', 'text', '360', 'Angle complet = 360°', 'easy', 60, 1.0);

    -- === OBJECTIF 4 : Statistiques et probabilités ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce5_maths_id, 4, 'Statistiques (الإحصاء)',
        'Moyenne, médiane, graphiques',
        4, 70.00
    ) RETURNING id INTO obj_4_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce5_maths_id, obj_4_id, 15, 'متوسط | Moyenne de : 12, 15, 18, 20, 25', 'text', '18', '(12+15+18+20+25)÷5 = 18', 'medium', 180, 2.0),
    (test_ce5_maths_id, obj_4_id, 16, 'وسيط | Médiane de : 3, 7, 9, 12, 15', 'text', '9', 'Valeur centrale = 9', 'medium', 180, 2.0),
    (test_ce5_maths_id, obj_4_id, 17, 'مدى | Étendue de : 10, 15, 8, 22, 13', 'text', '14', 'Max-Min = 22-8 = 14', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_4_id, 18, 'احتمال | Probabilité de tirer un as dans un jeu de 52 cartes (4 as)', 'multiple_choice', '["1/13", "1/4", "4/52", "1/52"]'::jsonb, '1/13', '4/52 = 1/13', 'hard', 180, 3.0);

    -- === OBJECTIF 5 : Proportionnalité et pourcentages ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce5_maths_id, 5, 'Proportionnalité (التناسب)',
        'Vitesse, échelle, pourcentages',
        4, 70.00
    ) RETURNING id INTO obj_5_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce5_maths_id, obj_5_id, 19, 'سرعة | Vitesse : 150 km en 2,5 heures = ? km/h', 'text', '60', '150 ÷ 2,5 = 60 km/h', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_5_id, 20, '30% من 250 | 30% de 250 = ?', 'text', '75', '250 × 0,30 = 75', 'medium', 150, 2.0),
    (test_ce5_maths_id, obj_5_id, 21, 'خصم | Réduction de 20% sur 150 DH. Prix final ?', 'text', '120', '150 - (150×0,20) = 120 DH', 'hard', 180, 3.0),
    (test_ce5_maths_id, obj_5_id, 22, 'سلم | Échelle 1:50000. 4cm sur carte = ? km réel', 'text', '2', '4×50000=200000cm=2km', 'hard', 240, 4.0);

    RAISE NOTICE '✅ Test CE5 Mathématiques créé avec 22 questions';
END $$;

-- =====================================================
-- NIVEAU 6 : CE6 (المستوى السادس - الأعلى)
-- =====================================================

DO $$
DECLARE
    test_ce6_maths_id BIGINT;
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
        'maths', 'CE6', 'CE6 - المستوى السادس (الأعلى)',
        'Test de positionnement mathématiques CE6 - Niveau avancé selon méthodologie TARL',
        60, 25, 70.00, 5, true
    ) RETURNING id INTO test_ce6_maths_id;

    -- === OBJECTIF 1 : Calcul numérique expert ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce6_maths_id, 1, 'Calcul avancé (الحساب المتقدم)',
        'Fractions complexes, puissances, racines',
        5, 70.00
    ) RETURNING id INTO obj_1_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce6_maths_id, obj_1_id, 1, 'احسب | Calcule : 3/4 ÷ 2/3 = ?', 'multiple_choice', '["9/8", "6/12", "1/2", "5/7"]'::jsonb, '9/8', '(3/4)×(3/2) = 9/8', 'hard', 180, 3.0),
    (test_ce6_maths_id, obj_1_id, 2, 'احسب | Calcule : 5² + 3² = ?', 'text', '34', '25 + 9 = 34', 'medium', 120, 2.0),
    (test_ce6_maths_id, obj_1_id, 3, 'احسب | Calcule : √144 - √81 = ?', 'text', '3', '12 - 9 = 3', 'medium', 150, 2.0),
    (test_ce6_maths_id, obj_1_id, 4, 'احسب | Calcule : 2³ × 2² = ?', 'text', '32', '8 × 4 = 32 (ou 2⁵)', 'hard', 180, 3.0),
    (test_ce6_maths_id, obj_1_id, 5, 'احسب | Calcule : (3,5 × 4,2) - 5,7 = ?', 'text', '9', '14,7 - 5,7 = 9', 'hard', 180, 3.0);

    -- === OBJECTIF 2 : Algèbre avancée ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce6_maths_id, 2, 'Algèbre (الجبر)',
        'Équations, systèmes, fonctions',
        5, 70.00
    ) RETURNING id INTO obj_2_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce6_maths_id, obj_2_id, 6, 'حل | Résous : 2x - 5 = 13', 'text', '9', '2x = 18, x = 9', 'medium', 150, 2.0),
    (test_ce6_maths_id, obj_2_id, 7, 'حل | Résous : 3(x+2) = 18', 'text', '4', 'x+2=6, x=4', 'hard', 180, 3.0),
    (test_ce6_maths_id, obj_2_id, 8, 'بسط | Simplifie : 4x - 2x + 5x = ?', 'text', '7x', '4x-2x+5x = 7x', 'medium', 120, 2.0),
    (test_ce6_maths_id, obj_2_id, 9, 'دالة | Si f(x) = 2x + 3, calcule f(5)', 'text', '13', 'f(5) = 2×5+3 = 13', 'hard', 180, 3.0),
    (test_ce6_maths_id, obj_2_id, 10, 'نظام | Système : x+y=10 et x-y=2. Trouve x', 'text', '6', 'x=6, y=4', 'hard', 240, 4.0);

    -- === OBJECTIF 3 : Géométrie et trigonométrie ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce6_maths_id, 3, 'Géométrie avancée (الهندسة)',
        'Pythagore, volumes, trigonométrie',
        5, 70.00
    ) RETURNING id INTO obj_3_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce6_maths_id, obj_3_id, 11, 'فيثاغورس | Triangle rectangle : côtés 5 et 12. Hypoténuse ?', 'text', '13', '5²+12²=25+144=169, √169=13', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_3_id, 12, 'حجم أسطوانة | Volume cylindre : r=3cm, h=10cm (π=3,14)', 'text', '282.6', 'V=π×r²×h=3,14×9×10=282,6 cm³', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_3_id, 13, 'حجم هرم | Volume pyramide : base=25 m², hauteur=12m', 'text', '100', 'V=(25×12)÷3=100 m³', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_3_id, 14, 'مساحة شبه منحرف | Aire trapèze : B=12, b=8, h=5', 'text', '50', 'A=((12+8)×5)÷2=50', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_3_id, 15, 'في مثلث متساوي الساقين، الزاويتان القاعديتان متساويتان. إذا كانت إحداهما 65°، فما الزاوية الثالثة؟ | Triangle isocèle : angles base = 65°. Troisième angle ?', 'text', '50', '180-(65+65)=50°', 'hard', 240, 4.0);

    -- === OBJECTIF 4 : Statistiques et probabilités ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce6_maths_id, 4, 'Statistiques (الإحصاء)',
        'Moyenne pondérée, écart-type basique',
        5, 70.00
    ) RETURNING id INTO obj_4_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce6_maths_id, obj_4_id, 16, 'متوسط موزون | Moyenne pondérée : 12(×2), 15(×3), 18(×1)', 'text', '14.5', '(12×2+15×3+18×1)÷6=14,5', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_4_id, 17, 'وسيط | Médiane de : 5, 8, 12, 15, 18, 22', 'text', '13.5', '(12+15)÷2 = 13,5', 'medium', 180, 2.0),
    (test_ce6_maths_id, obj_4_id, 18, 'منوال | Mode de : 3, 5, 7, 5, 9, 5, 11', 'text', '5', 'Valeur la plus fréquente = 5', 'easy', 120, 2.0),
    (test_ce6_maths_id, obj_4_id, 19, 'احتمال | Probabilité de 2 piles consécutifs (pièce équilibrée)', 'multiple_choice', '["1/2", "1/4", "1/8", "2/3"]'::jsonb, '1/4', '(1/2)×(1/2) = 1/4', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_4_id, 20, 'نسبة مئوية | Dans une classe de 30 : 18 filles. Pourcentage de filles ?', 'text', '60', '(18÷30)×100 = 60%', 'medium', 180, 3.0);

    -- === OBJECTIF 5 : Problèmes complexes ===
    INSERT INTO placement_test_objectives (
        test_id, objective_number, title, description, questions_count, passing_threshold
    ) VALUES (
        test_ce6_maths_id, 5, 'Résolution complexe (حل المسائل)',
        'Problèmes multi-étapes, raisonnement',
        5, 70.00
    ) RETURNING id INTO obj_5_id;

    INSERT INTO placement_test_questions (
        test_id, objective_id, question_number, question_text,
        question_type, correct_answer, explanation,
        difficulty_level, time_limit_seconds, points
    ) VALUES
    (test_ce6_maths_id, obj_5_id, 21, 'سيارة تسير بسرعة 90 كلم/س. كم تقطع في 2,5 ساعة؟ | Voiture à 90 km/h pendant 2,5h. Distance ?', 'text', '225', '90 × 2,5 = 225 km', 'medium', 180, 3.0),
    (test_ce6_maths_id, obj_5_id, 22, 'خزان 500 لتر يفرغ بمعدل 25 لتر/دقيقة. كم دقيقة للإفراغ الكامل؟ | Réservoir 500L vidé à 25L/min. Temps total ?', 'text', '20', '500 ÷ 25 = 20 minutes', 'hard', 240, 4.0),
    (test_ce6_maths_id, obj_5_id, 23, 'مستطيل محيطه 48 سم وطوله ضعف عرضه. ما مساحته؟ | Rectangle : périmètre=48cm, L=2l. Aire ?', 'text', '128', 'l=8, L=16, A=128 cm²', 'hard', 300, 5.0),
    (test_ce6_maths_id, obj_5_id, 24, 'استثمار 5000 درهم بفائدة 4% سنويا. كم بعد سنتين؟ | Investissement 5000 DH à 4%/an. Montant après 2 ans ?', 'text', '5400', '5000+(5000×0,04×2)=5400 DH', 'hard', 300, 5.0),
    (test_ce6_maths_id, obj_5_id, 25, 'يعمل 6 عمال مهمة في 8 أيام. كم عاملا لإنجازها في 4 أيام؟ | 6 ouvriers en 8 jours. Combien pour 4 jours ?', 'text', '12', 'Inversement proportionnel : 12 ouvriers', 'hard', 300, 5.0);

    RAISE NOTICE '✅ Test CE6 Mathématiques créé avec 25 questions';
END $$;

COMMIT;

-- =====================================================
-- RAPPORT FINAL
-- =====================================================

\echo ''
\echo '=============================================================='
\echo '   TESTS TARL MATHÉMATIQUES CE1-CE6 CRÉÉS AVEC SUCCÈS !'
\echo '=============================================================='
\echo ''

SELECT 
    level AS "Niveau",
    level_display_name AS "Nom",
    max_questions AS "Questions",
    objectives_count AS "Objectifs",
    duration_minutes AS "Durée (min)"
FROM placement_tests
WHERE subject = 'maths' AND level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;

\echo ''
\echo 'STATISTIQUES GLOBALES :'
\echo '----------------------'

SELECT 
    COUNT(*) AS "Nombre total de tests",
    SUM(max_questions) AS "Total questions",
    SUM(objectives_count) AS "Total objectifs",
    AVG(duration_minutes)::INTEGER AS "Durée moyenne"
FROM placement_tests
WHERE subject = 'maths' AND level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

\echo ''
\echo 'OBJECTIFS PAR NIVEAU :'
\echo '---------------------'

SELECT 
    pt.level AS "Niveau",
    pto.objective_number AS "N°",
    pto.title AS "Objectif",
    pto.questions_count AS "Questions"
FROM placement_test_objectives pto
JOIN placement_tests pt ON pt.id = pto.test_id
WHERE pt.subject = 'maths' AND pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE pt.level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    pto.objective_number;

\echo ''
\echo '=============================================================='
\echo 'TOUS LES TESTS TARL SONT PRÊTS À ÊTRE UTILISÉS ! ✅'
\echo '=============================================================='
\echo ''
\echo 'Prochaines étapes recommandées :'
\echo '1. Créer les tests en Français (lecture, écriture)'
\echo '2. Créer les tests en Arabe (lecture, écriture)'  
\echo '3. Tester l''importation via l''API'
\echo '4. Valider avec les enseignants'
\echo ''

