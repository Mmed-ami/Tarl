-- =====================================================
-- TEST COMPLET CE6 MATHÉMATIQUES
-- =====================================================
-- Description: Structure complète du test de mathématiques CE6
-- Objectifs: 5 objectifs × 3 questions (easy, medium, hard) = 15 questions
-- Durée: 45 minutes
-- Date: 14 Octobre 2025
-- =====================================================

-- Se connecter à la base tarl_assessments
\c tarl_assessments;

-- =====================================================
-- 1. CRÉER LE TEST CE6 MATHÉMATIQUES
-- =====================================================

INSERT INTO placement_tests (
    subject, 
    level, 
    level_display_name, 
    description, 
    duration_minutes, 
    max_questions, 
    objectives_count,
    passing_threshold,
    is_active
) VALUES (
    'maths',
    'CE6',
    '6ème Année Primaire',
    'Test de mathématiques pour les élèves de CE6 - Évalue les compétences en numération, calcul, fractions, géométrie et résolution de problèmes',
    45,
    15,
    5,
    70.00,
    true
) RETURNING id;

-- Stocker l'ID du test (à remplacer par la valeur retournée)
-- Pour l'exemple, supposons test_id = 100

-- =====================================================
-- 2. OBJECTIFS D'APPRENTISSAGE (5 objectifs)
-- =====================================================

-- OBJECTIF 1: Numération et nombres décimaux
INSERT INTO placement_test_objectives (
    test_id, 
    objective_number, 
    title, 
    description, 
    questions_count,
    passing_threshold,
    objective_code
) VALUES (
    100,  -- test_id CE6 Maths
    1,
    'Numération et nombres décimaux',
    'Lire, écrire, comparer et ordonner les nombres décimaux jusqu''aux millièmes',
    3,
    70.00,
    'CE6_MATH_NUM'
) RETURNING id;  -- Supposons obj1_id = 1001

-- OBJECTIF 2: Opérations sur nombres décimaux
INSERT INTO placement_test_objectives (
    test_id, 
    objective_number, 
    title, 
    description, 
    questions_count,
    passing_threshold,
    objective_code
) VALUES (
    100,
    2,
    'Opérations sur nombres décimaux',
    'Effectuer les quatre opérations (addition, soustraction, multiplication, division) sur les nombres décimaux',
    3,
    70.00,
    'CE6_MATH_CALC'
) RETURNING id;  -- obj2_id = 1002

-- OBJECTIF 3: Fractions et proportions
INSERT INTO placement_test_objectives (
    test_id, 
    objective_number, 
    title, 
    description, 
    questions_count,
    passing_threshold,
    objective_code
) VALUES (
    100,
    3,
    'Fractions et proportions',
    'Simplifier des fractions, comparer des fractions, résoudre des problèmes de proportionnalité',
    3,
    70.00,
    'CE6_MATH_FRAC'
) RETURNING id;  -- obj3_id = 1003

-- OBJECTIF 4: Géométrie et mesures
INSERT INTO placement_test_objectives (
    test_id, 
    objective_number, 
    title, 
    description, 
    questions_count,
    passing_threshold,
    objective_code
) VALUES (
    100,
    4,
    'Géométrie et mesures',
    'Calculer périmètres, aires et volumes de figures géométriques simples',
    3,
    70.00,
    'CE6_MATH_GEO'
) RETURNING id;  -- obj4_id = 1004

-- OBJECTIF 5: Résolution de problèmes
INSERT INTO placement_test_objectives (
    test_id, 
    objective_number, 
    title, 
    description, 
    questions_count,
    passing_threshold,
    objective_code
) VALUES (
    100,
    5,
    'Résolution de problèmes complexes',
    'Résoudre des problèmes à plusieurs étapes impliquant différentes opérations',
    3,
    70.00,
    'CE6_MATH_PROB'
) RETURNING id;  -- obj5_id = 1005

-- =====================================================
-- 3. QUESTIONS PAR OBJECTIF (5 objectifs × 3 questions = 15)
-- =====================================================

-- =====================================================
-- OBJECTIF 1: NUMÉRATION (3 questions)
-- =====================================================

-- Question 1.1 (EASY)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1001,
    1,
    'Quel est le nombre décimal qui correspond à : 5 unités, 3 dixièmes et 7 centièmes ?',
    'multiple_choice',
    '["5.37", "5.73", "537", "0.537"]'::jsonb,
    '5.37',
    'On écrit les unités avant la virgule, puis les dixièmes et centièmes après : 5,37',
    'easy',
    60,
    1.00,
    'Erreur de numération',
    'CE6_MATH_NUM'
);

