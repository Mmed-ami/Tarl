-- ===============================================
-- Import des Tests de Positionnement CE6 - Mathématiques
-- ===============================================
-- Base de données: tarl_assessments
-- Auteur: TARL Platform
-- Date: 2025-10-11
-- ===============================================

-- Se connecter à la base de données tarl_assessments
\c tarl_assessments;

-- ===============================================
-- 1. Créer le test de positionnement CE6 - Mathématiques
-- ===============================================
INSERT INTO placement_test (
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
    'ce6',
    'CE6 (5ème année)',
    'Test de positionnement en mathématiques pour le niveau CE6. Évaluation complète des compétences en numération, calculs, mesures, géométrie et résolution de problèmes.',
    45,
    20,
    70.0,
    6,
    true,
    NOW(),
    NOW()
) ON CONFLICT DO NOTHING;

-- Récupérer l'ID du test (pour référence)
DO $$
DECLARE
    test_id_var BIGINT;
BEGIN
    SELECT id INTO test_id_var FROM placement_test WHERE subject = 'maths' AND level = 'ce6';
    
    -- ===============================================
    -- 2. Créer les 6 objectifs pédagogiques
    -- ===============================================
    
    -- Objectif 1: Numération et Sens du Nombre
    INSERT INTO placement_test_objective (
        test_id,
        objective_number,
        objective_name,
        description,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        1,
        'Numération et Sens du Nombre',
        'Lire, écrire, comparer les nombres entiers et décimaux. Identifier la valeur de position. Fractions simples.',
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 2: Calculs Opératoires
    INSERT INTO placement_test_objective (
        test_id,
        objective_number,
        objective_name,
        description,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        2,
        'Calculs Opératoires',
        'Les quatre opérations (addition, soustraction, multiplication, division) sur entiers et décimaux.',
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 3: Mesures et Grandeurs
    INSERT INTO placement_test_objective (
        test_id,
        objective_number,
        objective_name,
        description,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        3,
        'Mesures et Grandeurs',
        'Conversions d''unités (longueur, masse). Calcul de périmètres et d''aires.',
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 4: Géométrie
    INSERT INTO placement_test_objective (
        test_id,
        objective_number,
        objective_name,
        description,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        4,
        'Géométrie',
        'Identification de figures planes et solides. Angles. Propriétés géométriques.',
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 5: Organisation et Gestion de Données
    INSERT INTO placement_test_objective (
        test_id,
        objective_number,
        objective_name,
        description,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        5,
        'Organisation et Gestion de Données',
        'Lecture et interprétation de tableaux et graphiques. Calcul de moyennes.',
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- Objectif 6: Résolution de Problèmes
    INSERT INTO placement_test_objective (
        test_id,
        objective_number,
        objective_name,
        description,
        created_at,
        updated_at
    ) VALUES (
        test_id_var,
        6,
        'Résolution de Problèmes',
        'Problèmes contextualisés mobilisant plusieurs compétences. Proportionnalité, multi-étapes.',
        NOW(),
        NOW()
    ) ON CONFLICT DO NOTHING;
    
    -- ===============================================
    -- 3. Créer les questions pour chaque objectif
    -- ===============================================
    
    -- === OBJECTIF 1: Numération (4 questions) ===
    DECLARE obj1_id BIGINT;
    BEGIN
        SELECT id INTO obj1_id FROM placement_test_objective WHERE test_id = test_id_var AND objective_number = 1;
        
        INSERT INTO placement_test_question (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj1_id, 1, 'Écris en chiffres le nombre suivant : quatre mille vingt-trois' || E'\n' || 'اكتب بالأرقام العدد التالي: أربعة آلاف وثلاثة وعشرون', 'text_input', '4023', 'Le nombre quatre mille vingt-trois s''écrit 4023 (4 milliers, 0 centaine, 2 dizaines, 3 unités).', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 2, 'Compare les deux nombres avec <, > ou = : 3,45 ... 3,5' || E'\n' || 'قارن بين العددين باستخدام <، > أو =: 3,45 ... 3,5', 'text_input', '<', '3,5 = 3,50, donc 3,45 < 3,50. La réponse est <.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 3, 'Dans le nombre 52 849, quelle est la valeur du chiffre 8 ?' || E'\n' || 'في العدد 52 849، ما قيمة الرقم 8؟' || E'\n' || 'Options: 8, 80, 800, 8000', 'multiple_choice', '800', 'Le chiffre 8 est à la position des centaines, donc sa valeur est 800.', 1, NOW(), NOW()),
        (test_id_var, obj1_id, 4, 'Quelle fraction représente la partie colorée si 3 parts sur 8 sont coloriées ?' || E'\n' || 'ما هو الكسر الذي يمثل الجزء الملون إذا كانت 3 أجزاء من 8 ملونة؟' || E'\n' || 'Options: 3/8, 8/3, 3/5, 5/8', 'multiple_choice', '3/8', 'Si 3 parts sur 8 sont coloriées, la fraction est 3/8 (numérateur = parties coloriées, dénominateur = parties totales).', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 2: Calculs Opératoires (5 questions) ===
    DECLARE obj2_id BIGINT;
    BEGIN
        SELECT id INTO obj2_id FROM placement_test_objective WHERE test_id = test_id_var AND objective_number = 2;
        
        INSERT INTO placement_test_question (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj2_id, 1, 'Calcule : 456 + 278 = ?' || E'\n' || 'احسب: 456 + 278 = ؟', 'text_input', '734', '456 + 278 = 734. Additionne chaque colonne en commençant par les unités.', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 2, 'Calcule : 1 000 - 347 = ?' || E'\n' || 'احسب: 1 000 - 347 = ؟', 'text_input', '653', '1000 - 347 = 653. Attention aux retenues !', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 3, 'Calcule : 67 × 5 = ?' || E'\n' || 'احسب: 67 × 5 = ؟' || E'\n' || '💡 Aide : Tu peux utiliser la distributivité : (60 × 5) + (7 × 5)', 'text_input', '335', '67 × 5 = (60 × 5) + (7 × 5) = 300 + 35 = 335', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 4, 'Calcule : 144 ÷ 12 = ?' || E'\n' || 'احسب: 144 ÷ 12 = ؟', 'text_input', '12', '144 ÷ 12 = 12, car 12 × 12 = 144', 1, NOW(), NOW()),
        (test_id_var, obj2_id, 5, 'Calcule : 12,5 + 3,75 = ?' || E'\n' || 'احسب: 12,5 + 3,75 = ؟' || E'\n' || '💡 Aide : Aligne les virgules avant d''additionner.', 'text_input', '16.25', '12,5 + 3,75 = 12,50 + 3,75 = 16,25', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 3: Mesures et Grandeurs (3 questions) ===
    DECLARE obj3_id BIGINT;
    BEGIN
        SELECT id INTO obj3_id FROM placement_test_objective WHERE test_id = test_id_var AND objective_number = 3;
        
        INSERT INTO placement_test_question (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj3_id, 1, 'Convertis en centimètres : 2,5 mètres = ? cm' || E'\n' || 'حول إلى سنتمتر: 2,5 متر = ؟ سم' || E'\n' || '💡 Aide : 1 mètre = 100 centimètres.', 'text_input', '250', '2,5 m = 2,5 × 100 = 250 cm', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 2, 'Convertis en grammes : 3 kg 250 g = ? g' || E'\n' || 'حول إلى غرام: 3 كلغ و 250 غ = ؟ غ' || E'\n' || '💡 Aide : 1 kg = 1000 g.', 'text_input', '3250', '3 kg 250 g = (3 × 1000) + 250 = 3000 + 250 = 3250 g', 1, NOW(), NOW()),
        (test_id_var, obj3_id, 3, 'Calcule le périmètre d''un rectangle de longueur 8 cm et de largeur 5 cm.' || E'\n' || 'احسب محيط مستطيل طوله 8 سم وعرضه 5 سم.' || E'\n' || '💡 Aide : Périmètre = 2 × (longueur + largeur)', 'text_input', '26', 'Périmètre = 2 × (8 + 5) = 2 × 13 = 26 cm', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 4: Géométrie (2 questions) ===
    DECLARE obj4_id BIGINT;
    BEGIN
        SELECT id INTO obj4_id FROM placement_test_objective WHERE test_id = test_id_var AND objective_number = 4;
        
        INSERT INTO placement_test_question (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj4_id, 1, 'Combien de côtés a un hexagone ?' || E'\n' || 'كم عدد أضلاع السداسي؟' || E'\n' || '💡 Aide : Hexa = six en grec.' || E'\n' || 'Options: 4, 5, 6, 8', 'multiple_choice', '6', 'Un hexagone a 6 côtés (hexa = six).', 1, NOW(), NOW()),
        (test_id_var, obj4_id, 2, 'Un angle droit mesure combien de degrés ?' || E'\n' || 'الزاوية القائمة تقيس كم درجة؟' || E'\n' || 'Options: 45, 60, 90, 180', 'multiple_choice', '90', 'Un angle droit mesure 90 degrés (un quart de tour).', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 5: Organisation et Gestion de Données (2 questions) ===
    DECLARE obj5_id BIGINT;
    BEGIN
        SELECT id INTO obj5_id FROM placement_test_objective WHERE test_id = test_id_var AND objective_number = 5;
        
        INSERT INTO placement_test_question (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj5_id, 1, 'Le tableau montre les ventes de fruits : Pommes = 45, Oranges = 38, Bananes = 52. Quel fruit a été le plus vendu ?' || E'\n' || 'يوضح الجدول مبيعات الفواكه: التفاح = 45، البرتقال = 38، الموز = 52. ما هي الفاكهة الأكثر مبيعا؟' || E'\n' || 'Options: Pommes, Oranges, Bananes', 'multiple_choice', 'Bananes', 'Les Bananes ont été le plus vendues avec 52 unités (52 > 45 > 38).', 1, NOW(), NOW()),
        (test_id_var, obj5_id, 2, 'Calcule la moyenne de ces trois notes : 12, 15 et 18.' || E'\n' || 'احسب متوسط هذه النقط الثلاث: 12، 15 و 18.' || E'\n' || '💡 Aide : Moyenne = (somme des valeurs) ÷ (nombre de valeurs)', 'text_input', '15', 'Moyenne = (12 + 15 + 18) ÷ 3 = 45 ÷ 3 = 15', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;
    
    -- === OBJECTIF 6: Résolution de Problèmes (4 questions) ===
    DECLARE obj6_id BIGINT;
    BEGIN
        SELECT id INTO obj6_id FROM placement_test_objective WHERE test_id = test_id_var AND objective_number = 6;
        
        INSERT INTO placement_test_question (test_id, objective_id, question_number, question_text, question_type, correct_answer, explanation, points, created_at, updated_at)
        VALUES 
        (test_id_var, obj6_id, 1, 'Un bus transporte 42 élèves. Chaque rangée contient 6 élèves. Combien de rangées y a-t-il ?' || E'\n' || 'تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ. كم عدد الصفوف؟', 'text_input', '7', 'Nombre de rangées = 42 ÷ 6 = 7 rangées', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 2, 'Si 3 cahiers coûtent 15 dirhams, combien coûtent 5 cahiers ?' || E'\n' || 'إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟' || E'\n' || '💡 Aide : Trouve d''abord le prix d''un cahier.', 'text_input', '25', 'Prix d''un cahier = 15 ÷ 3 = 5 DH. Prix de 5 cahiers = 5 × 5 = 25 DH', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 3, 'Fatima a 120 dirhams. Elle achète un livre à 35 dirhams et un stylo à 8 dirhams. Combien lui reste-t-il ?' || E'\n' || 'لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم. كم يتبقى لها؟' || E'\n' || '💡 Aide : Calcule d''abord le total des achats, puis soustrais de 120.', 'text_input', '77', 'Total achats = 35 + 8 = 43 DH. Reste = 120 - 43 = 77 DH', 1, NOW(), NOW()),
        (test_id_var, obj6_id, 4, 'Un jardin rectangulaire mesure 12 mètres de long et 8 mètres de large. On veut l''entourer d''une clôture. Quelle longueur de clôture faut-il acheter ?' || E'\n' || 'حديقة مستطيلة طولها 12 مترا وعرضها 8 أمتار. نريد إحاطتها بسياج. ما طول السياج الذي يجب شراؤه؟' || E'\n' || '💡 Aide : Il faut calculer le périmètre du rectangle.', 'text_input', '40', 'Périmètre = 2 × (12 + 8) = 2 × 20 = 40 mètres', 1, NOW(), NOW())
        ON CONFLICT DO NOTHING;
    END;

END $$;

-- ===============================================
-- 4. Vérification des données importées
-- ===============================================
SELECT 'Test de positionnement créé:' AS message;
SELECT id, subject, level, level_display_name, objectives_count FROM placement_test WHERE subject = 'maths' AND level = 'ce6';

SELECT '' AS separator;
SELECT 'Objectifs créés:' AS message;
SELECT o.id, o.objective_number, o.objective_name 
FROM placement_test_objective o
JOIN placement_test t ON o.test_id = t.id
WHERE t.subject = 'maths' AND t.level = 'ce6'
ORDER BY o.objective_number;

SELECT '' AS separator;
SELECT 'Questions créées par objectif:' AS message;
SELECT o.objective_number, o.objective_name, COUNT(q.id) AS nb_questions
FROM placement_test_objective o
LEFT JOIN placement_test_question q ON q.objective_id = o.id
JOIN placement_test t ON o.test_id = t.id
WHERE t.subject = 'maths' AND t.level = 'ce6'
GROUP BY o.objective_number, o.objective_name
ORDER BY o.objective_number;

SELECT '' AS separator;
SELECT 'Total des questions:' AS message;
SELECT COUNT(*) AS total_questions
FROM placement_test_question q
JOIN placement_test_objective o ON q.objective_id = o.id
JOIN placement_test t ON o.test_id = t.id
WHERE t.subject = 'maths' AND t.level = 'ce6';

RAISE NOTICE '✅ Import terminé avec succès!';
RAISE NOTICE '📊 6 objectifs et 20 questions ont été importés pour CE6 - Mathématiques';

