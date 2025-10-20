-- Questions complètes pour CE3, CE4, CE5, CE6 Mathématiques
\c tarl_assessments;

-- ============================================================================
-- CE3 MATHÉMATIQUES - Objectifs (test_id = 3)
-- ============================================================================

-- Créer les objectifs pour CE3 Maths
INSERT INTO objectives (id, placement_test_id, objective_number, title, code) VALUES
(21, 3, 1, 'Lire et écrire les nombres jusqu''à 10 000', 'CE3-MATHS-OBJ-01'),
(22, 3, 2, 'Addition et soustraction avec grands nombres', 'CE3-MATHS-OBJ-02'),
(23, 3, 3, 'Multiplication par nombres à 2 chiffres', 'CE3-MATHS-OBJ-03'),
(24, 3, 4, 'Division euclidienne avec reste', 'CE3-MATHS-OBJ-04'),
(25, 3, 5, 'Fractions simples (1/2, 1/3, 1/4)', 'CE3-MATHS-OBJ-05'),
(26, 3, 6, 'Mesures de capacité (litres)', 'CE3-MATHS-OBJ-06'),
(27, 3, 7, 'Périmètre et aire (introduction)', 'CE3-MATHS-OBJ-07'),
(28, 3, 8, 'Angles et droites parallèles', 'CE3-MATHS-OBJ-08'),
(29, 3, 9, 'Lecture de tableaux et graphiques', 'CE3-MATHS-OBJ-09'),
(30, 3, 10, 'Problèmes à deux étapes', 'CE3-MATHS-OBJ-10');