-- Question 1.2 (MEDIUM)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1001,
    2,
    'Range ces nombres dans l''ordre croissant : 4.5 ; 4.05 ; 4.50 ; 4.55',
    'multiple_choice',
    '["4.05 < 4.5 < 4.50 < 4.55", "4.5 < 4.05 < 4.50 < 4.55", "4.05 < 4.50 < 4.5 < 4.55", "4.55 < 4.50 < 4.5 < 4.05"]'::jsonb,
    '4.05 < 4.5 < 4.50 < 4.55',
    '4.5 et 4.50 sont égaux. On compare d''abord les unités, puis les dixièmes, puis les centièmes.',
    'medium',
    90,
    2.00,
    'Erreur de numération',
    'CE6_MATH_NUM'
);

-- Question 1.3 (HARD)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1001,
    3,
    'Quel nombre décimal se trouve exactement entre 3.45 et 3.46 ?',
    'open_ended',
    NULL,
    '3.455',
    'Le milieu entre 3.45 et 3.46 est 3.455 (on ajoute 5 aux millièmes)',
    'hard',
    120,
    3.00,
    'Erreur de numération',
    'CE6_MATH_NUM'
);

-- =====================================================
-- OBJECTIF 2: CALCUL SUR DÉCIMAUX (3 questions)
-- =====================================================

-- Question 2.1 (EASY)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1002,
    1,
    'Calcule : 12.5 + 3.2 = ?',
    'calculation',
    '["15.7", "15.3", "16.7", "12.8"]'::jsonb,
    '15.7',
    'On aligne les virgules et on additionne : 12.5 + 3.2 = 15.7',
    'easy',
    60,
    1.00,
    'Erreur de calcul',
    'CE6_MATH_CALC'
);

-- Question 2.2 (MEDIUM)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1002,
    2,
    'Effectue la multiplication : 4.5 × 6 = ?',
    'calculation',
    '["27", "24.5", "27.0", "26.5"]'::jsonb,
    '27',
    '4.5 × 6 = 27.0 ou 27. On peut multiplier 45 × 6 = 270, puis diviser par 10.',
    'medium',
    90,
    2.00,
    'Erreur de calcul',
    'CE6_MATH_CALC'
);

-- Question 2.3 (HARD)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1002,
    3,
    'Divise : 15.6 ÷ 4 = ?',
    'open_ended',
    NULL,
    '3.9',
    'On effectue la division : 15.6 ÷ 4 = 3.9 (156 ÷ 4 = 39, puis on replace la virgule)',
    'hard',
    120,
    3.00,
    'Erreur de calcul',
    'CE6_MATH_CALC'
);

-- =====================================================
-- OBJECTIF 3: FRACTIONS (3 questions)
-- =====================================================

-- Question 3.1 (EASY)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1003,
    1,
    'Quelle fraction représente la moitié d''un gâteau ?',
    'multiple_choice',
    '["1/2", "1/4", "2/1", "1/3"]'::jsonb,
    '1/2',
    'La moitié = 1 partie sur 2 = 1/2',
    'easy',
    60,
    1.00,
    'Erreur sur fractions',
    'CE6_MATH_FRAC'
);

-- Question 3.2 (MEDIUM)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1003,
    2,
    'Simplifie la fraction : 6/8 = ?',
    'multiple_choice',
    '["3/4", "2/3", "6/8", "1/2"]'::jsonb,
    '3/4',
    'On divise numérateur et dénominateur par leur PGCD (2) : 6÷2 / 8÷2 = 3/4',
    'medium',
    90,
    2.00,
    'Erreur sur fractions',
    'CE6_MATH_FRAC'
);

-- Question 3.3 (HARD)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1003,
    3,
    'Une recette pour 4 personnes nécessite 2/3 de litre de lait. Quelle quantité faut-il pour 6 personnes ?',
    'open_ended',
    NULL,
    '1',
    'Proportion : 4 personnes → 2/3 L, donc 6 personnes → (2/3 × 6) ÷ 4 = 4/3 = 1 litre (ou 1 L et 0 mL)',
    'hard',
    150,
    3.00,
    'Erreur sur fractions',
    'CE6_MATH_FRAC'
);

-- =====================================================
-- OBJECTIF 4: GÉOMÉTRIE ET MESURES (3 questions)
-- =====================================================

-- Question 4.1 (EASY)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1004,
    1,
    'Calcule le périmètre d''un rectangle de longueur 8 cm et largeur 5 cm.',
    'multiple_choice',
    '["26 cm", "40 cm", "13 cm", "16 cm"]'::jsonb,
    '26 cm',
    'Périmètre = 2 × (Longueur + Largeur) = 2 × (8 + 5) = 2 × 13 = 26 cm',
    'easy',
    60,
    1.00,
    'Erreur de géométrie',
    'CE6_MATH_GEO'
);

-- Question 4.2 (MEDIUM)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1004,
    2,
    'Quelle est l''aire d''un carré de côté 6 cm ?',
    'calculation',
    '["36 cm²", "24 cm²", "12 cm²", "6 cm²"]'::jsonb,
    '36 cm²',
    'Aire du carré = Côté × Côté = 6 × 6 = 36 cm²',
    'medium',
    90,
    2.00,
    'Erreur de géométrie',
    'CE6_MATH_GEO'
);

