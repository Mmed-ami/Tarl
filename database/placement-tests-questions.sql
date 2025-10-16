-- Insertion des questions détaillées pour les tests de positionnement en mathématiques
-- Conforme au cahier des charges TARL

-- Questions pour le niveau Pré-bases (test_id = 1)
-- Objectif 1: Reconnaître et lire les chiffres de 1 à 9
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(1, 1, 1, 'Quel est ce chiffre ? 5', 'multiple_choice', '["3", "5", "7", "9"]', '5', 'Le chiffre 5 est représenté par le symbole "5"', 'easy', 30, 1.00),
(1, 1, 2, 'Combien y a-t-il de cercles ? ⭕⭕⭕⭕', 'multiple_choice', '["2", "3", "4", "5"]', '4', 'Il y a 4 cercles représentés', 'easy', 30, 1.00),
(1, 1, 3, 'Quel chiffre vient après 6 ?', 'multiple_choice', '["5", "6", "7", "8"]', '7', 'Après 6 vient 7 dans la suite des nombres', 'easy', 30, 1.00);

-- Objectif 2: Compter et comparer de petites quantités (≤ 10)
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(1, 2, 1, 'Compte les étoiles : ⭐⭐⭐⭐⭐', 'multiple_choice', '["3", "4", "5", "6"]', '5', 'Il y a 5 étoiles à compter', 'easy', 30, 1.00),
(1, 2, 2, 'Qui a le plus ? Ahmed a 3 bonbons, Fatima a 7 bonbons', 'multiple_choice', '["Ahmed", "Fatima", "Ils ont pareil", "Je ne sais pas"]', 'Fatima', 'Fatima a 7 bonbons, Ahmed en a 3. 7 > 3', 'easy', 45, 1.00),
(1, 2, 3, 'Combien font 2 + 3 ?', 'multiple_choice', '["4", "5", "6", "7"]', '5', '2 + 3 = 5', 'easy', 30, 1.00);

-- Objectif 3: Résoudre des additions et soustractions simples
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(1, 3, 1, 'Combien font 4 + 3 ?', 'multiple_choice', '["6", "7", "8", "9"]', '7', '4 + 3 = 7', 'easy', 30, 1.00),
(1, 3, 2, 'Combien font 8 - 2 ?', 'multiple_choice', '["5", "6", "7", "8"]', '6', '8 - 2 = 6', 'easy', 30, 1.00);

-- Questions pour le niveau Débutant (test_id = 2)
-- Objectif 1: Lire correctement des nombres à deux chiffres
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(2, 4, 1, 'Comment lit-on le nombre 25 ?', 'multiple_choice', '["vingt-cinq", "deux-cinq", "vingt cinq", "deux cinq"]', 'vingt-cinq', 'Le nombre 25 se lit "vingt-cinq"', 'easy', 30, 1.00),
(2, 4, 2, 'Quel nombre correspond à "soixante-trois" ?', 'multiple_choice', '["63", "36", "53", "73"]', '63', '"Soixante-trois" s''écrit 63', 'easy', 30, 1.00);

-- Objectif 2: Effectuer des additions simples
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(2, 5, 1, 'Combien font 15 + 12 ?', 'multiple_choice', '["25", "26", "27", "28"]', '27', '15 + 12 = 27', 'medium', 45, 1.00),
(2, 5, 2, 'Combien font 23 + 14 ?', 'multiple_choice', '["35", "36", "37", "38"]', '37', '23 + 14 = 37', 'medium', 45, 1.00),
(2, 5, 3, 'Combien font 9 + 4 ?', 'multiple_choice', '["12", "13", "14", "15"]', '13', '9 + 4 = 13', 'medium', 45, 1.00);

-- Objectif 3: Effectuer des soustractions simples
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(2, 6, 1, 'Combien font 18 - 7 ?', 'multiple_choice', '["10", "11", "12", "13"]', '11', '18 - 7 = 11', 'medium', 45, 1.00),
(2, 6, 2, 'Combien font 25 - 13 ?', 'multiple_choice', '["11", "12", "13", "14"]', '12', '25 - 13 = 12', 'medium', 45, 1.00),
(2, 6, 3, 'Combien font 12 - 7 ?', 'multiple_choice', '["4", "5", "6", "7"]', '5', '12 - 7 = 5', 'medium', 45, 1.00);

