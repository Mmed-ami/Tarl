-- =====================================================
-- TEST DIAGNOSTIC CE6 - MATHÉMATIQUES
-- 25 questions réparties sur 5 domaines
-- =====================================================

-- =====================================================
-- 1. INSÉRER LES DOMAINES
-- =====================================================

INSERT INTO diagnostic_domains (code, name, name_ar, description, weight_percentage) VALUES
('calcul', 'Calcul et Opérations', 'الحساب والعمليات', 'Addition, soustraction, multiplication, division, calcul mental', 20.00),
('geometrie', 'Géométrie', 'الهندسة', 'Figures géométriques, périmètres, aires, angles', 20.00),
('mesures', 'Grandeurs et Mesures', 'المقادير والقياسات', 'Unités de mesure, conversions, problèmes de mesure', 20.00),
('numeration', 'Numération', 'الأعداد', 'Grands nombres, fractions, décimaux, comparaison', 20.00),
('problemes', 'Résolution de Problèmes', 'حل المسائل', 'Problèmes complexes, raisonnement logique, applications', 20.00)
ON CONFLICT (code) DO NOTHING;

-- =====================================================
-- 2. CRÉER LE TEST CE6
-- =====================================================

INSERT INTO diagnostic_tests (name, description, target_level, total_points, total_questions, duration_minutes)
VALUES (
    'Test Diagnostic Mathématiques CE6',
    'Test de positionnement pour identifier les besoins des élèves de CE6 en mathématiques. Ce test évalue 5 domaines: Calcul, Géométrie, Mesures, Numération et Résolution de Problèmes.',
    'CE6',
    100,
    25,
    45
) RETURNING id;

-- Pour récupérer l'ID du test
DO $$
DECLARE
    v_test_id BIGINT;
    v_domain_id_calcul BIGINT;
    v_domain_id_geo BIGINT;
    v_domain_id_mesures BIGINT;
    v_domain_id_num BIGINT;
    v_domain_id_prob BIGINT;
BEGIN
    -- Récupérer l'ID du test
    SELECT id INTO v_test_id FROM diagnostic_tests WHERE target_level = 'CE6' ORDER BY id DESC LIMIT 1;
    
    -- Récupérer les IDs des domaines
    SELECT id INTO v_domain_id_calcul FROM diagnostic_domains WHERE code = 'calcul';
    SELECT id INTO v_domain_id_geo FROM diagnostic_domains WHERE code = 'geometrie';
    SELECT id INTO v_domain_id_mesures FROM diagnostic_domains WHERE code = 'mesures';
    SELECT id INTO v_domain_id_num FROM diagnostic_domains WHERE code = 'numeration';
    SELECT id INTO v_domain_id_prob FROM diagnostic_domains WHERE code = 'problemes';

-- =====================================================
-- 3. QUESTIONS DOMAINE 1: CALCUL (5 questions × 4 pts)
-- =====================================================

-- Q1: Addition grands nombres
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_calcul, 1,
    'Calcule: 45 678 + 32 945 = ?',
    'multiple_choice',
    '["78 523", "78 623", "77 623", "79 623"]'::jsonb,
    '78 623',
    4.00, 'medium',
    'Addition de grands nombres'
);

-- Q2: Soustraction avec retenue
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_calcul, 2,
    'Calcule: 80 000 - 23 456 = ?',
    'multiple_choice',
    '["56 544", "57 544", "56 644", "57 644"]'::jsonb,
    '56 544',
    4.00, 'medium',
    'Soustraction avec retenue'
);

-- Q3: Multiplication
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_calcul, 3,
    'Calcule: 347 × 25 = ?',
    'multiple_choice',
    '["8 575", "8 675", "8 775", "8 475"]'::jsonb,
    '8 675',
    4.00, 'medium',
    'Multiplication à 2 chiffres'
);

-- Q4: Division
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_calcul, 4,
    'Calcule: 3 456 ÷ 12 = ?',
    'multiple_choice',
    '["288", "278", "298", "268"]'::jsonb,
    '288',
    4.00, 'hard',
    'Division euclidienne'
);

-- Q5: Calcul avec décimaux
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_calcul, 5,
    'Calcule: 15,75 + 8,6 = ?',
    'multiple_choice',
    '["23,35", "24,35", "23,45", "24,45"]'::jsonb,
    '24,35',
    4.00, 'medium',
    'Addition de nombres décimaux'
);

