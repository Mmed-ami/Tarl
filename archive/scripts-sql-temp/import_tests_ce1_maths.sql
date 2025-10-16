-- ===============================================
-- Import des Tests de Positionnement CE1 - Mathématiques
-- ===============================================
-- Base de données: tarl_assessments
-- Niveau: CE1 (6-7 ans)
-- Structure: 6 objectifs pédagogiques uniformes
-- Date: 2025-10-12
-- ===============================================

-- Se connecter à la base de données tarl_assessments
\c tarl_assessments;

-- ===============================================
-- 1. Créer le test de positionnement CE1 - Mathématiques
-- ===============================================
INSERT INTO placement_tests (
    subject, 
    level, 
    level_display_name, 
    description, 
    duration_minutes, 
    max_questions, 
    passing_threshold, 
    objectives_count, 
    is_active, 
    created_at, 
    updated_at
) VALUES (
    'maths',
    'ce1',
    'CE1 (1ère année)',
    'Test de positionnement en mathématiques pour le niveau CE1. Évaluation des compétences de base adaptées aux enfants de 6-7 ans.',
    30,
    15,
    70.0,
    6,
    true,
    NOW(),
    NOW()
) ON CONFLICT DO NOTHING;

-- Récupérer l'ID du test
DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce1';
    
    -- ===============================================
    -- 2. Créer les 6 objectifs pédagogiques
    -- ===============================================
    
    -- Objectif 1: Numération et Sens du Nombre
    INSERT INTO placement_test_objectives (
        test_id,
        objective_number,
        title,
        description,
        questions_count,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        1,
        'Numération et Sens du Nombre',
        'Compter, reconnaître et écrire les nombres de 1 à 20.',
        3,
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 2: Calculs Opératoires
    INSERT INTO placement_test_objectives (
        test_id,
        objective_number,
        title,
        description,
        questions_count,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        2,
        'Calculs Opératoires',
        'Addition et soustraction simples avec des nombres jusqu''à 10.',
        3,
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 3: Mesures et Grandeurs
    INSERT INTO placement_test_objectives (
        test_id,
        objective_number,
        title,
        description,
        questions_count,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        3,
        'Mesures et Grandeurs',
        'Reconnaître les longueurs simples et comparer des tailles.',
        2,
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 4: Géométrie
    INSERT INTO placement_test_objectives (
        test_id,
        objective_number,
        title,
        description,
        questions_count,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        4,
        'Géométrie',
        'Reconnaître les formes de base (cercle, carré, triangle, rectangle).',
        2,
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 5: Organisation et Gestion de Données
    INSERT INTO placement_test_objectives (
        test_id,
        objective_number,
        title,
        description,
        questions_count,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        5,
        'Organisation et Gestion de Données',
        'Lire des données simples dans un tableau ou une image.',
        2,
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 6: Résolution de Problèmes
    INSERT INTO placement_test_objectives (
        test_id,
        objective_number,
        title,
        description,
        questions_count,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        6,
        'Résolution de Problèmes',
        'Résoudre des problèmes simples de la vie quotidienne.',
        3,
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- ===============================================
    -- 3. Créer les questions pour chaque objectif
    -- ===============================================
    
    -- === OBJECTIF 1: Numération (3 questions) ===
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'Compte de 1 à 10. Quel nombre vient après 7 ?' || E'\n' || 'عد من 1 إلى 10. ما العدد بعد 7؟', 'text_input', '8', 'Après 7 vient 8.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'Écris en chiffres le nombre : cinq' || E'\n' || 'اكتب بالأرقام: خمسة', 'text_input', '5', 'Le nombre cinq s''écrit 5.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'Quel nombre est le plus grand ?' || E'\n' || 'ما العدد الأكبر؟' || E'\n' || 'Options: 3, 7, 5, 2', 'multiple_choice', '7', '7 est le plus grand nombre parmi 3, 7, 5 et 2.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 2: Calculs Opératoires (3 questions) ===
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 4, 'Calcule : 2 + 3 = ?' || E'\n' || 'احسب: 2 + 3 = ؟', 'text_input', '5', '2 + 3 = 5', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 5, 'Calcule : 5 + 4 = ?' || E'\n' || 'احسب: 5 + 4 = ؟', 'text_input', '9', '5 + 4 = 9', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'Calcule : 7 - 2 = ?' || E'\n' || 'احسب: 7 - 2 = ؟', 'text_input', '5', '7 - 2 = 5', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 3: Mesures et Grandeurs (2 questions) ===
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 7, 'Quel objet est le plus long ?' || E'\n' || 'ما الشيء الأطول؟' || E'\n' || 'Options: Crayon (10 cm), Règle (20 cm), Gomme (3 cm)', 'multiple_choice', 'Règle (20 cm)', 'La règle de 20 cm est plus longue que le crayon et la gomme.', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 8, 'Combien y a-t-il de doigts sur une main ?' || E'\n' || 'كم عدد الأصابع في اليد؟' || E'\n' || 'Options: 3, 4, 5, 6', 'multiple_choice', '5', 'Une main a 5 doigts.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 4: Géométrie (2 questions) ===
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 9, 'Quelle forme a 4 côtés égaux ?' || E'\n' || 'ما الشكل ذو الأربعة جوانب متساوية؟' || E'\n' || 'Options: Triangle, Carré, Cercle, Rectangle', 'multiple_choice', 'Carré', 'Le carré a 4 côtés égaux.', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 10, 'Combien de coins a un triangle ?' || E'\n' || 'كم زاوية للمثلث؟' || E'\n' || 'Options: 2, 3, 4, 5', 'multiple_choice', '3', 'Un triangle a 3 coins (sommets).', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 5: Organisation et Gestion de Données (2 questions) ===
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 11, 'Le tableau montre : Pommes = 3, Bananes = 5. Combien y a-t-il de fruits en tout ?' || E'\n' || 'الجدول: التفاح = 3، الموز = 5. كم عدد الفواكه؟' || E'\n' || 'Options: 2, 5, 8, 10', 'multiple_choice', '8', 'Total = 3 + 5 = 8 fruits', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 12, 'Ahmed a 4 billes. Ali a 3 billes. Qui en a le plus ?' || E'\n' || 'أحمد لديه 4 كرات. علي لديه 3. من لديه أكثر؟' || E'\n' || 'Options: Ahmed, Ali, Pareil', 'multiple_choice', 'Ahmed', 'Ahmed a 4 billes, c''est plus que 3.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 6: Résolution de Problèmes (3 questions) ===
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 13, 'Sara a 5 bonbons. Sa maman lui donne 3 bonbons. Combien en a-t-elle maintenant ?' || E'\n' || 'سارة لديها 5 حلوى. أمها أعطتها 3. كم لديها الآن؟', 'text_input', '8', 'Sara avait 5 bonbons, elle en reçoit 3 : 5 + 3 = 8 bonbons', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 14, 'Il y a 6 oiseaux sur un arbre. 2 s''envolent. Combien reste-t-il d''oiseaux ?' || E'\n' || 'هناك 6 طيور على شجرة. طارت 2. كم بقي؟', 'text_input', '4', 'Il y avait 6 oiseaux, 2 partent : 6 - 2 = 4 oiseaux', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 15, 'Ahmed a 3 pommes et 2 oranges. Combien a-t-il de fruits ?' || E'\n' || 'أحمد لديه 3 تفاحات و 2 برتقالة. كم فاكهة لديه؟', 'text_input', '5', 'Total fruits = 3 pommes + 2 oranges = 5 fruits', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

-- ===============================================
-- 4. Vérification des données importées
-- ===============================================
SELECT 'Test de positionnement CE1 créé:' AS message;
SELECT id, subject, level, level_display_name, objectives_count FROM placement_tests WHERE subject = 'maths' AND level = 'ce1';

SELECT '' AS separator;
SELECT 'Objectifs créés:' AS message;
SELECT o.id, o.objective_number, o.title 
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.subject = 'maths' AND t.level = 'ce1'
ORDER BY o.objective_number;

SELECT '' AS separator;
SELECT 'Questions créées par objectif:' AS message;
SELECT o.objective_number, o.title, COUNT(q.id) AS nb_questions
FROM placement_test_objectives o
LEFT JOIN placement_test_questions q ON q.objective_id = o.id
JOIN placement_tests t ON o.test_id = t.id
WHERE t.subject = 'maths' AND t.level = 'ce1'
GROUP BY o.objective_number, o.title
ORDER BY o.objective_number;

SELECT '' AS separator;
SELECT 'Total des questions:' AS message;
SELECT COUNT(*) AS total_questions
FROM placement_test_questions q
JOIN placement_test_objectives o ON q.objective_id = o.id
JOIN placement_tests t ON o.test_id = t.id
WHERE t.subject = 'maths' AND t.level = 'ce1';

RAISE NOTICE '✅ Import CE1 terminé avec succès!';
RAISE NOTICE '📊 6 objectifs et 15 questions ont été importés pour CE1 - Mathématiques';