-- Objectif 4: Répondre à des multiplications élémentaires
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(2, 7, 1, 'Combien font 3 × 4 ?', 'multiple_choice', '["10", "11", "12", "13"]', '12', '3 × 4 = 12', 'medium', 45, 1.00),
(2, 7, 2, 'Combien font 5 × 2 ?', 'multiple_choice', '["8", "9", "10", "11"]', '10', '5 × 2 = 10', 'medium', 45, 1.00);

-- Questions pour le niveau Intermédiaire (test_id = 3)
-- Objectif 1: Effectuer des additions avec retenue
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(3, 8, 1, 'Combien font 47 + 38 ?', 'multiple_choice', '["75", "85", "95", "105"]', '85', '47 + 38 = 85 (avec retenue)', 'medium', 60, 1.00),
(3, 8, 2, 'Combien font 156 + 89 ?', 'multiple_choice', '["235", "245", "255", "265"]', '245', '156 + 89 = 245 (avec retenue)', 'medium', 60, 1.00),
(3, 8, 3, 'Combien font 234 + 167 ?', 'multiple_choice', '["391", "401", "411", "421"]', '401', '234 + 167 = 401 (avec retenue)', 'medium', 60, 1.00);

-- Objectif 2: Effectuer des soustractions avec retenue
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(3, 9, 1, 'Combien font 52 - 27 ?', 'multiple_choice', '["23", "24", "25", "26"]', '25', '52 - 27 = 25 (avec retenue)', 'medium', 60, 1.00),
(3, 9, 2, 'Combien font 143 - 68 ?', 'multiple_choice', '["65", "75", "85", "95"]', '75', '143 - 68 = 75 (avec retenue)', 'medium', 60, 1.00),
(3, 9, 3, 'Combien font 201 - 87 ?', 'multiple_choice', '["104", "114", "124", "134"]', '114', '201 - 87 = 114 (avec retenue)', 'medium', 60, 1.00);

-- Objectif 3: Résoudre des multiplications complètes
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(3, 10, 1, 'Combien font 7 × 8 ?', 'multiple_choice', '["54", "56", "58", "60"]', '56', '7 × 8 = 56', 'medium', 45, 1.00),
(3, 10, 2, 'Combien font 9 × 6 ?', 'multiple_choice', '["52", "54", "56", "58"]', '54', '9 × 6 = 54', 'medium', 45, 1.00),
(3, 10, 3, 'Combien font 12 × 4 ?', 'multiple_choice', '["46", "48", "50", "52"]', '48', '12 × 4 = 48', 'medium', 45, 1.00);

-- Objectif 4: Résoudre des problèmes simples
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(3, 11, 1, 'Ahmed a 15 bonbons. Il en donne 7 à sa sœur. Combien lui reste-t-il ?', 'multiple_choice', '["6", "7", "8", "9"]', '8', '15 - 7 = 8 bonbons restants', 'medium', 60, 1.00),
(3, 11, 2, 'Une classe a 24 élèves. 3 élèves sont absents. Combien d''élèves sont présents ?', 'multiple_choice', '["20", "21", "22", "23"]', '21', '24 - 3 = 21 élèves présents', 'medium', 60, 1.00),
(3, 11, 3, 'Un livre coûte 35 dirhams. Fatima a 50 dirhams. Combien lui restera-t-il ?', 'multiple_choice', '["10", "15", "20", "25"]', '15', '50 - 35 = 15 dirhams restants', 'medium', 60, 1.00);

