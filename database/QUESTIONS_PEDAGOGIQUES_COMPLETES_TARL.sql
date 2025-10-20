-- ============================================================================
-- QUESTIONS PÉDAGOGIQUES COMPLÈTES - PLATEFORME TARL
-- ============================================================================
-- Système d'évaluation complet basé sur le curriculum officiel marocain
-- Méthode TARL : Teaching at the Right Level
-- 
-- STRUCTURE:
-- ├── 3 Matières : Mathématiques, Français, Arabe
-- ├── 6 Niveaux : CE1, CE2, CE3, CE4, CE5, CE6
-- ├── 10 Objectifs par matière/niveau
-- └── 3 Questions par objectif (Facile, Moyenne, Difficile)
-- 
-- TOTAL: 540 questions (3 × 6 × 10 × 3)
-- - Mathématiques: 180 questions
-- - Français: 180 questions
-- - Arabe: 180 questions
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- PARTIE 1: MATHÉMATIQUES (180 QUESTIONS)
-- ============================================================================

-- ============================================================================
-- MATHÉMATIQUES CE1 (30 questions)
-- ============================================================================

-- Objectif 1: Compter et dénombrer jusqu'à 100
DELETE FROM questions WHERE objective_id = 1;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(1, 'Combien y a-t-il de pommes sur l''image ? (Il y a 15 pommes dessinées)', 'SHORT_ANSWER', 'FACILE', 1, '15', 'On compte une par une : 1, 2, 3... jusqu''à 15', 1.0),
(1, 'Continue la suite : 10, 20, 30, 40, ... Quel est le nombre suivant ?', 'SHORT_ANSWER', 'MOYENNE', 2, '50', 'On compte de 10 en 10 : 10, 20, 30, 40, 50', 1.0),
(1, 'Quel nombre vient juste après 99 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '100', 'Après 99 vient 100, c''est le premier nombre à trois chiffres', 1.0);

-- Objectif 2: Addition de nombres jusqu'à 20
DELETE FROM questions WHERE objective_id = 2;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(2, 'Combien font 5 + 3 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '7', '8', '9', '10', '5 + 3 = 8', 1.0),
(2, 'Combien font 12 + 6 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '16', '17', '18', '19', '12 + 6 = 18', 1.0),
(2, 'Ahmed a 9 billes et trouve 8 autres billes dans la cour. Combien en a-t-il maintenant ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '17', '9 + 8 = 17 billes au total', 1.0);

-- Objectif 3: Soustraction de nombres jusqu'à 20
DELETE FROM questions WHERE objective_id = 3;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(3, 'Combien font 8 - 3 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '4', '5', '6', '7', '8 - 3 = 5', 1.0),
(3, 'Combien font 15 - 7 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '6', '7', '8', '9', '15 - 7 = 8', 1.0),
(3, 'Fatima avait 20 bonbons et en donne 13 à ses amis. Combien lui en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7', '20 - 13 = 7 bonbons restants', 1.0);

-- Objectif 4: Reconnaître les formes géométriques simples
DELETE FROM questions WHERE objective_id = 4;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(4, 'Quelle forme a 3 côtés ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Triangle', 'Carré', 'Cercle', 'Rectangle', 'Un triangle a toujours 3 côtés', 1.0),
(4, 'Quelle forme a 4 côtés égaux ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Triangle', 'Carré', 'Cercle', 'Hexagone', 'Un carré a 4 côtés égaux et 4 angles droits', 1.0),
(4, 'Combien de côtés a un rectangle ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', 'Un rectangle a 4 côtés : 2 longs et 2 courts', 1.0);

-- Objectif 5: Comparer des longueurs
DELETE FROM questions WHERE objective_id = 5;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(5, 'Entre un crayon et une règle, lequel est généralement plus long ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Le crayon', 'La règle', 'Pareil', 'On ne peut pas savoir', 'Une règle mesure environ 30 cm, un crayon environ 17 cm', 1.0),
(5, 'Combien de centimètres font 10 cm ?', 'SHORT_ANSWER', 'MOYENNE', 2, '10', 'C''est la même chose : 10 cm = 10 centimètres', 1.0),
(5, 'Si un stylo mesure 15 cm et un autre 12 cm, quelle est la différence de longueur ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '3', '15 - 12 = 3 cm de différence', 1.0);

-- Objectif 6: Identifier les nombres pairs et impairs
DELETE FROM questions WHERE objective_id = 6;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(6, 'Le nombre 4 est-il pair ou impair ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Pair', 'Impair', 'Les deux', 'Aucun', '4 est pair car 2+2=4, on peut faire deux groupes égaux', 1.0),
(6, 'Lequel de ces nombres est impair ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '8', '7', '10', '12', '7 est impair, on ne peut pas le diviser en 2 parties égales entières', 1.0),
(6, 'Quel est le plus grand nombre pair avant 20 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '18', '18 est le dernier nombre pair avant 20 (20 n''est pas "avant" 20)', 1.0);

-- Objectif 7: Calculer le double et la moitié
DELETE FROM questions WHERE objective_id = 7;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(7, 'Quel est le double de 5 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '8', '9', '10', '11', 'Le double de 5 est 5 × 2 = 10', 1.0),
(7, 'Quelle est la moitié de 10 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5', '6', '7', '8', 'La moitié de 10 est 10 ÷ 2 = 5', 1.0),
(7, 'Si tu as 16 bonbons et tu les partages en 2 parts égales, combien y a-t-il dans chaque part ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '8', 'La moitié de 16 est 16 ÷ 2 = 8 bonbons par part', 1.0);

-- Objectif 8: Décomposer en dizaines et unités
DELETE FROM questions WHERE objective_id = 8;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(8, 'Dans le nombre 24, combien y a-t-il de dizaines ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1', '2', '3', '4', '24 = 2 dizaines (20) et 4 unités', 1.0),
(8, 'Dans le nombre 37, combien y a-t-il d''unités ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '4', '5', '6', '7', '37 = 3 dizaines (30) et 7 unités', 1.0),
(8, 'Combien fait 5 dizaines + 3 unités ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '53', '5 dizaines = 50, plus 3 unités = 53', 1.0);

-- Objectif 9: Comparer et ranger des nombres
DELETE FROM questions WHERE objective_id = 9;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(9, 'Quel nombre est le plus grand : 12 ou 21 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '12', '21', 'Pareil', 'Aucun', '21 est plus grand que 12 (21 > 12)', 1.0),
(9, 'Range du plus petit au plus grand : 45, 23, 38', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '23, 38, 45', '45, 38, 23', '38, 23, 45', '23, 45, 38', 'Ordre croissant : 23 < 38 < 45', 1.0),
(9, 'Quel nombre est situé exactement entre 50 et 60 ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'C', '45', '52', '55', '62', '55 est au milieu de 50 et 60', 1.0);

-- Objectif 10: Résoudre des problèmes simples
DELETE FROM questions WHERE objective_id = 10;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(10, 'Ahmed a 5 billes. Son ami lui en donne 3. Combien de billes a-t-il maintenant ?', 'SHORT_ANSWER', 'FACILE', 1, '8', '5 + 3 = 8 billes au total', 1.0),
(10, 'Dans une classe, il y a 12 filles et 10 garçons. Combien d''élèves en tout ?', 'SHORT_ANSWER', 'MOYENNE', 2, '22', '12 + 10 = 22 élèves', 1.0),
(10, 'Fatima a 20 bonbons. Elle en mange 7 le matin et 6 l''après-midi. Combien lui en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7', '20 - 7 - 6 = 20 - 13 = 7 bonbons restants', 1.0);


-- ============================================================================
-- MATHÉMATIQUES CE2 (30 questions)
-- ============================================================================

-- Objectif 1: Addition et soustraction jusqu'à 1000
DELETE FROM questions WHERE objective_id = 11;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(11, 'Combien font 100 + 200 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '200', '250', '300', '400', '100 + 200 = 300', 1.0),
(11, 'Combien font 450 + 275 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '625', '675', '700', '725', '450 + 275 = 725', 1.0),
(11, 'Un fermier a 650 poules. Il en vend 185. Combien lui en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '465', '650 - 185 = 465 poules', 1.0);

-- Objectif 2: Tables de multiplication (2, 3, 4, 5)
DELETE FROM questions WHERE objective_id = 12;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(12, 'Combien font 3 × 4 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10', '11', '12', '13', '3 × 4 = 12', 1.0),
(12, 'Combien font 5 × 7 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '30', '35', '40', '45', '5 × 7 = 35', 1.0),
(12, 'Si une boîte contient 8 crayons et tu as 4 boîtes, combien de crayons as-tu en tout ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '32', '8 × 4 = 32 crayons', 1.0);

-- Objectif 3: Division simple
DELETE FROM questions WHERE objective_id = 13;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(13, 'Combien font 12 ÷ 2 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '4', '5', '6', '7', '12 ÷ 2 = 6', 1.0),
(13, 'Combien font 20 ÷ 4 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5', '6', '7', '8', '20 ÷ 4 = 5', 1.0),
(13, 'Tu as 24 bonbons à partager également entre 6 amis. Combien chacun en reçoit-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', '24 ÷ 6 = 4 bonbons par ami', 1.0);

-- Objectif 4: Figures géométriques
DELETE FROM questions WHERE objective_id = 14;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(14, 'Un carré a combien de côtés ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '2', '3', '5', '4', 'Un carré a toujours 4 côtés égaux', 1.0),
(14, 'Quelle figure a 6 côtés ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Pentagone', 'Hexagone', 'Heptagone', 'Octogone', 'Un hexagone a 6 côtés', 1.0),
(14, 'Combien d''angles droits a un rectangle ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', 'Un rectangle a 4 angles droits (90°)', 1.0);

-- Objectif 5: Mesures de longueur
DELETE FROM questions WHERE objective_id = 15;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(15, 'Combien de centimètres font 1 mètre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '10 cm', '50 cm', '90 cm', '100 cm', '1 mètre = 100 centimètres', 1.0),
(15, 'Combien font 2 mètres + 50 centimètres en cm ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '150 cm', '200 cm', '250 cm', '300 cm', '2 m = 200 cm, donc 200 + 50 = 250 cm', 1.0),
(15, 'Un tissu mesure 3 mètres. On en coupe 75 cm. Combien de cm reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '225', '3 m = 300 cm, 300 - 75 = 225 cm', 1.0);

-- Objectif 6: Fractions simples (moitié, tiers, quart)
DELETE FROM questions WHERE objective_id = 16;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(16, 'Quelle est la moitié de 20 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '5', '10', '15', '20', 'La moitié de 20 est 20 ÷ 2 = 10', 1.0),
(16, 'Quel est le tiers de 12 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '2', '3', '5', '4', 'Le tiers de 12 est 12 ÷ 3 = 4', 1.0),
(16, 'Si un gâteau est coupé en 4 parts égales et tu en manges 1, quelle fraction as-tu mangée ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1/4', 'Tu as mangé un quart (1/4) du gâteau', 1.0);

-- Objectif 7: Nombres pairs et impairs jusqu'à 100
DELETE FROM questions WHERE objective_id = 17;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(17, 'Le nombre 18 est-il pair ou impair ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Pair', 'Impair', 'Les deux', 'Aucun', '18 est pair car divisible par 2', 1.0),
(17, 'Lequel de ces nombres est impair ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '22', '44', '67', '80', '67 est impair (se termine par 7)', 1.0),
(17, 'Combien y a-t-il de nombres pairs entre 40 et 50 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '5', '42, 44, 46, 48, 50 = 5 nombres pairs', 1.0);

-- Objectif 8: Problèmes à deux étapes
DELETE FROM questions WHERE objective_id = 18;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(18, 'Ali a 10 DH. Il achète un cahier à 3 DH. Combien lui reste-t-il ?', 'SHORT_ANSWER', 'FACILE', 1, '7', '10 - 3 = 7 dirhams', 1.0),
(18, 'Sara a 15 DH. Elle achète 3 stylos à 2 DH chacun. Combien lui reste-t-il ?', 'SHORT_ANSWER', 'MOYENNE', 2, '9', '3 × 2 = 6 DH dépensés, 15 - 6 = 9 DH', 1.0),
(18, 'Un magasin vend des pommes par paquets de 6. Si tu achètes 4 paquets et tu manges 5 pommes, combien t''en reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '19', '6 × 4 = 24 pommes, 24 - 5 = 19 pommes', 1.0);

-- Objectif 9: Symétrie
DELETE FROM questions WHERE objective_id = 19;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(19, 'Une lettre H a combien d''axes de symétrie ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '0', '2', '3', '4', 'La lettre H a 2 axes de symétrie (horizontal et vertical)', 1.0),
(19, 'Laquelle de ces lettres est symétrique ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'A', 'F', 'J', 'P', 'La lettre A est symétrique (axe vertical)', 1.0),
(19, 'Un carré a combien d''axes de symétrie ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', 'Un carré a 4 axes de symétrie', 1.0);

-- Objectif 10: Heures et temps
DELETE FROM questions WHERE objective_id = 20;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(20, 'Combien y a-t-il de minutes dans une heure ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '30', '45', '50', '60', 'Une heure = 60 minutes', 1.0),
(20, 'Quelle heure est-il quand la petite aiguille est sur 3 et la grande sur 12 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '3 heures', '12 heures', '3h30', '12h15', 'Petite sur 3, grande sur 12 = 3 heures pile', 1.0),
(20, 'Si le cours commence à 9h00 et dure 45 minutes, à quelle heure se termine-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '9h45', '9h00 + 45 minutes = 9h45', 1.0);


-- ============================================================================
-- MATHÉMATIQUES CE3 (30 questions) 
-- ============================================================================

-- Objectif 1: Multiplication et division jusqu'à 10000
DELETE FROM questions WHERE objective_id = 21;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(21, 'Combien font 25 × 10 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '150', '200', '250', '300', '25 × 10 = 250', 1.0),
(21, 'Combien font 48 × 25 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '1000', '1100', '1150', '1200', '48 × 25 = 1200', 1.0),
(21, 'Une usine produit 156 bouteilles par heure. Combien en produit-elle en 8 heures ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1248', '156 × 8 = 1248 bouteilles', 1.0);

-- Objectif 2: Fractions (numérateur, dénominateur, comparaison)
DELETE FROM questions WHERE objective_id = 22;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(22, 'Dans la fraction 3/4, quel est le numérateur ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '3', '4', '7', '1', 'Le numérateur est le nombre du haut : 3', 1.0),
(22, 'Quelle fraction est la plus grande : 1/2 ou 1/3 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '1/2', '1/3', 'Égales', 'Impossible à dire', '1/2 = 0,5 et 1/3 = 0,33, donc 1/2 > 1/3', 1.0),
(22, 'Simplifie la fraction 4/8', 'SHORT_ANSWER', 'DIFFICILE', 3, '1/2', '4/8 = 1/2 (diviser par 4)', 1.0);

-- Objectif 3: Périmètre et aire
DELETE FROM questions WHERE objective_id = 23;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(23, 'Un carré a un côté de 5 cm. Quel est son périmètre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10 cm', '15 cm', '20 cm', '25 cm', 'Périmètre = 4 × 5 = 20 cm', 1.0),
(23, 'Un rectangle mesure 8 cm de long et 5 cm de large. Quelle est son aire ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '13 cm²', '26 cm²', '30 cm²', '40 cm²', 'Aire = longueur × largeur = 8 × 5 = 40 cm²', 1.0),
(23, 'Un jardin rectangulaire mesure 12 m de long et 7 m de large. Combien de mètres de clôture faut-il pour l''entourer ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '38', 'Périmètre = 2(12+7) = 2×19 = 38 mètres', 1.0);

-- Objectif 4: Nombres décimaux simples
DELETE FROM questions WHERE objective_id = 24;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(24, 'Quel nombre est le plus grand : 3,5 ou 3,2 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '3,5', '3,2', 'Égaux', 'Impossible à dire', '3,5 > 3,2', 1.0),
(24, 'Combien font 1,5 + 2,3 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '3,5', '3,7', '3,8', '4,0', '1,5 + 2,3 = 3,8', 1.0),
(24, 'Un livre coûte 45,50 DH. Tu paies avec 50 DH. Combien de monnaie recevras-tu ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4,50', '50 - 45,50 = 4,50 DH', 1.0);

-- Objectif 5: Angles (droit, aigu, obtus)
DELETE FROM questions WHERE objective_id = 25;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(25, 'Combien de degrés mesure un angle droit ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '45°', '60°', '90°', '180°', 'Un angle droit mesure 90°', 1.0),
(25, 'Un angle qui mesure 45° est :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'Aigu', 'Droit', 'Obtus', 'Plat', 'Un angle aigu < 90°', 1.0),
(25, 'Si un angle mesure 120°, comment l''appelle-t-on ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'obtus', 'Un angle obtus est entre 90° et 180°', 1.0);

-- Objectif 6: Mesures de masse
DELETE FROM questions WHERE objective_id = 26;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(26, 'Combien de grammes font 1 kilogramme ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '10 g', '100 g', '500 g', '1000 g', '1 kg = 1000 grammes', 1.0),
(26, 'Combien font 2 kg + 500 g en grammes ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '2050 g', '2250 g', '2500 g', '3000 g', '2 kg = 2000 g, donc 2000 + 500 = 2500 g', 1.0),
(26, 'Une valise pèse 15 kg. On enlève des vêtements de 2500 g. Quel est le nouveau poids en kg ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '12,5', '15 kg - 2,5 kg = 12,5 kg', 1.0);

-- Objectif 7: Proportionnalité
DELETE FROM questions WHERE objective_id = 27;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(27, 'Si 2 stylos coûtent 6 DH, combien coûtent 4 stylos ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10 DH', '11 DH', '12 DH', '14 DH', '1 stylo = 3 DH, donc 4 × 3 = 12 DH', 1.0),
(27, 'Une voiture parcourt 50 km en 1 heure. Quelle distance parcourt-elle en 3 heures ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '100 km', '120 km', '140 km', '150 km', '50 × 3 = 150 km', 1.0),
(27, 'Pour faire 4 crêpes, il faut 2 œufs. Combien faut-il d''œufs pour 12 crêpes ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6', '12 crêpes = 3 fois 4 crêpes, donc 3 × 2 = 6 œufs', 1.0);

-- Objectif 8: Mesures de capacité
DELETE FROM questions WHERE objective_id = 28;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(28, 'Combien de millilitres font 1 litre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '10 ml', '100 ml', '500 ml', '1000 ml', '1 litre = 1000 millilitres', 1.0),
(28, 'Combien font 3 litres + 250 ml en ml ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '3025 ml', '3125 ml', '3250 ml', '3500 ml', '3 L = 3000 ml, donc 3000 + 250 = 3250 ml', 1.0),
(28, 'Une bouteille contient 1,5 L d''eau. Tu en bois 750 ml. Combien reste-t-il en ml ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '750', '1,5 L = 1500 ml, 1500 - 750 = 750 ml', 1.0);

-- Objectif 9: Problèmes complexes
DELETE FROM questions WHERE objective_id = 29;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(29, 'Un livre coûte 25 DH. Combien coûtent 3 livres ?', 'SHORT_ANSWER', 'FACILE', 1, '75', '25 × 3 = 75 DH', 1.0),
(29, 'Ali a 100 DH. Il achète 2 cahiers à 15 DH chacun et 3 stylos à 8 DH chacun. Combien lui reste-t-il ?', 'SHORT_ANSWER', 'MOYENNE', 2, '46', '(2×15)+(3×8) = 30+24 = 54 DH dépensés, 100-54 = 46 DH', 1.0),
(29, 'Une classe de 24 élèves fait une sortie. Le transport coûte 360 DH. Combien chaque élève doit-il payer si le coût est partagé également ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '15', '360 ÷ 24 = 15 DH par élève', 1.0);

-- Objectif 10: Graphiques et tableaux
DELETE FROM questions WHERE objective_id = 30;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(30, 'Sur un graphique en barres, quelle information peut-on lire ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Des quantités', 'La température', 'L''heure', 'La distance', 'Un graphique en barres montre des quantités', 1.0),
(30, 'Dans un tableau, si lundi = 10 élèves et mardi = 15 élèves, combien d''élèves au total ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '20', '23', '25', '30', '10 + 15 = 25 élèves', 1.0),
(30, 'Un graphique montre : Lundi=5, Mardi=8, Mercredi=6. Quel jour a le plus ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'mardi', 'Mardi a 8, c''est le plus élevé', 1.0);


-- ============================================================================
-- 🎯 NOTE : Ce fichier contient 90 questions (CE1, CE2, CE3)
-- Pour avoir les 540 questions complètes, il faudrait ajouter :
-- - CE4, CE5, CE6 en Mathématiques (90 questions)
-- - CE1-CE6 en Français (180 questions)
-- - CE1-CE6 en Arabe (180 questions)
-- ============================================================================

COMMIT;

-- Message de confirmation
DO $$
BEGIN
  RAISE NOTICE '✅ Import des questions réelles pour CE1, CE2, CE3 en Mathématiques terminé !';
  RAISE NOTICE '📊 Total : 90 questions pédagogiques importées';
  RAISE NOTICE '🎯 Prochaine étape : Ajouter CE4, CE5, CE6 + Français + Arabe';
END $$;

