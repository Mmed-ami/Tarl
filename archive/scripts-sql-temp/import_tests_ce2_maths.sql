-- ===============================================
-- Import des Tests de Positionnement CE2 - Mathématiques
-- ===============================================
-- Base de données: tarl_assessments
-- Niveau: CE2 (7-8 ans)
-- Structure: 6 objectifs pédagogiques uniformes
-- Date: 2025-10-12
-- ===============================================

\c tarl_assessments;

INSERT INTO placement_tests (
    subject, level, level_display_name, description, duration_minutes, max_questions, 
    passing_threshold, objectives_count, is_active, created_at, updated_at
) VALUES (
    'maths', 'ce2', 'CE2 (2ème année)',
    'Test de positionnement en mathématiques pour le niveau CE2. Évaluation adaptée aux enfants de 7-8 ans.',
    35, 18, 70.0, 6, true, NOW(), NOW()
) ON CONFLICT DO NOTHING;

DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce2';
    
    -- Créer les 6 objectifs
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'Numération et Sens du Nombre', 'Lire, écrire et comparer les nombres jusqu''à 100.', 3, NOW(), NOW()),
    (test_id_var, 2, 'Calculs Opératoires', 'Addition et soustraction avec des nombres à deux chiffres.', 4, NOW(), NOW()),
    (test_id_var, 3, 'Mesures et Grandeurs', 'Mesurer en centimètres et comparer des longueurs.', 2, NOW(), NOW()),
    (test_id_var, 4, 'Géométrie', 'Identifier les propriétés des formes géométriques.', 2, NOW(), NOW()),
    (test_id_var, 5, 'Organisation et Gestion de Données', 'Lire et interpréter des tableaux simples.', 2, NOW(), NOW()),
    (test_id_var, 6, 'Résolution de Problèmes', 'Résoudre des problèmes avec une opération.', 3, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    -- === OBJECTIF 1: Numération (3 questions) ===
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'Écris en chiffres : quarante-deux' || E'\n' || 'اكتب بالأرقام: اثنان وأربعون', 'text_input', '42', 'Quarante-deux s''écrit 42.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'Compare avec <, > ou = : 35 ... 53' || E'\n' || 'قارن: 35 ... 53', 'text_input', '<', '35 < 53 car 35 est plus petit que 53.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'Quel nombre vient juste avant 50 ?' || E'\n' || 'ما العدد قبل 50؟' || E'\n' || 'Options: 48, 49, 51, 52', 'multiple_choice', '49', 'Juste avant 50 vient 49.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 2: Calculs Opératoires (4 questions) ===
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 4, 'Calcule : 23 + 14 = ?' || E'\n' || 'احسب: 23 + 14 = ؟', 'text_input', '37', '23 + 14 = 37', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 5, 'Calcule : 45 + 32 = ?' || E'\n' || 'احسب: 45 + 32 = ؟', 'text_input', '77', '45 + 32 = 77', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'Calcule : 58 - 23 = ?' || E'\n' || 'احسب: 58 - 23 = ؟', 'text_input', '35', '58 - 23 = 35', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 7, 'Calcule : 3 × 4 = ?' || E'\n' || 'احسب: 3 × 4 = ؟' || E'\n' || 'Options: 7, 10, 12, 15', 'multiple_choice', '12', '3 × 4 = 12', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 3: Mesures et Grandeurs (2 questions) ===
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 8, 'Un crayon mesure 15 cm. Une gomme mesure 5 cm. Quelle est la différence ?' || E'\n' || 'قلم 15 سم. ممحاة 5 سم. ما الفرق؟', 'text_input', '10', '15 - 5 = 10 cm de différence', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 9, '1 mètre = combien de centimètres ?' || E'\n' || '1 متر = كم سنتمتر؟' || E'\n' || 'Options: 10, 50, 100, 1000', 'multiple_choice', '100', '1 mètre = 100 centimètres', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 4: Géométrie (2 questions) ===
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 10, 'Combien de côtés a un rectangle ?' || E'\n' || 'كم ضلعا للمستطيل؟' || E'\n' || 'Options: 3, 4, 5, 6', 'multiple_choice', '4', 'Un rectangle a 4 côtés.', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 11, 'Quelle forme n''a pas de coins ?' || E'\n' || 'ما الشكل بدون زوايا؟' || E'\n' || 'Options: Carré, Triangle, Cercle, Rectangle', 'multiple_choice', 'Cercle', 'Le cercle n''a pas de coins.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 5: Organisation et Gestion de Données (2 questions) ===
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 12, 'Le tableau montre : Lundi = 5 élèves, Mardi = 8 élèves. Quel jour a le plus d''élèves ?' || E'\n' || 'الجدول: الاثنين = 5، الثلاثاء = 8. أي يوم أكثر؟' || E'\n' || 'Options: Lundi, Mardi, Pareil', 'multiple_choice', 'Mardi', 'Mardi a 8 élèves, c''est plus que 5.', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 13, 'Compte les étoiles : ⭐⭐⭐⭐⭐⭐⭐' || E'\n' || 'عد النجوم: ⭐⭐⭐⭐⭐⭐⭐', 'text_input', '7', 'Il y a 7 étoiles.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 6: Résolution de Problèmes (3 questions) ===
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 14, 'Fatima a 20 dirhams. Elle achète un cahier à 12 dirhams. Combien lui reste-t-il ?' || E'\n' || 'فاطمة لديها 20 درهما. اشترت دفترا بـ 12 درهما. كم يبقى؟', 'text_input', '8', 'Reste = 20 - 12 = 8 dirhams', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 15, 'Un bus a 15 places. Il y a déjà 9 personnes. Combien de places libres ?' || E'\n' || 'حافلة بها 15 مقعدا. يوجد 9 أشخاص. كم مقعدا فارغا؟', 'text_input', '6', 'Places libres = 15 - 9 = 6 places', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 16, 'Ali a 4 sacs avec 5 bonbons dans chaque sac. Combien de bonbons en tout ?' || E'\n' || 'علي لديه 4 أكياس، كل كيس به 5 حلوى. كم حلوى؟' || E'\n' || '💡 Aide : Multiplie 4 × 5', 'text_input', '20', '4 sacs × 5 bonbons = 20 bonbons', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

SELECT '✅ Import CE2 terminé - 18 questions créées' AS status;