-- Questions pour le niveau Avancé (test_id = 4)
-- Objectif 1: Lire et écrire des nombres jusqu'à 999 999
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(4, 12, 1, 'Comment lit-on le nombre 45 678 ?', 'multiple_choice', '["quarante-cinq mille six cent soixante-dix-huit", "quarante-cinq mille six cent soixante-huit", "quarante-cinq mille six cent soixante-seize", "quarante-cinq mille six cent soixante-dix"]', 'quarante-cinq mille six cent soixante-dix-huit', '45 678 se lit "quarante-cinq mille six cent soixante-dix-huit"', 'hard', 60, 1.00),
(4, 12, 2, 'Quel nombre correspond à "deux cent mille trois cent quarante-cinq" ?', 'multiple_choice', '["200 345", "203 045", "230 045", "200 435"]', '200 345', '"Deux cent mille trois cent quarante-cinq" s''écrit 200 345', 'hard', 60, 1.00),
(4, 12, 3, 'Dans le nombre 789 123, quel est le chiffre des dizaines de milliers ?', 'multiple_choice', '["7", "8", "9", "1"]', '8', 'Dans 789 123, le chiffre des dizaines de milliers est 8', 'hard', 60, 1.00);

-- Objectif 2: Décomposer des nombres
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(4, 13, 1, 'Comment décompose-t-on 2 456 ?', 'multiple_choice', '["2 000 + 400 + 50 + 6", "2 000 + 450 + 6", "2 400 + 50 + 6", "2 000 + 400 + 56"]', '2 000 + 400 + 50 + 6', '2 456 = 2 000 + 400 + 50 + 6', 'hard', 60, 1.00),
(4, 13, 2, 'Combien de centaines dans 3 750 ?', 'multiple_choice', '["3", "37", "375", "3 750"]', '37', 'Dans 3 750, il y a 37 centaines (3 750 ÷ 100 = 37,5)', 'hard', 60, 1.00),
(4, 13, 3, 'Quelle est la valeur du chiffre 5 dans 45 678 ?', 'multiple_choice', '["5", "50", "5 000", "50 000"]', '5 000', 'Le chiffre 5 dans 45 678 vaut 5 000 (position des milliers)', 'hard', 60, 1.00);

-- Objectif 3: Maîtriser les quatre opérations
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(4, 14, 1, 'Combien font 456 × 23 ?', 'multiple_choice', '["10 488", "10 498", "10 508", "10 518"]', '10 488', '456 × 23 = 10 488', 'hard', 90, 1.00),
(4, 14, 2, 'Combien font 1 234 ÷ 6 ? (avec reste)', 'multiple_choice', '["205 reste 4", "204 reste 4", "205 reste 3", "204 reste 3"]', '205 reste 4', '1 234 ÷ 6 = 205 reste 4', 'hard', 90, 1.00),
(4, 14, 3, 'Combien font 789 - 456 ?', 'multiple_choice', '["323", "333", "343", "353"]', '333', '789 - 456 = 333', 'hard', 60, 1.00);

-- Objectif 4: Lire et interpréter des fractions simples
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(4, 15, 1, 'Que représente la fraction 1/2 ?', 'multiple_choice', '["la moitié", "le tiers", "le quart", "le double"]', 'la moitié', '1/2 représente la moitié d''un tout', 'hard', 60, 1.00),
(4, 15, 2, 'Si on partage 12 bonbons en 4 parts égales, combien y a-t-il de bonbons par part ?', 'multiple_choice', '["2", "3", "4", "6"]', '3', '12 ÷ 4 = 3 bonbons par part', 'hard', 60, 1.00),
(4, 15, 3, 'Quelle fraction représente 3 parts sur 8 ?', 'multiple_choice', '["3/8", "8/3", "3/11", "8/11"]', '3/8', '3 parts sur 8 s''écrit 3/8', 'hard', 60, 1.00);

-- Objectif 5: Effectuer des opérations avec des fractions
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(4, 16, 1, 'Combien font 1/4 + 1/4 ?', 'multiple_choice', '["1/8", "1/4", "1/2", "2/4"]', '1/2', '1/4 + 1/4 = 2/4 = 1/2', 'hard', 60, 1.00),
(4, 16, 2, 'Quelle est la plus grande : 1/3 ou 1/2 ?', 'multiple_choice', '["1/3", "1/2", "elles sont égales", "je ne sais pas"]', '1/2', '1/2 est plus grand que 1/3', 'hard', 60, 1.00),
(4, 16, 3, 'Combien font 1/2 + 1/3 ?', 'multiple_choice', '["2/5", "3/5", "4/5", "5/6"]', '5/6', '1/2 + 1/3 = 3/6 + 2/6 = 5/6', 'hard', 90, 1.00);

