-- ===============================================
-- Import des Tests de Positionnement CE4 - Mathématiques
-- ===============================================
-- Base de données: tarl_assessments
-- Niveau: CE4 (9-10 ans)
-- Structure: 6 objectifs pédagogiques uniformes
-- Date: 2025-10-12
-- ===============================================

\c tarl_assessments;

INSERT INTO placement_tests (
    subject, level, level_display_name, description, duration_minutes, max_questions, 
    passing_threshold, objectives_count, is_active, created_at, updated_at
) VALUES (
    'maths', 'ce4', 'CE4 (4ème année)',
    'Test de positionnement en mathématiques pour le niveau CE4. Évaluation adaptée aux enfants de 9-10 ans.',
    40, 20, 70.0, 6, true, NOW(), NOW()
) ON CONFLICT DO NOTHING;

DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce4';
    
    -- Créer les 6 objectifs
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'Numération et Sens du Nombre', 'Lire, écrire les nombres jusqu''à 10 000 et fractions simples.', 4, NOW(), NOW()),
    (test_id_var, 2, 'Calculs Opératoires', 'Multiplication à 2 chiffres et division avec reste.', 4, NOW(), NOW()),
    (test_id_var, 3, 'Mesures et Grandeurs', 'Conversions d''unités et calcul d''aires.', 3, NOW(), NOW()),
    (test_id_var, 4, 'Géométrie', 'Propriétés des figures et symétrie.', 2, NOW(), NOW()),
    (test_id_var, 5, 'Organisation et Gestion de Données', 'Tableaux complexes et diagrammes.', 2, NOW(), NOW()),
    (test_id_var, 6, 'Résolution de Problèmes', 'Problèmes avec plusieurs opérations.', 3, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    -- === OBJECTIF 1: Numération (4 questions) ===
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'Écris en chiffres : trois mille deux cent quarante' || E'\n' || 'اكتب بالأرقام: ثلاثة آلاف ومائتان وأربعون', 'text_input', '3240', 'Trois mille deux cent quarante s''écrit 3240.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'Compare : 5 678 ... 5 768' || E'\n' || 'قارن: 5 678 ... 5 768', 'text_input', '<', '5678 < 5768', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'Dans le nombre 8 452, quelle est la valeur du chiffre 4 ?' || E'\n' || 'في العدد 8 452، ما قيمة الرقم 4؟' || E'\n' || 'Options: 4, 40, 400, 4000', 'multiple_choice', '400', 'Le 4 est à la position des centaines, donc 400.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 4, 'Quelle fraction représente "la moitié" ?' || E'\n' || 'ما الكسر الذي يمثل "النصف"؟' || E'\n' || 'Options: 1/2, 1/3, 1/4, 2/3', 'multiple_choice', '1/2', 'La moitié se représente par 1/2.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 2: Calculs Opératoires (4 questions) ===
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 5, 'Calcule : 345 + 278 = ?' || E'\n' || 'احسب: 345 + 278 = ؟', 'text_input', '623', '345 + 278 = 623', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'Calcule : 800 - 456 = ?' || E'\n' || 'احسب: 800 - 456 = ؟', 'text_input', '344', '800 - 456 = 344', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 7, 'Calcule : 34 × 5 = ?' || E'\n' || 'احسب: 34 × 5 = ؟' || E'\n' || '💡 Aide : (30 × 5) + (4 × 5)', 'text_input', '170', '34 × 5 = (30×5) + (4×5) = 150 + 20 = 170', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 8, 'Calcule : 56 ÷ 7 = ?' || E'\n' || 'احسب: 56 ÷ 7 = ؟', 'text_input', '8', '56 ÷ 7 = 8', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 3: Mesures et Grandeurs (3 questions) ===
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 9, 'Convertis : 2 km = ? mètres' || E'\n' || 'حول: 2 كلم = ؟ متر' || E'\n' || '💡 Aide : 1 km = 1000 m', 'text_input', '2000', '2 km = 2 × 1000 = 2000 m', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 10, 'Un rectangle mesure 6 cm de long et 4 cm de large. Quelle est son aire ?' || E'\n' || 'مستطيل طوله 6 سم وعرضه 4 سم. ما مساحته؟' || E'\n' || '💡 Aide : Aire = longueur × largeur', 'text_input', '24', 'Aire = 6 × 4 = 24 cm²', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 11, 'Convertis : 2 kg 500 g = ? grammes' || E'\n' || 'حول: 2 كلغ و 500 غ = ؟ غرام', 'text_input', '2500', '2 kg 500 g = (2×1000) + 500 = 2500 g', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 4: Géométrie (2 questions) ===
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 12, 'Combien de côtés a un pentagone ?' || E'\n' || 'كم ضلعا للخماسي؟' || E'\n' || 'Options: 4, 5, 6, 7', 'multiple_choice', '5', 'Un pentagone a 5 côtés (penta = cinq).', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 13, 'Un carré est aussi un rectangle ?' || E'\n' || 'هل المربع مستطيل أيضا؟' || E'\n' || 'Options: Oui, Non', 'multiple_choice', 'Oui', 'Un carré est un rectangle spécial avec tous les côtés égaux.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 5: Organisation et Gestion de Données (2 questions) ===
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 14, 'Calcule la moyenne de : 8, 10, 12' || E'\n' || 'احسب المتوسط: 8، 10، 12', 'text_input', '10', '(8+10+12) ÷ 3 = 30 ÷ 3 = 10', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 15, 'Les notes : 15, 18, 12. Quelle est la note la plus élevée ?' || E'\n' || 'النقط: 15، 18، 12. ما أعلى نقطة؟' || E'\n' || 'Options: 12, 15, 18', 'multiple_choice', '18', '18 est la note la plus élevée.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 6: Résolution de Problèmes (3 questions) ===
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 16, 'Un bus a 45 places. 18 personnes montent au premier arrêt, puis 12 au deuxième. Combien de places libres ?' || E'\n' || 'حافلة بها 45 مقعدا. صعد 18 شخصا ثم 12. كم مقعدا فارغا؟', 'text_input', '15', 'Occupées = 18 + 12 = 30. Libres = 45 - 30 = 15', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 17, 'Fatima a 80 dirhams. Elle achète un livre à 35 dirhams et un stylo à 12 dirhams. Combien lui reste-t-il ?' || E'\n' || 'فاطمة لديها 80 درهما. اشترت كتابا بـ 35 وقلما بـ 12. كم يبقى؟', 'text_input', '33', 'Dépenses = 35 + 12 = 47. Reste = 80 - 47 = 33 DH', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 18, 'Si 4 pommes coûtent 12 dirhams, combien coûtent 6 pommes ?' || E'\n' || 'إذا كانت 4 تفاحات بـ 12 درهما، فكم ثمن 6 تفاحات؟', 'text_input', '18', '1 pomme = 12 ÷ 4 = 3 DH. 6 pommes = 6 × 3 = 18 DH', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

SELECT '✅ Import CE4 terminé - 20 questions créées' AS status;

