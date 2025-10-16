-- ============================================
-- IMPORT COMPLET DU TEST CE6 MATHÉMATIQUES
-- Créé par : Salima Bougar
-- Date : 8 octobre 2025
-- Test de positionnement conforme au programme marocain
-- ============================================

-- Connexion à la base de données
\c tarl_assessments;

-- ============================================
-- 1. CRÉER LE TEST DE POSITIONNEMENT CE6
-- ============================================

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
    'ce6',
    'CE6 - Sixième Année',
    'Test de positionnement en mathématiques pour le niveau CE6 (6ème année primaire). Évalue 6 axes de compétences : Numération, Calculs, Mesures, Géométrie, Données et Problèmes. Conforme au programme marocain.',
    45,
    20,
    60.60,
    6,
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) ON CONFLICT DO NOTHING;

-- Récupérer l'ID du test
DO $$
DECLARE
    test_id_var INTEGER;
    obj_numeration_id INTEGER;
    obj_calculs_id INTEGER;
    obj_mesures_id INTEGER;
    obj_geometrie_id INTEGER;
    obj_donnees_id INTEGER;
    obj_problemes_id INTEGER;
BEGIN
    -- Récupérer l'ID du test CE6
    SELECT id INTO test_id_var FROM placement_tests WHERE level = 'ce6' AND subject = 'maths';
    
    IF test_id_var IS NULL THEN
        RAISE EXCEPTION 'Erreur: Le test CE6 n''a pas été créé correctement';
    END IF;

-- ============================================
-- 2. CRÉER LES 6 OBJECTIFS (AXES DE COMPÉTENCES)
-- ============================================

-- AXE 1 : NUMÉRATION
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    1,
    'Numération et Sens du Nombre',
    'Lire, écrire, comparer les nombres entiers et décimaux. Identifier la valeur de position. Fractions simples.',
    4,
    50.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_numeration_id;

-- AXE 2 : CALCULS OPÉRATOIRES
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    2,
    'Calculs Opératoires',
    'Les quatre opérations (addition, soustraction, multiplication, division) sur entiers et décimaux.',
    5,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_calculs_id;

-- AXE 3 : MESURES ET GRANDEURS
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    3,
    'Mesures et Grandeurs',
    'Conversions d''unités (longueur, masse). Calcul de périmètres et d''aires.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_mesures_id;

-- AXE 4 : GÉOMÉTRIE
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    4,
    'Géométrie',
    'Identification de figures planes et solides. Angles. Propriétés géométriques.',
    2,
    50.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_geometrie_id;

-- AXE 5 : ORGANISATION ET GESTION DE DONNÉES
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    5,
    'Organisation et Gestion de Données',
    'Lecture et interprétation de tableaux et graphiques. Calcul de moyennes.',
    2,
    50.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_donnees_id;

-- AXE 6 : RÉSOLUTION DE PROBLÈMES
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    6,
    'Résolution de Problèmes',
    'Problèmes contextualisés mobilisant plusieurs compétences. Proportionnalité, multi-étapes.',
    4,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_problemes_id;

-- ============================================
-- 3. CRÉER LES 20 QUESTIONS
-- ============================================

-- PARTIE A : CALCULS ET NUMÉRATION (Q1 à Q9)

-- Q1 : Écriture de nombres (Numération)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_numeration_id, 1,
    'Écris en chiffres le nombre suivant : quatre mille vingt-trois
اكتب بالأرقام العدد التالي: أربعة آلاف وثلاثة وعشرون',
    'text',
    NULL,
    '4023',
    'Le nombre quatre mille vingt-trois s''écrit 4023 (4 milliers, 0 centaine, 2 dizaines, 3 unités).',
    'facile',
    120,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q2 : Comparaison de décimaux (Numération)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_numeration_id, 2,
    'Compare les deux nombres avec <, > ou = : 3,45 ... 3,5
قارن بين العددين باستخدام <، > أو =: 3,45 ... 3,5',
    'multiple_choice',
    '["<", ">", "="]',
    '<',
    '3,5 = 3,50, donc 3,45 < 3,50. La réponse est <.',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q3 : Valeur de position (Numération)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_numeration_id, 3,
    'Dans le nombre 52 849, quelle est la valeur du chiffre 8 ?
في العدد 52 849، ما قيمة الرقم 8؟',
    'multiple_choice',
    '["8", "80", "800", "8000"]',
    '800',
    'Le chiffre 8 est à la position des centaines, donc sa valeur est 800.',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q4 : Addition (Calculs)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_calculs_id, 4,
    'Calcule : 456 + 278 = ?
