-- ============================================================================
-- QUESTIONS PÉDAGOGIQUES RÉELLES - PARTIE 2
-- MATHÉMATIQUES CE4, CE5, CE6 (90 questions)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- MATHÉMATIQUES CE4 (30 questions)
-- ============================================================================

-- Objectif 1: Grands nombres (jusqu'à 1 000 000)
DELETE FROM questions WHERE objective_id = 31;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(31, 'Combien de zéros y a-t-il dans un million ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '3', '4', '5', '6', 'Un million s''écrit 1 000 000 (6 zéros)', 1.0),
(31, 'Écris en chiffres : cinquante-deux mille trois cents', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '5230', '5 2300', '52300', '523000', 'Cinquante-deux mille trois cents = 52 300', 1.0),
(31, 'Quel est le nombre qui vient après 999 999 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1000000', 'Après 999 999 vient 1 000 000 (un million)', 1.0);

-- Objectif 2: Opérations avec grands nombres
DELETE FROM questions WHERE objective_id = 32;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(32, 'Combien font 1000 × 100 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '10000', '50000', '90000', '100000', '1000 × 100 = 100 000', 1.0),
(32, 'Combien font 4560 ÷ 10 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '445', '456', '465', '546', '4560 ÷ 10 = 456', 1.0),
(32, 'Une école a 3 250 élèves. Une autre en a 2 785. Quelle est la différence ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '465', '3250 - 2785 = 465 élèves', 1.0);

-- Objectif 3: Fractions équivalentes et opérations
DELETE FROM questions WHERE objective_id = 33;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(33, 'Quelle fraction est équivalente à 1/2 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '1/3', '1/4', '2/4', '3/5', '1/2 = 2/4 (multiplier par 2)', 1.0),
(33, 'Combien font 1/4 + 1/4 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '1/8', '1/2', '2/8', '2/4', '1/4 + 1/4 = 2/4 = 1/2', 1.0),
(33, 'Si tu manges 2/5 d''une pizza et ton ami 1/5, quelle fraction reste-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '2/5', '2/5 + 1/5 = 3/5 mangés, donc 5/5 - 3/5 = 2/5 reste', 1.0);

-- Objectif 4: Nombres décimaux (opérations)
DELETE FROM questions WHERE objective_id = 34;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(34, 'Combien font 2,5 + 1,5 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '3,0', '3,5', '3,7', '4,0', '2,5 + 1,5 = 4,0', 1.0),
(34, 'Combien font 5,8 - 2,3 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '3,4', '3,5', '3,6', '3,7', '5,8 - 2,3 = 3,5', 1.0),
(34, 'Un mètre de tissu coûte 12,50 DH. Combien coûtent 4 mètres ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '50', '12,50 × 4 = 50 DH', 1.0);

-- Objectif 5: Aires et périmètres complexes
DELETE FROM questions WHERE objective_id = 35;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(35, 'L''aire d''un rectangle de 8 cm × 5 cm est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '13 cm²', '26 cm²', '40 cm²', '45 cm²', 'Aire = L × l = 8 × 5 = 40 cm²', 1.0),
(35, 'Le périmètre d''un carré de côté 12 cm est :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '24 cm', '36 cm', '44 cm', '48 cm', 'Périmètre = 4 × 12 = 48 cm', 1.0),
(35, 'Un terrain rectangulaire mesure 25 m sur 18 m. Quelle est son aire en m² ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '450', 'Aire = 25 × 18 = 450 m²', 1.0);

-- Objectif 6: Mesures de temps
DELETE FROM questions WHERE objective_id = 36;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(36, 'Combien d''heures dans un jour ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '12', '18', '20', '24', 'Un jour = 24 heures', 1.0),
(36, 'Combien de minutes font 2 heures 30 minutes ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '120 min', '130 min', '150 min', '180 min', '2h = 120 min, donc 120 + 30 = 150 min', 1.0),
(36, 'Un film commence à 14h45 et dure 1h35. À quelle heure se termine-t-il ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '16h20', '14h45 + 1h35 = 16h20', 1.0);

-- Objectif 7: Pourcentages simples
DELETE FROM questions WHERE objective_id = 37;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(37, 'Combien font 50% de 100 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '25', '40', '50', '75', '50% = la moitié, donc 100 ÷ 2 = 50', 1.0),
(37, 'Combien font 25% de 200 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '50', '75', '100', '150', '25% = 1/4, donc 200 ÷ 4 = 50', 1.0),
(37, 'Dans une classe de 40 élèves, 10% sont absents. Combien d''élèves sont absents ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', '10% de 40 = 40 ÷ 10 = 4 élèves', 1.0);

-- Objectif 8: Proportionnalité et échelles
DELETE FROM questions WHERE objective_id = 38;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(38, 'Si 3 pommes coûtent 6 DH, combien coûte 1 pomme ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1 DH', '2 DH', '3 DH', '4 DH', '6 ÷ 3 = 2 DH par pomme', 1.0),
(38, 'Sur une carte, 1 cm représente 10 km. Quelle distance représente 5 cm ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '15 km', '25 km', '50 km', '75 km', '5 × 10 = 50 km', 1.0),
(38, 'Une voiture consomme 8 litres d''essence pour 100 km. Combien consomme-t-elle pour 250 km ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '20', '(8 × 250) ÷ 100 = 20 litres', 1.0);

-- Objectif 9: Solides géométriques
DELETE FROM questions WHERE objective_id = 39;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(39, 'Combien de faces a un cube ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '4', '5', '7', '6', 'Un cube a 6 faces carrées', 1.0),
(39, 'Quelle forme est un ballon de football ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Cube', 'Sphère', 'Cylindre', 'Pyramide', 'Un ballon est une sphère', 1.0),
(39, 'Combien d''arêtes a un pavé droit ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '12', 'Un pavé droit a 12 arêtes', 1.0);

-- Objectif 10: Problèmes à plusieurs étapes
DELETE FROM questions WHERE objective_id = 40;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(40, 'Ali achète 3 cahiers à 8 DH chacun. Combien paie-t-il ?', 'SHORT_ANSWER', 'FACILE', 1, '24', '3 × 8 = 24 DH', 1.0),
(40, 'Sara a 150 DH. Elle achète 2 livres à 35 DH chacun et un stylo à 12 DH. Combien lui reste-t-il ?', 'SHORT_ANSWER', 'MOYENNE', 2, '68', '(2×35) + 12 = 82 DH dépensés, 150 - 82 = 68 DH', 1.0),
(40, 'Un bus transporte 45 passagers. À l''arrêt, 18 descendent et 27 montent. Combien de passagers y a-t-il maintenant ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '54', '45 - 18 + 27 = 54 passagers', 1.0);


-- ============================================================================
-- MATHÉMATIQUES CE5 (30 questions)
-- ============================================================================

-- Objectif 1: Nombres jusqu'à 10 000 000
DELETE FROM questions WHERE objective_id = 41;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(41, 'Combien de millions dans 5 000 000 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '5', '50', '500', '5000', '5 000 000 = 5 millions', 1.0),
(41, 'Écris en chiffres : trois millions quatre cent mille', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '3040000', '3004000', '3400000', '3440000', 'Trois millions quatre cent mille = 3 400 000', 1.0),
(41, 'Quel est le chiffre des centaines de mille dans 7 856 432 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '8', 'Dans 7 856 432, le chiffre des centaines de mille est 8', 1.0);

-- Objectif 2: Opérations complexes
DELETE FROM questions WHERE objective_id = 42;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(42, 'Combien font 150 × 40 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '4500', '5000', '5500', '6000', '150 × 40 = 6000', 1.0),
(42, 'Combien font 8400 ÷ 12 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '600', '650', '700', '750', '8400 ÷ 12 = 700', 1.0),
(42, 'Une usine produit 1250 pièces par jour. Combien en produit-elle en 15 jours ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '18750', '1250 × 15 = 18 750 pièces', 1.0);

-- Objectif 3: Fractions décimales
DELETE FROM questions WHERE objective_id = 43;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(43, 'Combien fait 3/10 en nombre décimal ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '0,3', '0,03', '3,0', '30', '3/10 = 0,3', 1.0),
(43, 'Quelle fraction représente 0,25 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '2/10', '3/10', '1/2', '1/4', '0,25 = 25/100 = 1/4', 1.0),
(43, 'Convertis 7/100 en nombre décimal', 'SHORT_ANSWER', 'DIFFICILE', 3, '0,07', '7/100 = 0,07', 1.0);

-- Objectif 4: Pourcentages et rabais
DELETE FROM questions WHERE objective_id = 44;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(44, 'Combien font 20% de 100 DH ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '10 DH', '15 DH', '20 DH', '25 DH', '20% de 100 = 100 × 20/100 = 20 DH', 1.0),
(44, 'Un article coûte 200 DH avec 10% de réduction. Quel est le nouveau prix ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '150 DH', '170 DH', '175 DH', '180 DH', '10% de 200 = 20 DH, donc 200 - 20 = 180 DH', 1.0),
(44, 'Dans une classe de 50 élèves, 60% sont des filles. Combien y a-t-il de filles ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '30', '60% de 50 = (50 × 60) ÷ 100 = 30 filles', 1.0);

-- Objectif 5: Aires et volumes
DELETE FROM questions WHERE objective_id = 45;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(45, 'L''aire d''un triangle = (base × hauteur) ÷ ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1', '2', '3', '4', 'Aire du triangle = (base × hauteur) ÷ 2', 1.0),
(45, 'Un triangle a une base de 10 cm et une hauteur de 6 cm. Quelle est son aire ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '30 cm²', '40 cm²', '50 cm²', '60 cm²', '(10 × 6) ÷ 2 = 30 cm²', 1.0),
(45, 'Un cube a une arête de 5 cm. Quel est son volume ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '125', 'Volume = côté³ = 5 × 5 × 5 = 125 cm³', 1.0);

-- Objectif 6: Vitesse, distance, temps
DELETE FROM questions WHERE objective_id = 46;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(46, 'Si une voiture roule à 60 km/h, quelle distance parcourt-elle en 2 heures ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '80 km', '100 km', '120 km', '140 km', 'Distance = vitesse × temps = 60 × 2 = 120 km', 1.0),
(46, 'Un train parcourt 300 km en 3 heures. Quelle est sa vitesse moyenne ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '75 km/h', '80 km/h', '90 km/h', '100 km/h', 'Vitesse = distance ÷ temps = 300 ÷ 3 = 100 km/h', 1.0),
(46, 'À 50 km/h, combien de temps faut-il pour parcourir 250 km ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '5', 'Temps = distance ÷ vitesse = 250 ÷ 50 = 5 heures', 1.0);

-- Objectif 7: Moyennes
DELETE FROM questions WHERE objective_id = 47;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(47, 'Quelle est la moyenne de 10 et 20 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '12', '15', '18', '20', 'Moyenne = (10 + 20) ÷ 2 = 15', 1.0),
(47, 'Quelle est la moyenne de 12, 15 et 18 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '15', '16', '17', '18', 'Moyenne = (12 + 15 + 18) ÷ 3 = 45 ÷ 3 = 15', 1.0),
(47, 'Ali a eu 14, 16, 12 et 18 à ses contrôles. Quelle est sa moyenne ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '15', '(14 + 16 + 12 + 18) ÷ 4 = 60 ÷ 4 = 15', 1.0);

-- Objectif 8: Nombres relatifs (introduction)
DELETE FROM questions WHERE objective_id = 48;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(48, 'Quel nombre est plus petit : -5 ou -2 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '-5', '-2', 'Égaux', 'Impossible', '-5 < -2 (plus à gauche sur la droite numérique)', 1.0),
(48, 'La température était de 3°C. Elle baisse de 5°C. Quelle est la nouvelle température ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '-3°C', '-2°C', '0°C', '2°C', '3 - 5 = -2°C', 1.0),
(48, 'Quel est l''opposé de +7 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '-7', 'L''opposé de +7 est -7', 1.0);

-- Objectif 9: Statistiques simples
DELETE FROM questions WHERE objective_id = 49;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(49, 'Dans la série 5, 8, 10, 8, 9, quel nombre apparaît le plus ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '5', '8', '9', '10', '8 apparaît 2 fois, c''est le mode', 1.0),
(49, 'Range ces nombres dans l''ordre : 12, 8, 15, 10. Quel est le nombre du milieu (médiane) ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '10', '10,5', '11', '12', 'Ordre : 8, 10, 12, 15. Médiane = (10+12)÷2 = 11', 1.0),
(49, 'Les notes sont : 12, 14, 16, 18. Quelle est l''étendue (différence entre max et min) ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6', 'Étendue = 18 - 12 = 6', 1.0);

-- Objectif 10: Problèmes composés
DELETE FROM questions WHERE objective_id = 50;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(50, 'Un magasin vend 125 articles par jour. Combien en vend-il en 1 semaine (7 jours) ?', 'SHORT_ANSWER', 'FACILE', 1, '875', '125 × 7 = 875 articles', 1.0),
(50, 'Une piscine contient 15000 litres d''eau. On vide 3500 litres puis on ajoute 2000 litres. Combien y a-t-il d''eau maintenant ?', 'SHORT_ANSWER', 'MOYENNE', 2, '13500', '15000 - 3500 + 2000 = 13500 litres', 1.0),
(50, 'Un fermier a 240 poulets. Il en vend 1/4, puis achète 50 poulets. Combien en a-t-il maintenant ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '230', '240 ÷ 4 = 60 vendus, 240 - 60 + 50 = 230 poulets', 1.0);


-- ============================================================================
-- MATHÉMATIQUES CE6 (30 questions)
-- ============================================================================

-- Objectif 1: Nombres très grands et notation scientifique
DELETE FROM questions WHERE objective_id = 51;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(51, 'Un milliard s''écrit avec combien de zéros ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '6', '7', '8', '9', 'Un milliard = 1 000 000 000 (9 zéros)', 1.0),
(51, 'Écris en chiffres : quinze millions huit cent mille', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '15080000', '15800000', '15008000', '15000800', 'Quinze millions huit cent mille = 15 800 000', 1.0),
(51, 'Combien de milliers dans 3 500 000 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '3500', '3 500 000 ÷ 1000 = 3500 milliers', 1.0);

-- Objectif 2: Opérations sur les décimaux
DELETE FROM questions WHERE objective_id = 52;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(52, 'Combien font 3,5 × 10 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '3,50', '30,5', '35', '350', '3,5 × 10 = 35', 1.0),
(52, 'Combien font 12,8 ÷ 4 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '3,1', '3,2', '3,3', '3,4', '12,8 ÷ 4 = 3,2', 1.0),
(52, 'Un tissu coûte 8,75 DH le mètre. Combien coûtent 12 mètres ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '105', '8,75 × 12 = 105 DH', 1.0);

-- Objectif 3: Proportionnalité et règle de trois
DELETE FROM questions WHERE objective_id = 53;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(53, 'Si 5 pommes coûtent 15 DH, combien coûtent 10 pommes ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '20 DH', '25 DH', '28 DH', '30 DH', '15 × 2 = 30 DH', 1.0),
(53, 'Un robinet remplit une baignoire en 15 minutes. Combien de temps pour remplir 3 baignoires ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '30 min', '40 min', '45 min', '50 min', '15 × 3 = 45 minutes', 1.0),
(53, 'Pour faire un gâteau pour 6 personnes, il faut 3 œufs. Combien d''œufs pour 18 personnes ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '9', '(3 × 18) ÷ 6 = 9 œufs', 1.0);

-- Objectif 4: Pourcentages complexes
DELETE FROM questions WHERE objective_id = 54;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(54, 'Combien font 30% de 200 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '40', '50', '55', '60', '30% de 200 = (200 × 30) ÷ 100 = 60', 1.0),
(54, 'Un article de 500 DH a une réduction de 15%. Quel est le nouveau prix ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '400 DH', '415 DH', '425 DH', '450 DH', '15% de 500 = 75 DH, donc 500 - 75 = 425 DH', 1.0),
(54, 'Le prix d''un produit augmente de 20%. Si l''ancien prix était 250 DH, quel est le nouveau prix ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '300', '20% de 250 = 50 DH, donc 250 + 50 = 300 DH', 1.0);

-- Objectif 5: Géométrie : cercle et pi
DELETE FROM questions WHERE objective_id = 55;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(55, 'Le diamètre d''un cercle est le double de quoi ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'L''aire', 'Le rayon', 'Le périmètre', 'La corde', 'Diamètre = 2 × rayon', 1.0),
(55, 'Un cercle a un rayon de 5 cm. Quel est son diamètre ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '5 cm', '7,5 cm', '10 cm', '15 cm', 'Diamètre = 2 × 5 = 10 cm', 1.0),
(55, 'Le périmètre d''un cercle se calcule avec quelle formule ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '2πr', 'Périmètre (circonférence) = 2 × π × rayon', 1.0);

-- Objectif 6: Puissances
DELETE FROM questions WHERE objective_id = 56;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(56, 'Combien font 2³ (2 au cube) ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '4', '6', '8', '9', '2³ = 2 × 2 × 2 = 8', 1.0),
(56, 'Combien font 10² ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '20', '50', '80', '100', '10² = 10 × 10 = 100', 1.0),
(56, 'Combien font 5³ ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '125', '5³ = 5 × 5 × 5 = 125', 1.0);

-- Objectif 7: Équations simples
DELETE FROM questions WHERE objective_id = 57;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(57, 'Si x + 5 = 12, combien vaut x ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '5', '6', '8', '7', 'x = 12 - 5 = 7', 1.0),
(57, 'Si 3x = 15, combien vaut x ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5', '6', '12', '18', 'x = 15 ÷ 3 = 5', 1.0),
(57, 'Si 2x + 4 = 14, combien vaut x ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '5', '2x = 14 - 4 = 10, donc x = 5', 1.0);

-- Objectif 8: Échelles et plans
DELETE FROM questions WHERE objective_id = 58;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(58, 'Sur une carte à l''échelle 1/100, 1 cm représente :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '1 cm', '10 cm', '50 cm', '100 cm', 'Échelle 1/100 signifie 1 cm = 100 cm réels', 1.0),
(58, 'Sur un plan à l''échelle 1:1000, une distance de 5 cm représente combien de mètres réels ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '5 m', '25 m', '50 m', '500 m', '5 cm × 1000 = 5000 cm = 50 m', 1.0),
(58, 'Sur une maquette à l''échelle 1:200, une longueur réelle de 40 m mesure combien sur la maquette ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '20', '4000 cm ÷ 200 = 20 cm', 1.0);

-- Objectif 9: Probabilités simples
DELETE FROM questions WHERE objective_id = 59;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
(59, 'En lançant une pièce, quelle est la probabilité d''obtenir "face" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '1/4', '1/3', '1/2', '1', 'Il y a 2 résultats possibles, donc 1/2', 1.0),
(59, 'Dans un sac de 10 billes (6 rouges, 4 bleues), quelle est la probabilité de tirer une bille rouge ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '1/2', '1/3', '3/5', '6/10', '6 rouges sur 10 = 6/10', 1.0),
(59, 'Sur un dé à 6 faces, quelle est la probabilité d''obtenir un nombre pair ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1/2', 'Nombres pairs : 2, 4, 6 = 3 sur 6 = 1/2', 1.0);

-- Objectif 10: Problèmes d''optimisation
DELETE FROM questions WHERE objective_id = 60;
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
(60, 'Pour acheter 6 cahiers à 8 DH chacun, combien faut-il payer ?', 'SHORT_ANSWER', 'FACILE', 1, '48', '6 × 8 = 48 DH', 1.0),
(60, 'Un train part à 8h30 et arrive à 11h15. Combien de temps a duré le voyage ?', 'SHORT_ANSWER', 'MOYENNE', 2, '2h45', 'De 8h30 à 11h15 = 2h45', 1.0),
(60, 'Un rectangle a un périmètre de 40 cm et une largeur de 8 cm. Quelle est sa longueur ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '12', 'P = 2(L+l), donc 40 = 2(L+8), 20 = L+8, L = 12 cm', 1.0);


-- ============================================================================
-- ✅ PARTIE 2 TERMINÉE : 90 QUESTIONS (CE4, CE5, CE6)
-- ============================================================================

COMMIT;

-- Message de confirmation
DO $$
BEGIN
  RAISE NOTICE '✅ Import des questions pour CE4, CE5, CE6 en Mathématiques terminé !';
  RAISE NOTICE '📊 90 questions supplémentaires importées';
  RAISE NOTICE '🎯 Total Mathématiques CE1-CE6 : 180 questions';
  RAISE NOTICE '🚀 Prochaine étape : Créer les questions de Français et Arabe';
END $$;

