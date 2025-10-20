-- Questions complètes pour CE2 Mathématiques (10 objectifs × 3 questions)
\c tarl_assessments;

-- Supprimer les questions existantes pour éviter les doublons
DELETE FROM questions WHERE objective_id BETWEEN 11 AND 20;

-- ============================================================================
-- Objectif 11: Compter jusqu'à 1000 (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(11, 'Combien y a-t-il de centaines dans 700 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '5', '6', '7', '8', 'Dans 700, il y a 7 centaines', 1.0),
(11, 'Quel nombre vient après 459 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '458', '460', '469', '560', 'Après 459 vient 460', 1.0),
(11, 'Range ces nombres du plus petit au plus grand : 523, 235, 532', 'SHORT_ANSWER', 'DIFFICILE', 3, '235, 523, 532', NULL, NULL, NULL, NULL, 'On compare d''abord les centaines, puis les dizaines, puis les unités', 1.0);

-- ============================================================================
-- Objectif 12: Addition avec retenue (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(12, 'Calcule : 45 + 27 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '62', '71', '72', '73', '45 + 27 = 72 (5+7=12, on pose 2 et on retient 1, puis 4+2+1=7)', 1.0),
(12, 'Calcule : 156 + 78 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '224', '234', '244', '254', '156 + 78 = 234', 1.0),
(12, 'Ali a 185 billes et son ami lui donne 237 billes. Combien en a-t-il maintenant ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '422', NULL, NULL, NULL, NULL, '185 + 237 = 422 billes', 1.0);

-- ============================================================================
-- Objectif 13: Soustraction avec retenue (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(13, 'Calcule : 52 - 28 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '14', '24', '34', '44', '52 - 28 = 24', 1.0),
(13, 'Calcule : 400 - 156 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '234', '240', '244', '254', '400 - 156 = 244', 1.0),
(13, 'Sara avait 500 dirhams et a dépensé 278 dirhams. Combien lui reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '222', NULL, NULL, NULL, NULL, '500 - 278 = 222 dirhams', 1.0);

-- ============================================================================
-- Objectif 14: Tables de multiplication (2, 3, 4, 5) (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(14, 'Combien font 3 × 4 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '7', '12', '15', '16', '3 × 4 = 12', 1.0),
(14, 'Combien font 5 × 7 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '30', '32', '35', '40', '5 × 7 = 35', 1.0),
(14, 'Un paquet contient 4 bonbons. Combien de bonbons y a-t-il dans 8 paquets ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '32', NULL, NULL, NULL, NULL, '4 × 8 = 32 bonbons', 1.0);

-- ============================================================================
-- Objectif 15: Mesurer des longueurs en cm et m (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(15, 'Combien de centimètres font 1 mètre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10', '50', '100', '1000', '1 mètre = 100 centimètres', 1.0),
(15, 'Convertis 2 mètres et 35 cm en centimètres', 'SHORT_ANSWER', 'MOYENNE', 2, '235', NULL, NULL, NULL, NULL, '2 m = 200 cm, donc 200 + 35 = 235 cm', 1.0),
(15, 'Une corde mesure 3 m 50 cm et une autre 2 m 80 cm. Quelle est la différence en cm ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '70', NULL, NULL, NULL, NULL, '350 cm - 280 cm = 70 cm', 1.0);

-- ============================================================================
-- Objectif 16: Reconnaître et tracer des polygones (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(16, 'Combien de côtés a un triangle ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '3', '4', '5', '6', 'Un triangle a 3 côtés', 1.0),
(16, 'Quelle figure a 4 côtés égaux et 4 angles droits ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Rectangle', 'Carré', 'Triangle', 'Pentagone', 'Un carré a 4 côtés égaux et 4 angles droits', 1.0),
(16, 'Combien de côtés a un pentagone ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '5', NULL, NULL, NULL, NULL, 'Un pentagone a 5 côtés', 1.0);

-- ============================================================================
-- Objectif 17: Lire l'heure (demi-heure) (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(17, 'Quand la grande aiguille est sur le 12 et la petite sur le 3, il est quelle heure ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '12h00', '12h30', '3h00', '3h30', 'Petite aiguille = heures, grande aiguille = minutes. 3h00', 1.0),
(17, 'Il est 4 heures et demie. Où se trouve la grande aiguille ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Sur le 3', 'Sur le 6', 'Sur le 9', 'Sur le 12', 'Et demie = 30 minutes, la grande aiguille est sur le 6', 1.0),
(17, 'Combien de minutes y a-t-il entre 2h30 et 3h15 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '45', NULL, NULL, NULL, NULL, 'De 2h30 à 3h00 = 30 min, de 3h00 à 3h15 = 15 min, total = 45 min', 1.0);

-- ============================================================================
-- Objectif 18: Division simple (partage) (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(18, 'Partage 12 pommes entre 3 enfants. Combien chacun reçoit-il ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '3', '4', '5', '6', '12 ÷ 3 = 4 pommes par enfant', 1.0),
(18, 'Calcule : 20 ÷ 4 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5', '6', '7', '8', '20 ÷ 4 = 5', 1.0),
(18, 'On veut mettre 36 livres en paquets de 6. Combien de paquets peut-on faire ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6', NULL, NULL, NULL, NULL, '36 ÷ 6 = 6 paquets', 1.0);

-- ============================================================================
-- Objectif 19: Calculer des périmètres simples (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(19, 'Un carré a des côtés de 5 cm. Quel est son périmètre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10 cm', '15 cm', '20 cm', '25 cm', 'Périmètre = 4 × côté = 4 × 5 = 20 cm', 1.0),
(19, 'Un rectangle mesure 8 cm de long et 3 cm de large. Quel est son périmètre ?', 'SHORT_ANSWER', 'MOYENNE', 2, '22', NULL, NULL, NULL, NULL, 'Périmètre = 2 × (8 + 3) = 2 × 11 = 22 cm', 1.0),
(19, 'Le périmètre d''un triangle équilatéral est 27 cm. Quelle est la longueur d''un côté ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '9', NULL, NULL, NULL, NULL, 'Dans un triangle équilatéral, les 3 côtés sont égaux. 27 ÷ 3 = 9 cm', 1.0);

-- ============================================================================
-- Objectif 20: Résoudre des problèmes à une étape (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(20, 'Karim a 15 billes. Il en perd 7. Combien lui en reste-t-il ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '7', '8', '9', '10', '15 - 7 = 8 billes', 1.0),
(20, 'Une boîte contient 24 chocolats. Si on en mange le quart, combien en reste-t-il ?', 'SHORT_ANSWER', 'MOYENNE', 2, '18', NULL, NULL, NULL, NULL, 'Le quart de 24 = 6. Il reste 24 - 6 = 18 chocolats', 1.0),
(20, 'Maman achète 3 kg de pommes à 12 dirhams le kg. Combien paie-t-elle en tout ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '36', NULL, NULL, NULL, NULL, '3 × 12 = 36 dirhams', 1.0);

-- Vérification
SELECT 
    o.id,
    o.title,
    COUNT(q.id) as nb_questions
FROM objectives o
LEFT JOIN questions q ON o.id = q.objective_id
WHERE o.id BETWEEN 11 AND 20
GROUP BY o.id, o.title
ORDER BY o.id;

-- Message de confirmation
SELECT '✅ 30 questions complètes importées pour CE2 Mathématiques !' as status;
SELECT '   - 10 objectifs × 3 questions (Facile, Moyenne, Difficile)' as details;

