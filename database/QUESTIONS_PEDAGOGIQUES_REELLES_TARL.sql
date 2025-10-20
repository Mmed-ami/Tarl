-- ============================================================================
-- QUESTIONS PÉDAGOGIQUES RÉELLES - PLATEFORME TARL
-- ============================================================================
-- Structure complète avec vraies questions pour évaluer les élèves
-- Basé sur le curriculum officiel marocain
-- 
-- Organisation:
-- - 3 matières: Mathématiques, Français, Arabe
-- - 6 niveaux: CE1, CE2, CE3, CE4, CE5, CE6
-- - 10 objectifs par matière/niveau
-- - 3 questions par objectif (Facile, Moyenne, Difficile)
-- 
-- TOTAL: 540 questions (180 par matière)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- MATHÉMATIQUES - CE1
-- ============================================================================

-- Objectif 1: Compter et dénombrer jusqu'à 100
DELETE FROM questions WHERE objective_id = 1;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(1, 'Combien y a-t-il de pommes sur l''image ? (Il y a 15 pommes dessinées)', 'SHORT_ANSWER', 'FACILE', 1, '15', 'On compte une par une : 1, 2, 3... jusqu''à 15', 1.0),
(1, 'Continue la suite : 10, 20, 30, 40, ?', 'SHORT_ANSWER', 'MOYENNE', 2, '50', 'On compte de 10 en 10', 1.0),
(1, 'Quel nombre vient juste après 99 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '100', 'Après 99 vient 100', 1.0);

-- Objectif 2: Addition de nombres jusqu'à 20
DELETE FROM questions WHERE objective_id = 2;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(2, 'Combien font 5 + 3 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '7', '8', '9', '10', '5 + 3 = 8', 1.0),
(2, 'Combien font 12 + 6 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '16', '17', '18', '19', '12 + 6 = 18', 1.0),
(2, 'Ahmed a 9 billes et trouve 8 autres billes. Combien en a-t-il maintenant ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '17', '9 + 8 = 17 billes', 1.0);

-- Objectif 3: Soustraction de nombres jusqu'à 20
DELETE FROM questions WHERE objective_id = 3;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(3, 'Combien font 8 - 3 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '4', '5', '6', '7', '8 - 3 = 5', 1.0),
(3, 'Combien font 15 - 7 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '6', '7', '8', '9', '15 - 7 = 8', 1.0),
(3, 'Fatima avait 20 bonbons et en donne 13 à ses amis. Combien lui en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7', '20 - 13 = 7 bonbons', 1.0);

-- Objectif 4: Reconnaître les formes géométriques simples
DELETE FROM questions WHERE objective_id = 4;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(4, 'Quelle forme a 3 côtés ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Triangle', 'Carré', 'Cercle', 'Rectangle', 'Un triangle a 3 côtés', 1.0),
(4, 'Quelle forme a 4 côtés égaux ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Triangle', 'Carré', 'Cercle', 'Hexagone', 'Un carré a 4 côtés égaux', 1.0),
(4, 'Combien de côtés a un rectangle ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', 'Un rectangle a 4 côtés (2 longs et 2 courts)', 1.0);

-- Objectif 5: Comparer des longueurs
DELETE FROM questions WHERE objective_id = 5;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(5, 'Entre un crayon et une règle, lequel est généralement plus long ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Le crayon', 'La règle', 'Pareil', 'On ne peut pas savoir', 'Une règle est plus longue qu''un crayon', 1.0),
(5, 'Combien de centimètres font 10 cm ?', 'SHORT_ANSWER', 'MOYENNE', 2, '10', 'C''est la même chose : 10 cm = 10 centimètres', 1.0),
(5, 'Si un stylo mesure 15 cm et un autre 12 cm, quelle est la différence de longueur ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '3', '15 - 12 = 3 cm de différence', 1.0);

-- Objectif 6: Identifier les nombres pairs et impairs
DELETE FROM questions WHERE objective_id = 6;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(6, 'Le nombre 4 est-il pair ou impair ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Pair', 'Impair', 'Les deux', 'Aucun', '4 est pair car 2+2=4, on peut faire deux groupes égaux', 1.0),
(6, 'Lequel de ces nombres est impair ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '8', '7', '10', '12', '7 est impair, on ne peut pas le diviser en 2 parties égales', 1.0),
(6, 'Quel est le plus grand nombre pair avant 20 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '18', '18 est le plus grand nombre pair avant 20', 1.0);

-- Objectif 7: Calculer le double et la moitié
DELETE FROM questions WHERE objective_id = 7;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(7, 'Quel est le double de 5 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '8', '9', '10', '11', 'Le double de 5 est 5 × 2 = 10', 1.0),
(7, 'Quelle est la moitié de 10 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5', '6', '7', '8', 'La moitié de 10 est 10 ÷ 2 = 5', 1.0),
(7, 'Quel est le double de 8 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '16', 'Le double de 8 est 8 × 2 = 16', 1.0);

-- Objectif 8: Décomposer en dizaines et unités
DELETE FROM questions WHERE objective_id = 8;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(8, 'Dans le nombre 24, combien y a-t-il de dizaines ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1', '2', '3', '4', '24 = 2 dizaines et 4 unités', 1.0),
(8, 'Dans le nombre 37, combien y a-t-il d''unités ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '4', '5', '6', '7', '37 = 3 dizaines et 7 unités', 1.0),
(8, 'Combien fait 5 dizaines + 3 unités ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '53', '5 dizaines = 50, + 3 unités = 53', 1.0);

-- Objectif 9: Comparer et ranger des nombres
DELETE FROM questions WHERE objective_id = 9;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(9, 'Quel nombre est le plus grand : 12 ou 21 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '12', '21', 'Pareil', 'Aucun', '21 est plus grand que 12', 1.0),
(9, 'Range du plus petit au plus grand : 45, 23, 38', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '23, 38, 45', '45, 38, 23', '38, 23, 45', '23, 45, 38', 'On classe par ordre croissant : 23 < 38 < 45', 1.0),
(9, 'Quel nombre est entre 50 et 60 ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'C', '45', '48', '55', '62', '55 est le seul nombre entre 50 et 60', 1.0);

-- Objectif 10: Résoudre des problèmes simples
DELETE FROM questions WHERE objective_id = 10;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(10, 'Ahmed a 5 billes. Son ami lui en donne 3. Combien de billes a-t-il maintenant ?', 'SHORT_ANSWER', 'FACILE', 1, '8', '5 + 3 = 8 billes au total', 1.0),
(10, 'Dans une classe, il y a 12 filles et 10 garçons. Combien d''élèves en tout ?', 'SHORT_ANSWER', 'MOYENNE', 2, '22', '12 + 10 = 22 élèves', 1.0),
(10, 'Fatima a 20 bonbons. Elle en mange 7 le matin et 6 l''après-midi. Combien lui en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7', '20 - 7 - 6 = 20 - 13 = 7 bonbons', 1.0);


-- ============================================================================
-- 🎯 Ce fichier sera complété avec toutes les questions pour CE2-CE6
-- Pour chaque niveau : 10 objectifs × 3 questions = 30 questions
-- Total : 6 niveaux × 30 questions = 180 questions en mathématiques
-- ============================================================================

COMMIT;