احسب: 456 + 278 = ؟',
    'text',
    NULL,
    '734',
    '456 + 278 = 734. Additionne chaque colonne en commençant par les unités.',
    'facile',
    120,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q5 : Soustraction (Calculs)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_calculs_id, 5,
    'Calcule : 1 000 - 347 = ?
احسب: 1 000 - 347 = ؟',
    'text',
    NULL,
    '653',
    '1000 - 347 = 653. Attention aux retenues !',
    'facile',
    120,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q6 : Multiplication (Calculs)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_calculs_id, 6,
    'Calcule : 67 × 5 = ?
احسب: 67 × 5 = ؟
💡 Aide : Tu peux utiliser la distributivité : (60 × 5) + (7 × 5)',
    'text',
    NULL,
    '335',
    '67 × 5 = (60 × 5) + (7 × 5) = 300 + 35 = 335',
    'moyen',
    150,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q7 : Division (Calculs)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_calculs_id, 7,
    'Calcule : 144 ÷ 12 = ?
احسب: 144 ÷ 12 = ؟',
    'text',
    NULL,
    '12',
    '144 ÷ 12 = 12, car 12 × 12 = 144',
    'moyen',
    150,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q8 : Opérations sur décimaux (Calculs)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_calculs_id, 8,
    'Calcule : 12,5 + 3,75 = ?
احسب: 12,5 + 3,75 = ؟
💡 Aide : Aligne les virgules avant d''additionner.',
    'text',
    NULL,
    '16.25',
    '12,5 + 3,75 = 12,50 + 3,75 = 16,25',
    'moyen',
    150,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q9 : Fractions (Numération)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_numeration_id, 9,
    'Quelle fraction représente la partie colorée si 3 parts sur 8 sont coloriées ?
ما هو الكسر الذي يمثل الجزء الملون إذا كانت 3 أجزاء من 8 ملونة؟',
    'multiple_choice',
    '["3/8", "8/3", "3/5", "5/8"]',
    '3/8',
    'Si 3 parts sur 8 sont coloriées, la fraction est 3/8 (numérateur = parties coloriées, dénominateur = parties totales).',
    'moyen',
    120,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- PARTIE B : MESURES, GÉOMÉTRIE ET DONNÉES (Q10 à Q16)

-- Q10 : Conversion longueur (Mesures)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_mesures_id, 10,
    'Convertis en centimètres : 2,5 mètres = ? cm
حول إلى سنتمتر: 2,5 متر = ؟ سم
💡 Aide : 1 mètre = 100 centimètres.',
    'text',
    NULL,
    '250',
    '2,5 m = 2,5 × 100 = 250 cm',
    'facile',
    120,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q11 : Conversion masse (Mesures)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_mesures_id, 11,
    'Convertis en grammes : 3 kg 250 g = ? g
حول إلى غرام: 3 كلغ و 250 غ = ؟ غ
💡 Aide : 1 kg = 1000 g.',
    'text',
    NULL,
    '3250',
    '3 kg 250 g = (3 × 1000) + 250 = 3000 + 250 = 3250 g',
    'moyen',
    150,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q12 : Périmètre rectangle (Mesures)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_mesures_id, 12,
    'Calcule le périmètre d''un rectangle de longueur 8 cm et de largeur 5 cm.
احسب محيط مستطيل طوله 8 سم وعرضه 5 سم.
💡 Aide : Périmètre = 2 × (longueur + largeur)',
    'text',
    NULL,
    '26',
    'Périmètre = 2 × (8 + 5) = 2 × 13 = 26 cm',
    'moyen',
    180,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q13 : Identification figure (Géométrie)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_geometrie_id, 13,
    'Combien de côtés a un hexagone ?
كم عدد أضلاع السداسي؟
💡 Aide : Hexa = six en grec.',
    'multiple_choice',
    '["4", "5", "6", "8"]',
    '6',
    'Un hexagone a 6 côtés (hexa = six).',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q14 : Angles (Géométrie)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_geometrie_id, 14,
    'Un angle droit mesure combien de degrés ?
الزاوية القائمة تقيس كم درجة؟',
    'multiple_choice',
    '["45", "60", "90", "180"]',
    '90',
    'Un angle droit mesure 90 degrés (un quart de tour).',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q15 : Lecture tableau (Données)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_donnees_id, 15,
    'Le tableau montre les ventes de fruits : Pommes = 45, Oranges = 38, Bananes = 52. Quel fruit a été le plus vendu ?