-- Questions pour le niveau Excellent (test_id = 5)
-- Objectif 1: Résoudre des problèmes complexes
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(5, 17, 1, 'Un magasin vend des cahiers à 12 dirhams chacun. Ahmed achète 5 cahiers et paie avec un billet de 100 dirhams. Combien lui rend-on ?', 'multiple_choice', '["35", "40", "45", "50"]', '40', '5 × 12 = 60 dirhams. 100 - 60 = 40 dirhams de monnaie', 'hard', 90, 1.00),
(5, 17, 2, 'Une école a 240 élèves. 3/8 des élèves sont en CE3. Combien d''élèves sont en CE3 ?', 'multiple_choice', '["80", "90", "100", "110"]', '90', '240 × 3/8 = 240 × 3 ÷ 8 = 90 élèves', 'hard', 90, 1.00),
(5, 17, 3, 'Un rectangle a une longueur de 15 cm et une largeur de 8 cm. Quelle est son aire ?', 'multiple_choice', '["100 cm²", "110 cm²", "120 cm²", "130 cm²"]', '120 cm²', 'Aire = longueur × largeur = 15 × 8 = 120 cm²', 'hard', 90, 1.00),
(5, 17, 4, 'Un train part à 14h30 et arrive à 17h45. Combien de temps dure le voyage ?', 'multiple_choice', '["3h15", "3h30", "3h45", "4h15"]', '3h15', 'De 14h30 à 17h45 = 3 heures et 15 minutes', 'hard', 90, 1.00);

-- Objectif 2: Résoudre des problèmes avec fractions
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(5, 18, 1, 'Fatima a 24 bonbons. Elle en donne 1/3 à sa sœur et 1/4 à son frère. Combien lui reste-t-il ?', 'multiple_choice', '["10", "12", "14", "16"]', '10', '1/3 de 24 = 8, 1/4 de 24 = 6. 24 - 8 - 6 = 10 bonbons', 'hard', 90, 1.00),
(5, 18, 2, 'Une recette demande 2/3 de tasse de farine. Si on double la recette, combien de farine faut-il ?', 'multiple_choice', '["1 tasse", "1 1/3 tasse", "1 2/3 tasse", "2 tasses"]', '1 1/3 tasse', '2/3 × 2 = 4/3 = 1 1/3 tasse', 'hard', 90, 1.00),
(5, 18, 3, 'Un terrain est partagé en 3 parts égales. Ahmed reçoit 1/3, Fatima 1/4. Quelle fraction reste-t-il ?', 'multiple_choice', '["1/12", "5/12", "7/12", "11/12"]', '5/12', '1 - 1/3 - 1/4 = 12/12 - 4/12 - 3/12 = 5/12', 'hard', 90, 1.00);

-- Objectif 3: Applications concrètes élaborées
INSERT INTO placement_test_questions (test_id, objective_id, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, time_limit_seconds, points) VALUES
(5, 19, 1, 'Un budget familial est de 3000 dirhams. 40% pour la nourriture, 25% pour le logement, 15% pour les transports. Combien reste-t-il ?', 'multiple_choice', '["400", "500", "600", "700"]', '600', '40% + 25% + 15% = 80%. 20% restant = 3000 × 0.20 = 600 dirhams', 'hard', 90, 1.00),
(5, 19, 2, 'Une piscine rectangulaire fait 25m de long et 12m de large. Quelle est sa surface en m² ?', 'multiple_choice', '["300 m²", "350 m²", "400 m²", "450 m²"]', '300 m²', 'Surface = 25 × 12 = 300 m²', 'hard', 90, 1.00),
(5, 19, 3, 'Un projet prend 6 jours. Ahmed a fait 2/3 du travail. Combien de jours lui reste-t-il ?', 'multiple_choice', '["1 jour", "2 jours", "3 jours", "4 jours"]', '2 jours', '2/3 de 6 = 4 jours faits. 6 - 4 = 2 jours restants', 'hard', 90, 1.00);