-- Question 4.3 (HARD)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1004,
    3,
    'Un terrain rectangulaire a une aire de 240 m² et une largeur de 12 m. Quelle est sa longueur ?',
    'open_ended',
    NULL,
    '20',
    'Aire = Longueur × Largeur, donc Longueur = Aire ÷ Largeur = 240 ÷ 12 = 20 m',
    'hard',
    120,
    3.00,
    'Erreur de géométrie',
    'CE6_MATH_GEO'
);

-- =====================================================
-- OBJECTIF 5: RÉSOLUTION DE PROBLÈMES (3 questions)
-- =====================================================

-- Question 5.1 (EASY)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1005,
    1,
    'Ahmed a 125 DH. Il achète un livre à 45 DH et un stylo à 15 DH. Combien lui reste-t-il ?',
    'multiple_choice',
    '["65 DH", "85 DH", "60 DH", "70 DH"]'::jsonb,
    '65 DH',
    '125 - 45 - 15 = 125 - 60 = 65 DH',
    'easy',
    90,
    1.00,
    'Erreur de résolution de problèmes',
    'CE6_MATH_PROB'
);

-- Question 5.2 (MEDIUM)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1005,
    2,
    'Une voiture parcourt 180 km en 3 heures à vitesse constante. Quelle distance parcourt-elle en 5 heures ?',
    'calculation',
    '["300 km", "280 km", "320 km", "360 km"]'::jsonb,
    '300 km',
    'Vitesse = 180 ÷ 3 = 60 km/h. Distance en 5h = 60 × 5 = 300 km',
    'medium',
    120,
    2.00,
    'Erreur de résolution de problèmes',
    'CE6_MATH_PROB'
);

-- Question 5.3 (HARD)
INSERT INTO placement_test_questions (
    test_id,
    objective_id,
    question_number,
    question_text,
    question_type,
    options,
    correct_answer,
    explanation,
    difficulty_level,
    time_limit_seconds,
    points,
    error_type,
    objective_code
) VALUES (
    100,
    1005,
    3,
    'Un commerçant achète des pommes à 8 DH le kg. Il les revend avec une marge de 25%. À quel prix vend-il un kg de pommes ?',
    'open_ended',
    NULL,
    '10',
    'Prix d''achat = 8 DH. Marge 25% = 8 × 0.25 = 2 DH. Prix de vente = 8 + 2 = 10 DH',
    'hard',
    150,
    3.00,
    'Erreur de résolution de problèmes',
    'CE6_MATH_PROB'
);

-- =====================================================
-- 4. VÉRIFICATION
-- =====================================================

-- Compter le nombre de questions créées
SELECT 
    'Vérification Test CE6 Maths' as check_type,
    COUNT(*) as total_questions,
    COUNT(*) FILTER (WHERE difficulty_level = 'easy') as easy_count,
    COUNT(*) FILTER (WHERE difficulty_level = 'medium') as medium_count,
    COUNT(*) FILTER (WHERE difficulty_level = 'hard') as hard_count
FROM placement_test_questions
WHERE test_id = 100;

-- Afficher les objectifs créés
SELECT 
    objective_number,
    objective_code,
    title,
    questions_count
FROM placement_test_objectives
WHERE test_id = 100
ORDER BY objective_number;

-- Résumé du test
SELECT 
    pt.id as test_id,
    pt.subject,
    pt.level,
    pt.level_display_name,
    pt.objectives_count,
    pt.max_questions,
    pt.duration_minutes,
    COUNT(ptq.id) as questions_created
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
WHERE pt.id = 100
GROUP BY pt.id;

-- =====================================================
-- 5. TEMPLATE POUR AUTRES NIVEAUX/MATIÈRES
-- =====================================================

/*
-- Pour créer les autres tests, dupliquez cette structure en modifiant :
-- 1. test_id (101 pour CE5 Maths, 102 pour CE4 Maths, etc.)
-- 2. level ('CE5', 'CE4', etc.)
-- 3. level_display_name ('5ème Année', '4ème Année', etc.)
-- 4. objective_code (CE5_MATH_NUM, CE4_MATH_NUM, etc.)
-- 5. Contenu des questions (adapter au niveau)

-- STRUCTURE À RÉPÉTER POUR:
-- - CE5 Maths (test_id = 101)
-- - CE4 Maths (test_id = 102)
-- - CE3 Maths (test_id = 103)
-- - CE2 Maths (test_id = 104)
-- - CE1 Maths (test_id = 105)
-- - CE6 Arabe (test_id = 106)
-- - CE5 Arabe (test_id = 107)
-- - ... etc.
-- - CE6 Français (test_id = 112)
-- - ... etc.

-- Total: 18 tests (6 niveaux × 3 matières)
-- Total questions: 270 (18 tests × 15 questions)
*/

-- =====================================================
-- FIN DU SCRIPT
-- =====================================================

COMMIT;

