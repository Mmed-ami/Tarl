-- Ajout des 20 questions pour le test CE6 Maths (ID = 1)

-- PARTIE A : NUMERATION (4 questions)
INSERT INTO h5p_test_questions (test_id, question_number, question_text, h5p_type, question_type, correct_answer, explanation, points, difficulty_level, time_limit_seconds) VALUES
(1, 1, 'Ecris en chiffres : quatre mille vingt-trois', 'FillBlanks', 'text', '4023', 'Le nombre s''ecrit 4023', 1.0, 'easy', 120),
(1, 2, 'Compare : 3,45 ... 3,5', 'MultiChoice', 'multiple_choice', '<', '3,45 < 3,50', 1.0, 'easy', 90),
(1, 3, 'Dans 52849, quelle est la valeur du chiffre 8 ?', 'MultiChoice', 'multiple_choice', '800', 'Position des centaines : 800', 1.0, 'medium', 90),
(1, 4, 'Quelle fraction represente 3 parts sur 8 ?', 'MultiChoice', 'multiple_choice', '3/8', '3 sur 8 = 3/8', 1.0, 'medium', 120);

-- PARTIE B : CALCUL (5 questions)
INSERT INTO h5p_test_questions (test_id, question_number, question_text, h5p_type, question_type, correct_answer, explanation, points, difficulty_level, time_limit_seconds) VALUES
(1, 5, 'Calcule : 456 + 278 = ?', 'FillBlanks', 'text', '734', '456 + 278 = 734', 1.0, 'easy', 120),
(1, 6, 'Calcule : 1000 - 347 = ?', 'FillBlanks', 'text', '653', '1000 - 347 = 653', 1.0, 'easy', 120),
(1, 7, 'Calcule : 67 x 5 = ?', 'FillBlanks', 'text', '335', '67 x 5 = 335', 1.0, 'medium', 150),
(1, 8, 'Calcule : 144 ÷ 12 = ?', 'FillBlanks', 'text', '12', '144 ÷ 12 = 12', 1.0, 'medium', 150),
(1, 9, 'Calcule : 12,5 + 3,75 = ?', 'FillBlanks', 'text', '16.25', '12,5 + 3,75 = 16,25', 2.0, 'medium', 150);

-- PARTIE C : MESURES (3 questions)
INSERT INTO h5p_test_questions (test_id, question_number, question_text, h5p_type, question_type, correct_answer, explanation, points, difficulty_level, time_limit_seconds) VALUES
(1, 10, 'Convertis en cm : 2,5 m = ? cm', 'FillBlanks', 'text', '250', '2,5 m = 250 cm', 1.0, 'easy', 120),
(1, 11, 'Convertis en g : 3 kg 250 g = ? g', 'FillBlanks', 'text', '3250', '3 kg 250 g = 3250 g', 2.0, 'medium', 150),
(1, 12, 'Perimetre rectangle : L=8cm, l=5cm', 'FillBlanks', 'text', '26', 'P = 2(8+5) = 26 cm', 2.0, 'medium', 180);

-- PARTIE D : GEOMETRIE (3 questions)
INSERT INTO h5p_test_questions (test_id, question_number, question_text, h5p_type, question_type, correct_answer, explanation, points, difficulty_level, time_limit_seconds) VALUES
(1, 13, 'Combien de cotes a un hexagone ?', 'MultiChoice', 'multiple_choice', '6', 'Hexagone = 6 cotes', 1.0, 'easy', 90),
(1, 14, 'Un angle droit mesure combien de degres ?', 'MultiChoice', 'multiple_choice', '90', 'Angle droit = 90 degres', 1.0, 'medium', 90),
(1, 15, 'Aire rectangle : L=12m, l=8m', 'FillBlanks', 'text', '96', 'Aire = 12 x 8 = 96 m²', 2.0, 'medium', 180);

-- PARTIE E : PROBLEMES (5 questions)
INSERT INTO h5p_test_questions (test_id, question_number, question_text, h5p_type, question_type, correct_answer, explanation, points, difficulty_level, time_limit_seconds) VALUES
(1, 16, 'Ventes : Pommes=45, Oranges=38, Bananes=52. Quel fruit le plus vendu ?', 'MultiChoice', 'multiple_choice', 'Bananes', 'Bananes (52) est le plus grand', 2.0, 'medium', 120),
(1, 17, 'Moyenne de ces notes : 12, 15, 18', 'FillBlanks', 'text', '15', '(12+15+18)/3 = 15', 2.0, 'hard', 180),
(1, 18, 'Bus : 42 eleves, 6 par rangee. Combien de rangees ?', 'FillBlanks', 'text', '7', '42 ÷ 6 = 7 rangees', 2.0, 'medium', 180),
(1, 19, '3 cahiers = 15 DH. 5 cahiers = ? DH', 'FillBlanks', 'text', '25', '1 cahier = 5 DH, 5 cahiers = 25 DH', 3.0, 'hard', 240),
(1, 20, 'Fatima : 120 DH. Achats : livre 35 DH, stylo 8 DH. Reste ?', 'FillBlanks', 'text', '77', '120 - (35+8) = 77 DH', 3.0, 'hard', 240);

-- Options JSONB pour les questions a choix multiples
UPDATE h5p_test_questions SET options = '["<", ">", "="]'::jsonb WHERE test_id = 1 AND question_number = 2;
UPDATE h5p_test_questions SET options = '["8", "80", "800", "8000"]'::jsonb WHERE test_id = 1 AND question_number = 3;
UPDATE h5p_test_questions SET options = '["3/8", "8/3", "3/5", "5/8"]'::jsonb WHERE test_id = 1 AND question_number = 4;
UPDATE h5p_test_questions SET options = '["4", "5", "6", "8"]'::jsonb WHERE test_id = 1 AND question_number = 13;
UPDATE h5p_test_questions SET options = '["45", "60", "90", "180"]'::jsonb WHERE test_id = 1 AND question_number = 14;
UPDATE h5p_test_questions SET options = '["Pommes", "Oranges", "Bananes"]'::jsonb WHERE test_id = 1 AND question_number = 16;

-- Mise a jour du total de points
UPDATE h5p_tests SET total_points = (SELECT SUM(points) FROM h5p_test_questions WHERE test_id = 1) WHERE id = 1;

-- Verification
SELECT 
    'Questions creees' as info,
    COUNT(*) as total,
    SUM(points) as points_totaux
FROM h5p_test_questions 
WHERE test_id = 1;