-- Questions CE3
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Objectif 21
(21, 'Écris en chiffres : trois mille cinq cents', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '350', '3500', '35000', '3050', 'Trois mille cinq cents = 3500', 1.0),
(21, 'Dans 7456, quelle est la valeur du chiffre 4 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '4', '40', '400', '4000', 'Le 4 est à la position des centaines, donc 400', 1.0),
(21, 'Range du plus petit au plus grand : 8523, 8532, 8235', 'SHORT_ANSWER', 'DIFFICILE', 3, '8235, 8523, 8532', NULL, NULL, NULL, NULL, 'On compare milliers, puis centaines, dizaines, unités', 1.0),
-- Objectif 22
(22, 'Calcule : 1456 + 2378 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '3724', '3824', '3834', '3944', '1456 + 2378 = 3834', 1.0),
(22, 'Calcule : 5000 - 2456 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '2444', '2544', '2644', '3544', '5000 - 2456 = 2544', 1.0),
(22, 'Une école a 1245 élèves. 378 partent en voyage. Combien restent ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '867', NULL, NULL, NULL, NULL, '1245 - 378 = 867 élèves', 1.0),
-- Objectif 23
(23, 'Calcule : 23 × 12 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '246', '256', '266', '276', '23 × 12 = 276', 1.0),
(23, 'Calcule : 45 × 25 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '1025', '1125', '1225', '1325', '45 × 25 = 1125', 1.0),
(23, 'Une boîte contient 24 chocolats. Combien dans 15 boîtes ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '360', NULL, NULL, NULL, NULL, '24 × 15 = 360 chocolats', 1.0),
-- Objectif 24
(24, 'Calcule : 17 ÷ 5 = ? reste ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '3 reste 2', '3 reste 3', '4 reste 1', '2 reste 7', '17 ÷ 5 = 3 reste 2 car 3×5=15 et 17-15=2', 1.0),
(24, 'Calcule : 45 ÷ 7 = ? reste ?', 'SHORT_ANSWER', 'MOYENNE', 2, '6 reste 3', NULL, NULL, NULL, NULL, '45 ÷ 7 = 6 reste 3 car 6×7=42 et 45-42=3', 1.0),
(24, 'On partage 58 bonbons entre 8 enfants. Combien chacun et combien reste ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7 reste 2', NULL, NULL, NULL, NULL, '58 ÷ 8 = 7 reste 2', 1.0),
-- Objectif 25
(25, 'Quelle fraction représente une moitié ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '1/2', '1/3', '1/4', '2/3', '1/2 signifie 1 part sur 2 parts égales', 1.0),
(25, 'Quelle fraction est plus grande : 1/2 ou 1/4 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '1/2', '1/4', 'Égales', 'On ne sait pas', '1/2 = 0.5 et 1/4 = 0.25, donc 1/2 > 1/4', 1.0),
(25, 'Une pizza est coupée en 4. Tu manges 1 part. Quelle fraction reste ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '3/4', NULL, NULL, NULL, NULL, 'Il reste 3 parts sur 4 = 3/4', 1.0),
-- Objectif 26
(26, 'Combien de millilitres dans 1 litre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '10', '100', '500', '1000', '1 litre = 1000 millilitres', 1.0),
(26, 'Convertis 3 litres et 250 ml en millilitres', 'SHORT_ANSWER', 'MOYENNE', 2, '3250', NULL, NULL, NULL, NULL, '3 L = 3000 ml, donc 3000 + 250 = 3250 ml', 1.0),
(26, 'Une bouteille de 2L et une de 1,5L. Quelle différence en ml ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '500', NULL, NULL, NULL, NULL, '2L = 2000ml, 1.5L = 1500ml, diff = 500ml', 1.0),
-- Objectif 27
(27, 'Le périmètre d''un carré de côté 6 cm est ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '12 cm', '24 cm', '36 cm', '18 cm', 'Périmètre = 4 × 6 = 24 cm', 1.0),
(27, 'L''aire d''un rectangle 5cm × 3cm est ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '8 cm²', '12 cm²', '15 cm²', '16 cm²', 'Aire = longueur × largeur = 5 × 3 = 15 cm²', 1.0),
(27, 'Un jardin carré a un périmètre de 32m. Quelle est la longueur d''un côté ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '8', NULL, NULL, NULL, NULL, 'Périmètre = 4 × côté, donc côté = 32 ÷ 4 = 8m', 1.0),
-- Objectif 28
(28, 'Combien de degrés dans un angle droit ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '45', '60', '90', '180', 'Un angle droit = 90 degrés', 1.0),
(28, 'Deux droites qui ne se croisent jamais sont ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Perpendiculaires', 'Parallèles', 'Sécantes', 'Obliques', 'Deux droites parallèles ne se croisent jamais', 1.0),
(28, 'Un angle plat mesure combien de degrés ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '180', NULL, NULL, NULL, NULL, 'Un angle plat = 180 degrés (demi-tour)', 1.0),
-- Objectif 29
(29, 'Dans un tableau : Lundi=15, Mardi=20, Mercredi=18. Quel jour a le plus ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Lundi', 'Mardi', 'Mercredi', 'Égal', 'Mardi a 20, c''est le plus grand nombre', 1.0),
(29, 'Températures : Lun=12°, Mar=15°, Mer=10°. Quelle est la température moyenne ?', 'SHORT_ANSWER', 'MOYENNE', 2, '12.33', NULL, NULL, NULL, NULL, 'Moyenne = (12+15+10)÷3 = 37÷3 = 12.33°', 1.0),
(29, 'Ventes : Sem1=45, Sem2=52, Sem3=48. Quelle augmentation entre Sem1 et Sem2 ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '7', NULL, NULL, NULL, NULL, '52 - 45 = 7 unités d''augmentation', 1.0),
-- Objectif 30
(30, 'Marie achète 3 cahiers à 8 DH et 2 stylos à 5 DH. Total ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '26 DH', '32 DH', '38 DH', '34 DH', '(3×8) + (2×5) = 24 + 10 = 34 DH', 1.0),
(30, 'Un bus a 45 places. 28 sont occupées. Combien de places libres ?', 'SHORT_ANSWER', 'MOYENNE', 2, '17', NULL, NULL, NULL, NULL, '45 - 28 = 17 places libres', 1.0),
(30, 'Ahmed a 120 DH. Il dépense 35 DH puis 28 DH. Combien reste ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '57', NULL, NULL, NULL, NULL, '120 - 35 - 28 = 57 DH', 1.0);

-- ============================================================================
-- CE4 MATHÉMATIQUES - Objectifs (test_id = 4)
-- ============================================================================

INSERT INTO objectives (id, placement_test_id, objective_number, title, code) VALUES
(31, 4, 1, 'Nombres jusqu''à 100 000', 'CE4-MATHS-OBJ-01'),
(32, 4, 2, 'Multiplication par nombres à 3 chiffres', 'CE4-MATHS-OBJ-02'),
(33, 4, 3, 'Division par nombres à 2 chiffres', 'CE4-MATHS-OBJ-03'),
(34, 4, 4, 'Fractions : addition et comparaison', 'CE4-MATHS-OBJ-04'),
(35, 4, 5, 'Nombres décimaux (jusqu''aux dixièmes)', 'CE4-MATHS-OBJ-05'),
(36, 4, 6, 'Mesures de masse (kg, g)', 'CE4-MATHS-OBJ-06'),
(37, 4, 7, 'Aire et périmètre de figures complexes', 'CE4-MATHS-OBJ-07'),
(38, 4, 8, 'Symétrie axiale', 'CE4-MATHS-OBJ-08'),
(39, 4, 9, 'Proportionnalité simple', 'CE4-MATHS-OBJ-09'),
(40, 4, 10, 'Problèmes multi-étapes', 'CE4-MATHS-OBJ-10');

-- Questions CE4
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Objectif 31
(31, 'Écris en chiffres : quarante-cinq mille trois cent', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '4530', '45300', '453000', '45030', 'Quarante-cinq mille trois cent = 45 300', 1.0),
(31, 'Dans 78 456, quelle est la valeur du chiffre 8 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '8', '80', '800', '8000', 'Le 8 est aux milliers, donc 8000', 1.0),
(31, 'Décompose 56 789 en milliers, centaines, dizaines, unités', 'SHORT_ANSWER', 'DIFFICILE', 3, '56000+700+80+9', NULL, NULL, NULL, NULL, '56789 = 56000 + 700 + 80 + 9', 1.0),
-- Objectif 32
(32, 'Calcule : 125 × 24 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '2500', '2800', '3000', '3200', '125 × 24 = 3000', 1.0),
(32, 'Calcule : 234 × 125 = ?', 'SHORT_ANSWER', 'MOYENNE', 2, '29250', NULL, NULL, NULL, NULL, '234 × 125 = 29 250', 1.0),
(32, 'Un carton contient 125 bouteilles. Combien dans 48 cartons ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6000', NULL, NULL, NULL, NULL, '125 × 48 = 6000 bouteilles', 1.0),
-- Objectif 33
(33, 'Calcule : 156 ÷ 12 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '12', '13', '14', '15', '156 ÷ 12 = 13', 1.0),
(33, 'Calcule : 525 ÷ 15 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '25', '30', '35', '40', '525 ÷ 15 = 35', 1.0),
(33, 'On partage 864 bonbons en paquets de 24. Combien de paquets ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '36', NULL, NULL, NULL, NULL, '864 ÷ 24 = 36 paquets', 1.0),
-- Objectif 34
(34, 'Calcule : 1/4 + 1/4 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1/8', '1/2', '2/4', '1/4', '1/4 + 1/4 = 2/4 = 1/2', 1.0),
(34, 'Compare : 2/3 ... 3/4 (>, <, =)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '>', '<', '=', 'Impossible', '2/3 ≈ 0.67 et 3/4 = 0.75, donc 2/3 < 3/4', 1.0),
(34, 'Calcule : 3/5 + 1/5 = ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4/5', NULL, NULL, NULL, NULL, 'Même dénominateur : 3/5 + 1/5 = 4/5', 1.0),
-- Objectif 35
(35, 'Quelle est la valeur de 3,5 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '3 et 50 centièmes', '3 et 5 dixièmes', '35 dixièmes', '350 centièmes', '3,5 = 3 unités et 5 dixièmes', 1.0),
(35, 'Range du plus petit au plus grand : 4,8  4,3  4,75', 'SHORT_ANSWER', 'MOYENNE', 2, '4,3  4,75  4,8', NULL, NULL, NULL, NULL, 'On compare les dixièmes puis centièmes', 1.0),
(35, 'Calcule : 2,5 + 3,75 = ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6,25', NULL, NULL, NULL, NULL, '2,50 + 3,75 = 6,25', 1.0),
-- Objectif 36
(36, 'Combien de grammes dans 1 kilogramme ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '10', '100', '500', '1000', '1 kg = 1000 g', 1.0),
(36, 'Convertis 3 kg 450 g en grammes', 'SHORT_ANSWER', 'MOYENNE', 2, '3450', NULL, NULL, NULL, NULL, '3 kg = 3000 g, donc 3000 + 450 = 3450 g', 1.0),
(36, 'Un sac pèse 5,2 kg et un autre 3750 g. Différence en grammes ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1450', NULL, NULL, NULL, NULL, '5,2kg = 5200g, diff = 5200 - 3750 = 1450g', 1.0),
-- Objectif 37
(37, 'Périmètre d''un rectangle 12cm × 7cm ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '19 cm', '34 cm', '38 cm', '84 cm', 'P = 2×(12+7) = 2×19 = 38 cm', 1.0),
(37, 'Aire d''un carré de côté 9 cm ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '36 cm²', '72 cm²', '81 cm²', '90 cm²', 'Aire = côté × côté = 9 × 9 = 81 cm²', 1.0),
(37, 'Rectangle aire=48 cm², longueur=8cm. Quelle largeur ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6', NULL, NULL, NULL, NULL, 'Aire = L×l, donc l = 48÷8 = 6 cm', 1.0),
-- Objectif 38
(38, 'Une figure symétrique par rapport à un axe a combien d''axes ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Au moins 1', '0', 'Toujours 2', 'Toujours 4', 'Une figure symétrique a au moins 1 axe de symétrie', 1.0),
(38, 'Combien d''axes de symétrie a un carré ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '1', '2', '3', '4', 'Un carré a 4 axes de symétrie', 1.0),
(38, 'Un triangle isocèle a combien d''axes de symétrie ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1', NULL, NULL, NULL, NULL, 'Un triangle isocèle a 1 axe de symétrie', 1.0),
-- Objectif 39
(39, '3 cahiers coûtent 15 DH. Combien coûte 1 cahier ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '5 DH', '4 DH', '6 DH', '12 DH', '15 ÷ 3 = 5 DH par cahier', 1.0),
(39, 'Si 4 stylos coûtent 20 DH, combien coûtent 7 stylos ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '25 DH', '30 DH', '35 DH', '40 DH', '1 stylo = 5 DH, donc 7 × 5 = 35 DH', 1.0),
(39, '5 kg de pommes coûtent 40 DH. Prix de 8 kg ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '64', NULL, NULL, NULL, NULL, '1 kg = 8 DH, donc 8 × 8 = 64 DH', 1.0),
-- Objectif 40
(40, 'Ahmed a 50 DH. Il achète 3 livres à 12 DH. Combien reste ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '26 DH', '14 DH', '38 DH', '62 DH', '50 - (3×12) = 50 - 36 = 14 DH', 1.0),
(40, 'Une classe de 28 élèves. Groupes de 4. Combien de groupes ? Reste ?', 'SHORT_ANSWER', 'MOYENNE', 2, '7 groupes', NULL, NULL, NULL, NULL, '28 ÷ 4 = 7 groupes complets', 1.0),
(40, 'Bus 48 places, 5 DH/place. 35 billets vendus. Recette et places vides ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '175 DH, 13 places', NULL, NULL, NULL, NULL, 'Recette: 35×5=175 DH, Vides: 48-35=13', 1.0);

-- ============================================================================
-- CE5 MATHÉMATIQUES - Objectifs (test_id = 5)
-- ============================================================================

INSERT INTO objectives (id, placement_test_id, objective_number, title, code) VALUES
(41, 5, 1, 'Grands nombres (millions)', 'CE5-MATHS-OBJ-01'),
(42, 5, 2, 'Opérations avec nombres décimaux', 'CE5-MATHS-OBJ-02'),
(43, 5, 3, 'Fractions : opérations avancées', 'CE5-MATHS-OBJ-03'),
(44, 5, 4, 'Pourcentages simples', 'CE5-MATHS-OBJ-04'),
(45, 5, 5, 'Mesures composées et conversions', 'CE5-MATHS-OBJ-05'),
(46, 5, 6, 'Volumes et capacités', 'CE5-MATHS-OBJ-06'),
(47, 5, 7, 'Cercle : périmètre et aire', 'CE5-MATHS-OBJ-07'),
(48, 5, 8, 'Solides : reconnaissance et propriétés', 'CE5-MATHS-OBJ-08'),
(49, 5, 9, 'Proportionnalité avancée', 'CE5-MATHS-OBJ-09'),
(50, 5, 10, 'Problèmes complexes', 'CE5-MATHS-OBJ-10');

-- Questions CE5
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Objectif 41
(41, 'Écris en chiffres : deux millions trois cent mille', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '230000', '2300000', '23000000', '2030000', 'Deux millions trois cent mille = 2 300 000', 1.0),
(41, 'Combien de milliers dans 5 millions ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '500', '5000', '50000', '5000', '5 millions = 5000 milliers', 1.0),
(41, 'Range : 2450000, 2540000, 2045000', 'SHORT_ANSWER', 'DIFFICILE', 3, '2045000, 2450000, 2540000', NULL, NULL, NULL, NULL, 'Compare millions, puis centaines de milliers', 1.0),
-- Objectif 42
(42, 'Calcule : 12,5 + 7,8 = ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '19,3', '20,0', '20,3', '19,13', '12,5 + 7,8 = 20,3', 1.0),
(42, 'Calcule : 15,4 - 8,75 = ?', 'SHORT_ANSWER', 'MOYENNE', 2, '6,65', NULL, NULL, NULL, NULL, '15,40 - 8,75 = 6,65', 1.0),
(42, 'Calcule : 3,5 × 4 = ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '14', NULL, NULL, NULL, NULL, '3,5 × 4 = 14,0', 1.0),
-- Objectif 43
(43, 'Simplifie la fraction 4/8', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '2/4', '1/2', '4/16', '8/4', '4/8 = 1/2 (divise par 4)', 1.0),
(43, 'Calcule : 2/5 + 1/5 = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '3/10', '2/10', '3/5', '1/5', 'Même dénominateur : 2/5 + 1/5 = 3/5', 1.0),
(43, 'Calcule : 3/4 - 1/2 = ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '1/4', NULL, NULL, NULL, NULL, '3/4 - 2/4 = 1/4', 1.0),
-- Objectif 44
(44, 'Combien font 50% de 100 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '50', '25', '75', '100', '50% = 50/100 = 1/2, donc 50% de 100 = 50', 1.0),
(44, 'Combien font 25% de 80 ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '10', '20', '30', '40', '25% = 1/4, donc 25% de 80 = 20', 1.0),
(44, 'Un article de 120 DH a 10% de réduction. Nouveau prix ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '108', NULL, NULL, NULL, NULL, '10% de 120 = 12, prix = 120 - 12 = 108 DH', 1.0),
-- Objectif 45
(45, 'Convertis 2h 30min en minutes', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '130', '140', '150', '160', '2h = 120 min, donc 120 + 30 = 150 min', 1.0),
(45, 'Convertis 3,5 km en mètres', 'SHORT_ANSWER', 'MOYENNE', 2, '3500', NULL, NULL, NULL, NULL, '1 km = 1000 m, donc 3,5 × 1000 = 3500 m', 1.0),
(45, 'Distance : 2 km 450 m + 1 km 750 m = ? (en m)', 'SHORT_ANSWER', 'DIFFICILE', 3, '4200', NULL, NULL, NULL, NULL, '2450 + 1750 = 4200 m', 1.0),
-- Objectif 46
(46, 'Volume d''un cube de côté 3 cm ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '9 cm³', '18 cm³', '27 cm³', '36 cm³', 'Volume = côté³ = 3 × 3 × 3 = 27 cm³', 1.0),
(46, 'Combien de litres dans 1 m³ ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '10', '100', '500', '1000', '1 m³ = 1000 litres', 1.0),
(46, 'Volume pavé : L=5cm, l=3cm, h=4cm ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '60', NULL, NULL, NULL, NULL, 'Volume = L × l × h = 5 × 3 × 4 = 60 cm³', 1.0),
-- Objectif 47
(47, 'Formule du périmètre d''un cercle ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'P = 2πr', 'P = πr²', 'P = 2r', 'P = πd', 'Périmètre cercle = 2 × π × rayon', 1.0),
(47, 'Périmètre cercle rayon 5 cm (π≈3,14) ?', 'SHORT_ANSWER', 'MOYENNE', 2, '31,4', NULL, NULL, NULL, NULL, 'P = 2 × 3,14 × 5 = 31,4 cm', 1.0),
(47, 'Aire cercle rayon 4 cm (π≈3,14) ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '50,24', NULL, NULL, NULL, NULL, 'A = π × r² = 3,14 × 16 = 50,24 cm²', 1.0),
-- Objectif 48
(48, 'Combien de faces a un cube ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '4', '5', '6', '8', 'Un cube a 6 faces carrées', 1.0),
(48, 'Quelle forme a une pyramide à base carrée ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '4 faces', '5 faces', '6 faces', '8 faces', 'Pyramide carrée : 1 base + 4 faces = 5 faces', 1.0),
(48, 'Combien d''arêtes a un pavé droit ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '12', NULL, NULL, NULL, NULL, 'Un pavé droit a 12 arêtes', 1.0),
-- Objectif 49
(49, 'Une voiture roule à 60 km/h. Distance en 3h ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '60 km', '120 km', '150 km', '180 km', 'Distance = vitesse × temps = 60 × 3 = 180 km', 1.0),
(49, 'Échelle 1/100. 5 cm sur plan = ? en réalité', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', '5 m', '50 cm', '500 cm', '5 km', '1/100 : 5 cm × 100 = 500 cm = 5 m', 1.0),
(49, '3 ouvriers font un travail en 8h. Combien pour 6 ouvriers ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '4', NULL, NULL, NULL, NULL, 'Proportionnalité inverse : 6 ouvriers = 8÷2 = 4h', 1.0),
-- Objectif 50
(50, 'Train part 8h35, arrive 11h20. Durée trajet ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '2h 45min', '2h 55min', '2h 45min', '3h 15min', 'De 8h35 à 11h20 = 2h 45min', 1.0),
(50, 'Classe 32 élèves, 3/8 sont filles. Combien de filles ?', 'SHORT_ANSWER', 'MOYENNE', 2, '12', NULL, NULL, NULL, NULL, '32 × 3/8 = 96/8 = 12 filles', 1.0),
(50, 'Prix TTC=135 DH (TVA 20%). Quel était le prix HT ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '112.5', NULL, NULL, NULL, NULL, 'Prix HT = 135 ÷ 1,20 = 112,50 DH', 1.0);

-- ============================================================================
-- CE6 MATHÉMATIQUES - Objectifs (test_id = 6)
-- ============================================================================

INSERT INTO objectives (id, placement_test_id, objective_number, title, code) VALUES
(51, 6, 1, 'Numération avancée', 'CE6-MATHS-OBJ-01'),
(52, 6, 2, 'Opérations complexes', 'CE6-MATHS-OBJ-02'),
(53, 6, 3, 'Fractions décimales', 'CE6-MATHS-OBJ-03'),
(54, 6, 4, 'Pourcentages et applications', 'CE6-MATHS-OBJ-04'),
(55, 6, 5, 'Géométrie analytique', 'CE6-MATHS-OBJ-05'),
(56, 6, 6, 'Aires et volumes complexes', 'CE6-MATHS-OBJ-06'),
(57, 6, 7, 'Statistiques et moyennes', 'CE6-MATHS-OBJ-07'),
(58, 6, 8, 'Vitesse et mouvement', 'CE6-MATHS-OBJ-08'),
(59, 6, 9, 'Proportionnalité complexe', 'CE6-MATHS-OBJ-09'),
(60, 6, 10, 'Raisonnement mathématique', 'CE6-MATHS-OBJ-10');

-- Questions CE6
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Objectif 51
(51, 'Écris en lettres : 5 678 901', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Cinq millions...', 'Cinq millions six cent soixante-dix-huit mille neuf cent un', 'Cinquante-six millions...', 'Cinq cent mille...', 'Cinq millions six cent soixante-dix-huit mille neuf cent un', 1.0),
(51, 'Puissance : 10³ = ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '30', '300', '1000', '10000', '10³ = 10 × 10 × 10 = 1000', 1.0),
(51, 'Notation scientifique de 4500', 'SHORT_ANSWER', 'DIFFICILE', 3, '4,5 × 10³', NULL, NULL, NULL, NULL, '4500 = 4,5 × 1000 = 4,5 × 10³', 1.0),
-- Objectif 52
(52, 'Calcule : 234 × 567 = ?', 'SHORT_ANSWER', 'FACILE', 1, '132678', NULL, NULL, NULL, NULL, '234 × 567 = 132 678', 1.0),
(52, 'Calcule : 25,4 × 3,2 = ?', 'SHORT_ANSWER', 'MOYENNE', 2, '81,28', NULL, NULL, NULL, NULL, '25,4 × 3,2 = 81,28', 1.0),
(52, 'Calcule : (45 + 35) × (12 - 7) = ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '400', NULL, NULL, NULL, NULL, '(45+35) × (12-7) = 80 × 5 = 400', 1.0),
-- Objectif 53
(53, 'Convertis 3/4 en décimal', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '0,25', '0,5', '0,75', '0,34', '3/4 = 3 ÷ 4 = 0,75', 1.0),
(53, 'Convertis 0,6 en fraction', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '6/100', '3/5', '6/10', '1/6', '0,6 = 6/10 = 3/5', 1.0),
(53, 'Compare et range : 0,7  3/4  0,8', 'SHORT_ANSWER', 'DIFFICILE', 3, '0,7  3/4  0,8', NULL, NULL, NULL, NULL, '0,7 < 0,75 < 0,8', 1.0),
-- Objectif 54
(54, 'Calcule 15% de 200', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '30', '25', '35', '40', '15% de 200 = 0,15 × 200 = 30', 1.0),
(54, 'Prix 80 DH, augmentation 25%. Nouveau prix ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', '85', '90', '95', '100', '25% de 80 = 20, nouveau = 80 + 20 = 100 DH', 1.0),
(54, 'Note 15/20. Quel pourcentage ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '75', NULL, NULL, NULL, NULL, '15/20 = 0,75 = 75%', 1.0),
-- Objectif 55
(55, 'Coordonnées d''un point : (3, 5). Quelle est l''abscisse ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', '3', '5', '8', '2', 'Dans (x, y), l''abscisse est x = 3', 1.0),
(55, 'Distance entre (0,0) et (3,4) ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '3', '4', '5', '7', 'Distance = √(3²+4²) = √25 = 5', 1.0),
(55, 'Milieu du segment A(2,4) et B(6,8) ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '(4, 6)', NULL, NULL, NULL, NULL, 'Milieu = ((2+6)/2, (4+8)/2) = (4, 6)', 1.0),
-- Objectif 56
(56, 'Aire triangle base 8 cm, hauteur 5 cm ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '13 cm²', '20 cm²', '40 cm²', '80 cm²', 'Aire = (base × hauteur) / 2 = (8×5)/2 = 20 cm²', 1.0),
(56, 'Volume cylindre rayon 3 cm, hauteur 10 cm (π≈3,14) ?', 'SHORT_ANSWER', 'MOYENNE', 2, '282,6', NULL, NULL, NULL, NULL, 'V = π × r² × h = 3,14 × 9 × 10 = 282,6 cm³', 1.0),
(56, 'Aire totale d''un cube d''arête 5 cm ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '150', NULL, NULL, NULL, NULL, 'Aire = 6 × côté² = 6 × 25 = 150 cm²', 1.0),
-- Objectif 57
(57, 'Moyenne de : 12, 15, 18, 20 ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '15', '16', '16,25', '17', 'Moyenne = (12+15+18+20)/4 = 65/4 = 16,25', 1.0),
(57, 'Notes : 8, 12, 14, 10, 16. Médiane ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '10', '12', '14', '11', 'Ordre : 8,10,12,14,16. Médiane = valeur centrale = 12', 1.0),
(57, 'Données : 5, 8, 8, 12, 15. Mode et étendue ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Mode=8, Étendue=10', NULL, NULL, NULL, NULL, 'Mode = valeur la plus fréquente = 8, Étendue = 15-5 = 10', 1.0),
-- Objectif 58
(58, 'Vitesse = Distance / Temps. 120 km en 2h, vitesse ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '50 km/h', '60 km/h', '70 km/h', '80 km/h', 'V = 120 / 2 = 60 km/h', 1.0),
(58, 'Train roule à 90 km/h pendant 2h30. Distance ?', 'SHORT_ANSWER', 'MOYENNE', 2, '225', NULL, NULL, NULL, NULL, 'D = 90 × 2,5 = 225 km', 1.0),
(58, 'Voiture parcourt 180 km à 60 km/h. Durée en heures ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '3', NULL, NULL, NULL, NULL, 'Temps = Distance / Vitesse = 180 / 60 = 3h', 1.0),
-- Objectif 59
(59, 'Recette pour 4 : 200g farine. Pour 6 personnes ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '250g', '280g', '300g', '320g', 'Proportion : (6/4) × 200 = 1,5 × 200 = 300g', 1.0),
(59, 'Carte échelle 1:50000. 3 cm = ? km réels', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', '1 km', '1,5 km', '2 km', '2,5 km', '3 cm × 50000 = 150000 cm = 1,5 km', 1.0),
(59, '5 machines produisent 100 pièces en 4h. 8 machines en combien de temps ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '2,5', NULL, NULL, NULL, NULL, 'Inverse : (5×4)/8 = 20/8 = 2,5h', 1.0),
-- Objectif 60
(60, 'Logique : 2, 4, 8, 16, ... Prochain nombre ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '20', '24', '28', '32', 'Suite géométrique ×2 : 16 × 2 = 32', 1.0),
(60, 'Si A>B et B>C, alors ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'A>C', 'A<C', 'A=C', 'On ne sait pas', 'Transitivité : A > B > C donc A > C', 1.0),
(60, 'Nombre pensé × 3 + 5 = 23. Quel nombre ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '6', NULL, NULL, NULL, NULL, 'x×3 + 5 = 23, x×3 = 18, x = 6', 1.0);

-- Mettre à jour la séquence
SELECT setval('objectives_id_seq', 60);

-- Vérification finale
SELECT 
    SUBSTRING(p.level || ' ' || SUBSTRING(p.subject FROM 1 FOR 5), 1, 15) as niveau_matiere,
    COUNT(DISTINCT o.id) as objectifs,
    COUNT(q.id) as questions
FROM placement_tests p
LEFT JOIN objectives o ON p.id = o.placement_test_id
LEFT JOIN questions q ON o.id = q.objective_id
WHERE p.subject = 'Mathématiques'
GROUP BY p.id, p.level, p.subject
ORDER BY p.level;

SELECT '✅ IMPORT COMPLET : CE1 à CE6 Mathématiques' as status;
SELECT '   - 60 objectifs (6 niveaux × 10 objectifs)' as details1;
SELECT '   - 180 questions (60 objectifs × 3 questions)' as details2;