-- =====================================================
-- 4. QUESTIONS DOMAINE 2: GÉOMÉTRIE (5 questions × 4 pts)
-- =====================================================

-- Q6: Périmètre rectangle
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_geo, 6,
    'Un rectangle mesure 12 cm de longueur et 8 cm de largeur. Quel est son périmètre?',
    'multiple_choice',
    '["40 cm", "36 cm", "48 cm", "20 cm"]'::jsonb,
    '40 cm',
    4.00, 'easy',
    'Calcul du périmètre'
);

-- Q7: Aire carré
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_geo, 7,
    'Un carré a un côté de 9 cm. Quelle est son aire?',
    'multiple_choice',
    '["36 cm²", "72 cm²", "81 cm²", "18 cm²"]'::jsonb,
    '81 cm²',
    4.00, 'easy',
    'Calcul de l''aire'
);

-- Q8: Angles
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_geo, 8,
    'Un angle droit mesure:',
    'multiple_choice',
    '["45°", "90°", "180°", "360°"]'::jsonb,
    '90°',
    4.00, 'easy',
    'Connaissance des angles'
);

-- Q9: Triangles
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_geo, 9,
    'Combien de côtés a un triangle?',
    'multiple_choice',
    '["2", "3", "4", "5"]'::jsonb,
    '3',
    4.00, 'easy',
    'Propriétés des figures'
);

-- Q10: Cercle
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_geo, 10,
    'Le rayon d''un cercle est de 5 cm. Quel est son diamètre?',
    'multiple_choice',
    '["5 cm", "10 cm", "15 cm", "20 cm"]'::jsonb,
    '10 cm',
    4.00, 'medium',
    'Relation rayon-diamètre'
);

-- =====================================================
-- 5. QUESTIONS DOMAINE 3: MESURES (5 questions × 4 pts)
-- =====================================================

-- Q11: Conversion longueur
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_mesures, 11,
    'Convertis: 3 km = ? m',
    'multiple_choice',
    '["30 m", "300 m", "3 000 m", "30 000 m"]'::jsonb,
    '3 000 m',
    4.00, 'easy',
    'Conversion km/m'
);

-- Q12: Conversion masse
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_mesures, 12,
    'Convertis: 5 kg = ? g',
    'multiple_choice',
    '["50 g", "500 g", "5 000 g", "50 000 g"]'::jsonb,
    '5 000 g',
    4.00, 'easy',
    'Conversion kg/g'
);

-- Q13: Conversion capacité
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_mesures, 13,
    'Convertis: 2,5 L = ? mL',
    'multiple_choice',
    '["25 mL", "250 mL", "2 500 mL", "25 000 mL"]'::jsonb,
    '2 500 mL',
    4.00, 'medium',
    'Conversion L/mL'
);

-- Q14: Lecture de l'heure
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_mesures, 14,
    'Combien de minutes y a-t-il dans 2 heures et 30 minutes?',
    'multiple_choice',
    '["120 min", "130 min", "140 min", "150 min"]'::jsonb,
    '150 min',
    4.00, 'medium',
    'Conversion temps'
);

-- Q15: Monnaie
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_mesures, 15,
    'Tu achètes un livre à 35,50 DH. Tu paies avec un billet de 50 DH. Combien te rend-on?',
    'multiple_choice',
    '["14,50 DH", "15,50 DH", "14 DH", "15 DH"]'::jsonb,
    '14,50 DH',
    4.00, 'medium',
    'Calcul de monnaie'
);

-- =====================================================
-- 6. QUESTIONS DOMAINE 4: NUMÉRATION (5 questions × 4 pts)
-- =====================================================

-- Q16: Grands nombres
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_num, 16,
    'Quel est le chiffre des dizaines de mille dans 456 789?',
    'multiple_choice',
    '["4", "5", "6", "7"]'::jsonb,
    '5',
    4.00, 'medium',
    'Valeur positionnelle'
);

-- Q17: Fractions
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_num, 17,
    'Quelle fraction représente la moitié?',
    'multiple_choice',
    '["1/3", "1/2", "1/4", "2/3"]'::jsonb,
    '1/2',
    4.00, 'easy',
    'Compréhension des fractions'
);

