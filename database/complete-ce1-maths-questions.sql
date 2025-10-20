-- Questions complètes pour CE1 Mathématiques (10 objectifs × 3 questions)
\c tarl_assessments;

-- ============================================================================
-- Objectif 1: Compter et dénombrer jusqu'à 100 (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(1, 'Combien y a-t-il de pommes sur l''image ? (Il y a 15 pommes)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10', '12', '15', '20', 'On compte une par une : 1, 2, 3... jusqu''à 15', 1.0),
(1, 'Continue la suite : 10, 20, 30, 40, ... Quel est le nombre suivant ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '50', '45', '60', '55', 'On compte de 10 en 10 : 10, 20, 30, 40, 50', 1.0),
(1, 'Quel nombre vient juste après 99 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '100', NULL, NULL, NULL, NULL, 'Après 99 vient 100, c''est le premier nombre à trois chiffres', 1.0);

-- ============================================================================
-- Objectif 2: Addition de nombres jusqu'à 20 (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(2, 'Combien font 5 + 3 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '7', '8', '9', '10', '5 + 3 = 8', 1.0),
(2, 'Combien font 12 + 6 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '16', '17', '18', '19', '12 + 6 = 18', 1.0),
(2, 'Ahmed a 9 billes et trouve 8 autres billes. Combien en a-t-il maintenant ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '17', NULL, NULL, NULL, NULL, '9 + 8 = 17 billes au total', 1.0);

-- ============================================================================
-- Objectif 3: Soustraction de nombres jusqu'à 20 (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(3, 'Combien font 8 - 3 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '4', '5', '6', '7', '8 - 3 = 5', 1.0),
(3, 'Combien font 15 - 7 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '6', '7', '8', '9', '15 - 7 = 8', 1.0),
(3, 'Fatima avait 20 bonbons et en donne 13 à ses amis. Combien lui en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7', NULL, NULL, NULL, NULL, '20 - 13 = 7 bonbons restants', 1.0);

-- ============================================================================
-- Objectif 4: Reconnaître les formes géométriques simples (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(4, 'Quelle forme a 3 côtés ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Triangle', 'Carré', 'Cercle', 'Rectangle', 'Un triangle a toujours 3 côtés', 1.0),
(4, 'Quelle forme a 4 côtés égaux ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Triangle', 'Carré', 'Cercle', 'Hexagone', 'Un carré a 4 côtés égaux et 4 angles droits', 1.0),
(4, 'Combien de côtés a un rectangle ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', NULL, NULL, NULL, NULL, 'Un rectangle a 4 côtés : 2 longs et 2 courts', 1.0);

-- ============================================================================
-- Objectif 5: Comparer des longueurs (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(5, 'Entre un crayon et une règle, lequel est généralement plus long ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Le crayon', 'La règle', 'Pareil', 'On ne sait pas', 'Une règle mesure environ 30 cm, un crayon environ 17 cm', 1.0),
(5, 'Combien de centimètres font 10 cm ?', 'SHORT_ANSWER', 'MOYENNE', 2, '10', NULL, NULL, NULL, NULL, 'C''est la même chose : 10 cm = 10 centimètres', 1.0),
(5, 'Si un stylo mesure 15 cm et un autre 12 cm, quelle est la différence ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '3', NULL, NULL, NULL, NULL, '15 - 12 = 3 cm de différence', 1.0);

-- ============================================================================
-- Objectif 6: Identifier les nombres pairs et impairs (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(6, 'Le nombre 4 est-il pair ou impair ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Pair', 'Impair', 'Les deux', 'Aucun', '4 est pair car 2+2=4, on peut faire deux groupes égaux', 1.0),
(6, 'Lequel de ces nombres est impair ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '8', '7', '10', '12', '7 est impair, on ne peut pas le diviser en 2 parties égales', 1.0),
(6, 'Quel est le plus grand nombre pair avant 20 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '18', NULL, NULL, NULL, NULL, '18 est le dernier nombre pair avant 20', 1.0);

-- ============================================================================
-- Objectif 7: Calculer le double et la moitié (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(7, 'Quel est le double de 5 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '8', '9', '10', '11', 'Le double de 5 est 5 × 2 = 10', 1.0),
(7, 'Quelle est la moitié de 10 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5', '6', '7', '8', 'La moitié de 10 est 10 ÷ 2 = 5', 1.0),
(7, 'Si tu as 16 bonbons et tu les partages en 2 parts égales, combien par part ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '8', NULL, NULL, NULL, NULL, 'La moitié de 16 est 16 ÷ 2 = 8 bonbons par part', 1.0);

-- ============================================================================
-- Objectif 8: Décomposer en dizaines et unités (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(8, 'Dans le nombre 23, combien y a-t-il de dizaines ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1', '2', '3', '4', '23 = 2 dizaines + 3 unités', 1.0),
(8, 'Dans le nombre 47, combien y a-t-il d''unités ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '4', '5', '6', '7', '47 = 4 dizaines + 7 unités', 1.0),
(8, 'Combien font 5 dizaines et 6 unités ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '56', NULL, NULL, NULL, NULL, '5 dizaines = 50, + 6 unités = 56', 1.0);

-- ============================================================================
-- Objectif 9: Lire l'heure (heure pleine) (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(9, 'Quand la petite aiguille est sur le 2 et la grande sur le 12, il est quelle heure ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '12h00', '2h00', '3h00', '6h00', 'La petite aiguille indique les heures : 2h00', 1.0),
(9, 'Combien de minutes font 1 heure ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '30', '45', '50', '60', '1 heure = 60 minutes', 1.0),
(9, 'Il est 5 heures. Où se trouve la petite aiguille ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '5', NULL, NULL, NULL, NULL, 'La petite aiguille est sur le chiffre 5 pour indiquer 5 heures', 1.0);

-- ============================================================================
-- Objectif 10: Résoudre des problèmes simples (3 questions)
-- ============================================================================
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(10, 'Marie a 3 pommes. Son frère lui donne 2 pommes. Combien en a-t-elle ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '5', '4', '6', '7', '3 + 2 = 5 pommes', 1.0),
(10, 'Dans une classe, il y a 12 garçons et 10 filles. Combien d''élèves en tout ?', 'SHORT_ANSWER', 'MOYENNE', 2, '22', NULL, NULL, NULL, NULL, '12 + 10 = 22 élèves', 1.0),
(10, 'Omar a 18 dirhams. Il achète un jouet à 12 dirhams. Combien lui reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6', NULL, NULL, NULL, NULL, '18 - 12 = 6 dirhams', 1.0);

-- Vérification
SELECT 
    o.id,
    o.title,
    COUNT(q.id) as nb_questions
FROM objectives o
LEFT JOIN questions q ON o.id = q.objective_id
WHERE o.id BETWEEN 1 AND 10
GROUP BY o.id, o.title
ORDER BY o.id;

SELECT '✅ 30 questions complètes importées pour CE1 Mathématiques !' as status;

