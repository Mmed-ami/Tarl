-- Questions CE6 Maths - Version finale avec IDs objectifs directs
-- Test ID: 21, Objectifs: 41-45

-- Supprimer les anciennes questions
DELETE FROM placement_test_questions WHERE test_id = 21;

-- ===== OBJECTIF 1 (ID=41): CALCUL AVANCÉ =====
INSERT INTO placement_test_questions 
(test_id, objective_id, question_number, question_text, question_type, correct_answer, points, difficulty_level, time_limit_seconds)
VALUES 
(21, 41, 1, 'Calcule: 12,75 + 8,50 = ?', 'text_input', '21,25', 1.0, 'easy', 90),
(21, 41, 2, 'Calcule: 45,80 - 17,35 = ?', 'text_input', '28,45', 2.0, 'medium', 120),
(21, 41, 3, 'Quelle est la valeur de: 5 + 3 × 2 ?', 'multiple_choice', '11', 2.0, 'medium', 90),
(21, 41, 4, 'Ahmed a 150 DH. Il dépense 2/5 de cette somme. Combien lui reste-t-il?', 'text_input', '90', 3.0, 'hard', 180);

-- Options pour Q1.3
UPDATE placement_test_questions SET options = '["8", "11", "16", "13"]'::jsonb WHERE test_id = 21 AND question_number = 3;

-- ===== OBJECTIF 2 (ID=42): ALGÈBRE =====
INSERT INTO placement_test_questions 
(test_id, objective_id, question_number, question_text, question_type, correct_answer, points, difficulty_level, time_limit_seconds)
VALUES 
(21, 42, 5, 'Résous l''équation: x + 7 = 15', 'text_input', '8', 1.0, 'easy', 90),
(21, 42, 6, 'Continue la suite: 2, 4, 8, 16, ... Quel est le nombre suivant?', 'multiple_choice', '32', 2.0, 'medium', 120),
(21, 42, 7, 'Résous l''équation: 3x = 21', 'text_input', '7', 2.0, 'medium', 90),
(21, 42, 8, 'Si a = 5, quelle est la valeur de l''expression: 2a + 3 ?', 'text_input', '13', 3.0, 'hard', 120);

-- Options pour Q2.2
UPDATE placement_test_questions SET options = '["20", "24", "32", "36"]'::jsonb WHERE test_id = 21 AND question_number = 6;

-- ===== OBJECTIF 3 (ID=43): GÉOMÉTRIE =====
INSERT INTO placement_test_questions 
(test_id, objective_id, question_number, question_text, question_type, correct_answer, points, difficulty_level, time_limit_seconds)
VALUES 
(21, 43, 9, 'Un rectangle mesure 12 cm de long et 5 cm de large. Quelle est son aire en cm²?', 'text_input', '60', 1.0, 'easy', 90),
(21, 43, 10, 'Le périmètre d''un carré de côté 8 cm est:', 'multiple_choice', '32 cm', 2.0, 'medium', 90),
(21, 43, 11, 'Quel est le volume en cm³ d''un cube de côté 4 cm?', 'text_input', '64', 2.0, 'medium', 120),
(21, 43, 12, 'Dans un triangle, deux angles mesurent 45° et 60°. Quelle est la mesure du troisième angle?', 'text_input', '75', 3.0, 'hard', 150);

-- Options pour Q3.2
UPDATE placement_test_questions SET options = '["16 cm", "24 cm", "32 cm", "64 cm"]'::jsonb WHERE test_id = 21 AND question_number = 10;

-- ===== OBJECTIF 4 (ID=44): STATISTIQUES =====
INSERT INTO placement_test_questions 
(test_id, objective_id, question_number, question_text, question_type, correct_answer, points, difficulty_level, time_limit_seconds)
VALUES 
(21, 44, 13, 'Quelle est la moyenne des nombres suivants: 10, 12, 14, 16 ?', 'text_input', '13', 1.0, 'easy', 90),
(21, 44, 14, 'Un tableau montre: Lundi=5 élèves, Mardi=8 élèves, Mercredi=6 élèves. Quel jour a le plus d''élèves?', 'multiple_choice', 'Mardi', 1.0, 'easy', 60),
(21, 44, 15, 'Quelle est la médiane de la série: 3, 7, 9, 11, 15 ?', 'text_input', '9', 2.0, 'medium', 120),
(21, 44, 16, 'Calcule: 25% de 80 = ?', 'text_input', '20', 2.0, 'medium', 90);

-- Options pour Q4.2
UPDATE placement_test_questions SET options = '["Lundi", "Mardi", "Mercredi", "Tous égaux"]'::jsonb WHERE test_id = 21 AND question_number = 14;

-- ===== OBJECTIF 5 (ID=45): RÉSOLUTION DE PROBLÈMES =====
INSERT INTO placement_test_questions 
(test_id, objective_id, question_number, question_text, question_type, correct_answer, points, difficulty_level, time_limit_seconds)
VALUES 
(21, 45, 17, 'Un bus part avec 45 passagers. 12 descendent au premier arrêt et 8 montent. Combien y a-t-il de passagers maintenant?', 'text_input', '41', 2.0, 'medium', 150),
(21, 45, 18, 'Si 3 pommes coûtent 6 DH, combien coûtent 5 pommes?', 'multiple_choice', '10 DH', 2.0, 'medium', 120),
(21, 45, 19, 'Fatima a lu 3/5 d''un livre de 200 pages. Combien de pages lui reste-t-il à lire?', 'text_input', '80', 3.0, 'hard', 180),
(21, 45, 20, 'Un rectangle a une longueur de 15 cm et son aire est de 90 cm². Quelle est sa largeur?', 'text_input', '6', 3.0, 'hard', 180);

-- Options pour Q5.2
UPDATE placement_test_questions SET options = '["8 DH", "9 DH", "10 DH", "15 DH"]'::jsonb WHERE test_id = 21 AND question_number = 18;

-- Vérification finale
SELECT 
    'Objectif ' || obj.objective_number || ': ' || obj.title AS objectif,
    COUNT(q.id) AS nb_questions
FROM placement_test_objectives obj
LEFT JOIN placement_test_questions q ON q.objective_id = obj.id
WHERE obj.test_id = 21
GROUP BY obj.id, obj.objective_number, obj.title
ORDER BY obj.objective_number;

SELECT COUNT(*) AS total_questions FROM placement_test_questions WHERE test_id = 21;

