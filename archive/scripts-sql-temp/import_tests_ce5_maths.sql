-- ===============================================
-- Import des Tests de Positionnement CE5 - Mathématiques
-- ===============================================
-- Base de données: tarl_assessments
-- Niveau: CE5 (10-11 ans)
-- Structure: 6 objectifs pédagogiques uniformes
-- Date: 2025-10-12
-- ===============================================

\c tarl_assessments;

INSERT INTO placement_tests (
    subject, level, level_display_name, description, duration_minutes, max_questions, 
    passing_threshold, objectives_count, is_active, created_at, updated_at
) VALUES (
    'maths', 'ce5', 'CE5 (5ème année)',
    'Test de positionnement en mathématiques pour le niveau CE5. Évaluation adaptée aux enfants de 10-11 ans.',
    45, 20, 70.0, 6, true, NOW(), NOW()
) ON CONFLICT DO NOTHING;

DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce5';
    
    -- Créer les 6 objectifs
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'Numération et Sens du Nombre', 'Nombres décimaux et fractions équivalentes.', 4, NOW(), NOW()),
    (test_id_var, 2, 'Calculs Opératoires', 'Opérations sur décimaux et introduction à l''algèbre.', 4, NOW(), NOW()),
    (test_id_var, 3, 'Mesures et Grandeurs', 'Conversions complexes et volumes.', 3, NOW(), NOW()),
    (test_id_var, 4, 'Géométrie', 'Calculs d''aires et volumes de solides.', 2, NOW(), NOW()),
    (test_id_var, 5, 'Organisation et Gestion de Données', 'Médiane, étendue et pourcentages.', 3, NOW(), NOW()),
    (test_id_var, 6, 'Résolution de Problèmes', 'Proportionnalité et problèmes complexes.', 4, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    -- === OBJECTIF 1: Numération (4 questions) ===
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'Écris en chiffres : trois mille sept cent cinquante-deux' || E'\n' || 'اكتب بالأرقام: ثلاثة آلاف وسبعمائة واثنان وخمسون', 'text_input', '3752', 'Trois mille sept cent cinquante-deux s''écrit 3752.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'Compare : 4,25 ... 4,3' || E'\n' || 'قارن: 4,25 ... 4,3', 'text_input', '<', '4,25 < 4,30 donc 4,25 < 4,3', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'Quelle fraction est équivalente à 1/2 ?' || E'\n' || 'ما الكسر المكافئ لـ 1/2؟' || E'\n' || 'Options: 2/4, 1/3, 3/5, 2/3', 'multiple_choice', '2/4', '1/2 = 2/4 (on multiplie numérateur et dénominateur par 2)', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 4, 'Dans le nombre 25 847, quelle est la valeur du chiffre 5 ?' || E'\n' || 'في العدد 25 847، ما قيمة الرقم 5؟' || E'\n' || 'Options: 5, 50, 500, 5000', 'multiple_choice', '5000', 'Le 5 est à la position des milliers, donc 5000.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 2: Calculs Opératoires (4 questions) ===
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 5, 'Calcule : 234,5 + 67,8 = ?' || E'\n' || 'احسب: 234,5 + 67,8 = ؟', 'text_input', '302.3', '234,5 + 67,8 = 302,3', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'Calcule : 45 × 12 = ?' || E'\n' || 'احسب: 45 × 12 = ؟', 'text_input', '540', '45 × 12 = 540', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 7, 'Résous l''équation : x + 8 = 20' || E'\n' || 'حل المعادلة: x + 8 = 20', 'text_input', '12', 'x = 20 - 8 = 12', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 8, 'Calcule : 2/5 + 1/5 = ?' || E'\n' || 'احسب: 2/5 + 1/5 = ؟' || E'\n' || 'Options: 3/10, 3/5, 1/5, 2/5', 'multiple_choice', '3/5', '2/5 + 1/5 = 3/5', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 3: Mesures et Grandeurs (3 questions) ===
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 9, 'Convertis : 1,5 mètre = ? centimètres' || E'\n' || 'حول: 1,5 متر = ؟ سنتمتر', 'text_input', '150', '1,5 m = 1,5 × 100 = 150 cm', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 10, 'Un cube a une arête de 3 cm. Quel est son volume ?' || E'\n' || 'مكعب حرفه 3 سم. ما حجمه؟' || E'\n' || '💡 Aide : Volume cube = arête × arête × arête', 'text_input', '27', 'Volume = 3 × 3 × 3 = 27 cm³', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 11, 'Calcule l''aire d''un rectangle de 9 cm × 6 cm' || E'\n' || 'احسب مساحة مستطيل 9 سم × 6 سم', 'text_input', '54', 'Aire = 9 × 6 = 54 cm²', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 4: Géométrie (2 questions) ===
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 12, 'Dans un triangle, deux angles mesurent 50° et 60°. Quel est le troisième angle ?' || E'\n' || 'في مثلث، زاويتان تقيسان 50° و 60°. ما الزاوية الثالثة؟' || E'\n' || '💡 Aide : La somme des angles = 180°', 'text_input', '70', 'Troisième angle = 180 - 50 - 60 = 70°', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 13, 'Combien de faces a un cube ?' || E'\n' || 'كم وجها للمكعب؟' || E'\n' || 'Options: 4, 5, 6, 8', 'multiple_choice', '6', 'Un cube a 6 faces.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 5: Organisation et Gestion de Données (3 questions) ===
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 14, 'Calcule la moyenne de : 10, 14, 16, 20' || E'\n' || 'احسب المتوسط: 10، 14، 16، 20', 'text_input', '15', '(10+14+16+20) ÷ 4 = 60 ÷ 4 = 15', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 15, 'Calcule : 20% de 50 = ?' || E'\n' || 'احسب: 20% من 50 = ؟', 'text_input', '10', '50 × 0,20 = 10', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 16, 'Quelle est la médiane de : 5, 8, 10, 12, 15 ?' || E'\n' || 'ما الوسيط: 5، 8، 10، 12، 15؟' || E'\n' || 'Options: 8, 10, 12, 15', 'multiple_choice', '10', 'La médiane (valeur centrale) est 10.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 6: Résolution de Problèmes (4 questions) ===
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 17, 'Un train roule à 80 km/h pendant 2,5 heures. Quelle distance parcourt-il ?' || E'\n' || 'قطار يسير بسرعة 80 كلم/س لمدة 2,5 ساعة. ما المسافة؟' || E'\n' || '💡 Aide : Distance = vitesse × temps', 'text_input', '200', 'Distance = 80 × 2,5 = 200 km', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 18, 'Ahmed a lu 2/5 d''un livre de 150 pages. Combien de pages a-t-il lues ?' || E'\n' || 'أحمد قرأ 2/5 من كتاب 150 صفحة. كم صفحة قرأ؟', 'text_input', '60', '150 × 2/5 = 150 × 2 ÷ 5 = 60 pages', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 19, 'Si 3 ouvriers construisent un mur en 6 jours, combien de jours pour 6 ouvriers ?' || E'\n' || 'إذا بنى 3 عمال جدارا في 6 أيام، كم يوما لـ 6 عمال؟' || E'\n' || '💡 Aide : Plus d''ouvriers = moins de jours', 'text_input', '3', '6 ouvriers = 2 fois plus. Temps ÷ 2 = 6 ÷ 2 = 3 jours', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 20, 'Une chemise coûte 120 DH. Avec une réduction de 25%, quel est le prix final ?' || E'\n' || 'قميص ثمنه 120 درهما. مع تخفيض 25%، ما الثمن النهائي؟', 'text_input', '90', 'Réduction = 120 × 0,25 = 30. Prix = 120 - 30 = 90 DH', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

SELECT '✅ Import CE5 terminé - 20 questions créées' AS status;

