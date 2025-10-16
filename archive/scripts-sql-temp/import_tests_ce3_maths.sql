-- ===============================================
-- Import des Tests de Positionnement CE3 - Mathématiques
-- ===============================================
-- Base de données: tarl_assessments
-- Niveau: CE3 (8-9 ans)
-- Structure: 6 objectifs pédagogiques uniformes
-- Date: 2025-10-12
-- ===============================================

\c tarl_assessments;

INSERT INTO placement_tests (
    subject, level, level_display_name, description, duration_minutes, max_questions, 
    passing_threshold, objectives_count, is_active, created_at, updated_at
) VALUES (
    'maths', 'ce3', 'CE3 (3ème année)',
    'Test de positionnement en mathématiques pour le niveau CE3. Évaluation adaptée aux enfants de 8-9 ans.',
    40, 20, 70.0, 6, true, NOW(), NOW()
) ON CONFLICT DO NOTHING;

DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_tests WHERE subject = 'maths' AND level = 'ce3';
    
    -- Créer les 6 objectifs
    INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count, created_at, updated_at) VALUES
    (test_id_var, 1, 'Numération et Sens du Nombre', 'Lire, écrire et décomposer les nombres jusqu''à 1000.', 4, NOW(), NOW()),
    (test_id_var, 2, 'Calculs Opératoires', 'Les quatre opérations avec des nombres à trois chiffres.', 4, NOW(), NOW()),
    (test_id_var, 3, 'Mesures et Grandeurs', 'Conversions simples et calcul de périmètres.', 3, NOW(), NOW()),
    (test_id_var, 4, 'Géométrie', 'Angles, parallèles et perpendiculaires.', 2, NOW(), NOW()),
    (test_id_var, 5, 'Organisation et Gestion de Données', 'Lire des graphiques simples et calculer des moyennes.', 3, NOW(), NOW()),
    (test_id_var, 6, 'Résolution de Problèmes', 'Problèmes à deux étapes.', 4, NOW(), NOW())
    ON CONFLICT DO NOTHING;
    
    -- === OBJECTIF 1: Numération (4 questions) ===
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 1;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'Écris en chiffres : deux cent trente-cinq' || E'\n' || 'اكتب بالأرقام: مائتان وخمسة وثلاثون', 'text_input', '235', 'Deux cent trente-cinq s''écrit 235.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'Compare : 456 ... 465' || E'\n' || 'قارن: 456 ... 465', 'text_input', '<', '456 < 465', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'Dans le nombre 782, quelle est la valeur du chiffre 7 ?' || E'\n' || 'في العدد 782، ما قيمة الرقم 7؟' || E'\n' || 'Options: 7, 70, 700, 7000', 'multiple_choice', '700', 'Le 7 est à la position des centaines, donc 700.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 4, 'Décompose le nombre 539 =' || E'\n' || 'حلل العدد 539 =' || E'\n' || 'Options: 500+30+9, 50+30+9, 500+3+9, 5+3+9', 'multiple_choice', '500+30+9', '539 = 500 + 30 + 9', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 2: Calculs Opératoires (4 questions) ===
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 2;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 5, 'Calcule : 234 + 156 = ?' || E'\n' || 'احسب: 234 + 156 = ؟', 'text_input', '390', '234 + 156 = 390', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 6, 'Calcule : 500 - 237 = ?' || E'\n' || 'احسب: 500 - 237 = ؟', 'text_input', '263', '500 - 237 = 263', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 7, 'Calcule : 23 × 3 = ?' || E'\n' || 'احسب: 23 × 3 = ؟', 'text_input', '69', '23 × 3 = 69', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 8, 'Calcule : 48 ÷ 6 = ?' || E'\n' || 'احسب: 48 ÷ 6 = ؟', 'text_input', '8', '48 ÷ 6 = 8', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 3: Mesures et Grandeurs (3 questions) ===
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 3;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 9, 'Convertis : 3 mètres = ? centimètres' || E'\n' || 'حول: 3 أمتار = ؟ سنتمتر' || E'\n' || '💡 Aide : 1 m = 100 cm', 'text_input', '300', '3 m = 3 × 100 = 300 cm', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 10, 'Un carré a un côté de 5 cm. Quel est son périmètre ?' || E'\n' || 'مربع ضلعه 5 سم. ما محيطه؟' || E'\n' || '💡 Aide : Périmètre = 4 × côté', 'text_input', '20', 'Périmètre = 4 × 5 = 20 cm', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 11, '1 kg = combien de grammes ?' || E'\n' || '1 كلغ = كم غراما؟' || E'\n' || 'Options: 10, 100, 1000, 10000', 'multiple_choice', '1000', '1 kg = 1000 g', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 4: Géométrie (2 questions) ===
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 4;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 12, 'Combien de côtés a un triangle ?' || E'\n' || 'كم ضلعا للمثلث؟' || E'\n' || 'Options: 2, 3, 4, 5', 'multiple_choice', '3', 'Un triangle a 3 côtés.', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 13, 'Deux lignes qui ne se croisent jamais sont :' || E'\n' || 'خطان لا يلتقيان أبدا يسميان:' || E'\n' || 'Options: Parallèles, Perpendiculaires, Obliques, Courbes', 'multiple_choice', 'Parallèles', 'Des lignes parallèles ne se croisent jamais.', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 5: Organisation et Gestion de Données (3 questions) ===
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 5;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 14, 'Calcule la moyenne de : 10, 12, 14' || E'\n' || 'احسب المتوسط: 10، 12، 14' || E'\n' || '💡 Aide : Moyenne = somme ÷ nombre de valeurs', 'text_input', '12', '(10+12+14) ÷ 3 = 36 ÷ 3 = 12', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 15, 'Les ventes : Pommes = 15, Bananes = 20, Oranges = 10. Quel fruit est le plus vendu ?' || E'\n' || 'المبيعات: التفاح = 15، الموز = 20، البرتقال = 10. ما الأكثر مبيعا؟' || E'\n' || 'Options: Pommes, Bananes, Oranges', 'multiple_choice', 'Bananes', 'Bananes avec 20 unités est le plus vendu.', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 16, 'Combien de fruits en tout : 15 pommes + 20 bananes + 10 oranges =' || E'\n' || 'كم فاكهة: 15 + 20 + 10 =', 'text_input', '45', 'Total = 15 + 20 + 10 = 45 fruits', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 6: Résolution de Problèmes (4 questions) ===
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objectives WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 17, 'Une classe a 24 élèves. Ils forment 6 groupes égaux. Combien d''élèves par groupe ?' || E'\n' || 'فصل به 24 تلميذا. يشكلون 6 مجموعات متساوية. كم تلميذا لكل مجموعة؟', 'text_input', '4', '24 ÷ 6 = 4 élèves par groupe', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 18, 'Ahmed a 30 dirhams. Il achète 3 stylos à 8 dirhams chacun. Combien lui reste-t-il ?' || E'\n' || 'أحمد لديه 30 درهما. اشترى 3 أقلام بـ 8 دراهم للواحد. كم يبقى؟' || E'\n' || '💡 Aide : Calcule d''abord le prix total des stylos', 'text_input', '6', 'Prix total = 3 × 8 = 24 DH. Reste = 30 - 24 = 6 DH', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 19, 'Si 2 cahiers coûtent 10 dirhams, combien coûtent 5 cahiers ?' || E'\n' || 'إذا كان دفتران بـ 10 دراهم، فكم ثمن 5 دفاتر؟' || E'\n' || '💡 Aide : Trouve le prix d''un cahier', 'text_input', '25', '1 cahier = 10 ÷ 2 = 5 DH. 5 cahiers = 5 × 5 = 25 DH', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 20, 'Un jardin rectangulaire mesure 8 m de long et 5 m de large. Quel est son périmètre ?' || E'\n' || 'حديقة مستطيلة طولها 8 م وعرضها 5 م. ما محيطها؟' || E'\n' || '💡 Aide : Périmètre = 2 × (longueur + largeur)', 'text_input', '26', 'Périmètre = 2 × (8 + 5) = 2 × 13 = 26 m', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

SELECT '✅ Import CE3 terminé - 20 questions créées' AS status;