-- Q18: Nombres décimaux
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_num, 18,
    'Range ces nombres du plus petit au plus grand: 5,8 - 5,08 - 5,80 - 5,88',
    'multiple_choice',
    '["5,08 ; 5,8 ; 5,80 ; 5,88", "5,8 ; 5,08 ; 5,80 ; 5,88", "5,88 ; 5,80 ; 5,8 ; 5,08", "5,08 ; 5,80 ; 5,8 ; 5,88"]'::jsonb,
    '5,08 ; 5,8 ; 5,80 ; 5,88',
    4.00, 'hard',
    'Comparaison de décimaux'
);

-- Q19: Décomposition
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_num, 19,
    'Décompose 73 254: 73 254 = ?',
    'multiple_choice',
    '["70 000 + 3 000 + 200 + 50 + 4", "7 000 + 3 000 + 200 + 50 + 4", "70 000 + 300 + 20 + 5 + 4", "7 000 + 300 + 200 + 50 + 4"]'::jsonb,
    '70 000 + 3 000 + 200 + 50 + 4',
    4.00, 'medium',
    'Décomposition de nombres'
);

-- Q20: Pourcentages
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_num, 20,
    '50% de 80 = ?',
    'multiple_choice',
    '["20", "30", "40", "50"]'::jsonb,
    '40',
    4.00, 'medium',
    'Calcul de pourcentages'
);

-- =====================================================
-- 7. QUESTIONS DOMAINE 5: PROBLÈMES (5 questions × 4 pts)
-- =====================================================

-- Q21: Problème simple
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_prob, 21,
    'Ahmed a 245 billes. Il en donne 87 à son ami. Combien lui en reste-t-il?',
    'multiple_choice',
    '["158", "168", "148", "178"]'::jsonb,
    '158',
    4.00, 'easy',
    'Problème à 1 étape'
);

-- Q22: Problème 2 étapes
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_prob, 22,
    'Une école a 6 classes de 28 élèves chacune. Combien y a-t-il d''élèves en tout?',
    'multiple_choice',
    '["148", "158", "168", "178"]'::jsonb,
    '168',
    4.00, 'medium',
    'Problème multiplicatif'
);

-- Q23: Problème avec fractions
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_prob, 23,
    'Un gâteau est partagé en 8 parts égales. Si on mange 3 parts, quelle fraction du gâteau reste-t-il?',
    'multiple_choice',
    '["3/8", "5/8", "1/2", "2/8"]'::jsonb,
    '5/8',
    4.00, 'medium',
    'Problème avec fractions'
);

-- Q24: Problème logique
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_prob, 24,
    'Un train part à 8h15 et arrive à 11h45. Combien de temps a duré le voyage?',
    'multiple_choice',
    '["3h", "3h15", "3h30", "3h45"]'::jsonb,
    '3h30',
    4.00, 'hard',
    'Problème de durée'
);

-- Q25: Problème complexe
INSERT INTO diagnostic_questions (test_id, domain_id, question_number, question_text, question_type, options, correct_answer, points, difficulty, competency)
VALUES (
    v_test_id, v_domain_id_prob, 25,
    'Un commerçant achète 50 kg de pommes à 12 DH le kg. Il les revend à 15 DH le kg. Combien gagne-t-il?',
    'multiple_choice',
    '["100 DH", "150 DH", "200 DH", "250 DH"]'::jsonb,
    '150 DH',
    4.00, 'hard',
    'Problème multi-étapes'
);

END $$;

-- =====================================================
-- VÉRIFICATIONS
-- =====================================================

-- Afficher le résumé
SELECT 
    '✅ TEST CRÉÉ' as status,
    id,
    name,
    total_questions,
    duration_minutes
FROM diagnostic_tests
WHERE target_level = 'CE6'
ORDER BY id DESC
LIMIT 1;

-- Questions par domaine
SELECT 
    dd.name as domaine,
    COUNT(dq.id) as nb_questions,
    SUM(dq.points) as total_points
FROM diagnostic_domains dd
LEFT JOIN diagnostic_questions dq ON dd.id = dq.domain_id
GROUP BY dd.id, dd.name
ORDER BY dd.id;

-- Total
SELECT 
    '📊 STATISTIQUES' as info,
    COUNT(*) as total_questions,
    SUM(points) as total_points
FROM diagnostic_questions;