يوضح الجدول مبيعات الفواكه: التفاح = 45، البرتقال = 38، الموز = 52. ما هي الفاكهة الأكثر مبيعا؟',
    'multiple_choice',
    '["Pommes", "Oranges", "Bananes"]',
    'Bananes',
    'Les Bananes ont été le plus vendues avec 52 unités (52 > 45 > 38).',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q16 : Calcul moyenne (Données)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_donnees_id, 16,
    'Calcule la moyenne de ces trois notes : 12, 15 et 18.
احسب متوسط هذه النقط الثلاث: 12، 15 و 18.
💡 Aide : Moyenne = (somme des valeurs) ÷ (nombre de valeurs)',
    'text',
    NULL,
    '15',
    'Moyenne = (12 + 15 + 18) ÷ 3 = 45 ÷ 3 = 15',
    'difficile',
    180,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- PARTIE C : PROBLÈMES DE RAISONNEMENT (Q17 à Q20)

-- Q17 : Problème division (Problèmes)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_problemes_id, 17,
    'Un bus transporte 42 élèves. Chaque rangée contient 6 élèves. Combien de rangées y a-t-il ?
تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ. كم عدد الصفوف؟',
    'text',
    NULL,
    '7',
    'Nombre de rangées = 42 ÷ 6 = 7 rangées',
    'moyen',
    180,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q18 : Proportionnalité (Problèmes)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_problemes_id, 18,
    'Si 3 cahiers coûtent 15 dirhams, combien coûtent 5 cahiers ?
إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟
💡 Aide : Trouve d''abord le prix d''un cahier.',
    'text',
    NULL,
    '25',
    'Prix d''un cahier = 15 ÷ 3 = 5 DH. Prix de 5 cahiers = 5 × 5 = 25 DH',
    'difficile',
    240,
    3.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q19 : Problème multi-étapes (Problèmes)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_problemes_id, 19,
    'Fatima a 120 dirhams. Elle achète un livre à 35 dirhams et un stylo à 8 dirhams. Combien lui reste-t-il ?
لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم. كم يتبقى لها؟
💡 Aide : Calcule d''abord le total des achats, puis soustrais de 120.',
    'text',
    NULL,
    '77',
    'Total achats = 35 + 8 = 43 DH. Reste = 120 - 43 = 77 DH',
    'difficile',
    240,
    3.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q20 : Problème géométrique (Problèmes)
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_problemes_id, 20,
    'Un jardin rectangulaire mesure 12 mètres de long et 8 mètres de large. On veut l''entourer d''une clôture. Quelle longueur de clôture faut-il acheter ?
حديقة مستطيلة طولها 12 مترا وعرضها 8 أمتار. نريد إحاطتها بسياج. ما طول السياج الذي يجب شراؤه؟
💡 Aide : Il faut calculer le périmètre du rectangle.',
    'text',
    NULL,
    '40',
    'Périmètre = 2 × (12 + 8) = 2 × 20 = 40 mètres',
    'difficile',
    240,
    3.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

END $$;

-- ============================================
-- 4. VÉRIFICATION DE L'IMPORTATION
-- ============================================

-- Afficher le test créé
SELECT 
    id,
    subject,
    level,
    level_display_name,
    description,
    duration_minutes,
    max_questions,
    objectives_count,
    is_active
FROM placement_tests 
WHERE level = 'ce6' AND subject = 'maths';

-- Afficher les objectifs créés
SELECT 
    o.id,
    o.test_id,
    o.objective_number,
    o.title,
    o.questions_count
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
ORDER BY o.objective_number;

-- Afficher les questions créées
SELECT 
    q.question_number,
    o.title as objective,
    q.question_type,
    q.difficulty_level,
    q.points
FROM placement_test_questions q
JOIN placement_test_objectives o ON q.objective_id = o.id
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
ORDER BY q.question_number;

-- Statistiques
SELECT 
    'Total Questions' as type,
    COUNT(*) as count
FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
UNION ALL
SELECT 
    'Total Points' as type,
    SUM(q.points)::integer as count
FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
UNION ALL
SELECT 
    'Objectifs' as type,
    COUNT(DISTINCT o.id)::integer as count
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths';

-- ============================================
-- FIN DU SCRIPT
-- ============================================
\echo '✅ Test CE6 Mathématiques importé avec succès!'
\echo '📊 20 questions réparties en 6 objectifs'
\echo '⏱  Durée: 45 minutes'
\echo '🎯 Créé par: Salima Bougar'

