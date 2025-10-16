\c tarl_assessments;

-- OBJECTIF 1: Calcul avance (Questions 1-5)
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, points) VALUES (1, 1, 1, 'Calcule : 3/4 / 2/3 = ?', 'MULTIPLE_CHOICE', '["9/8", "6/12", "1/2", "5/7"]'::jsonb, '9/8', '(3/4)x(3/2) = 9/8', 'hard', 3.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 1, 2, 'Calcule : 5^2 + 3^2 = ?', 'FILL_BLANK', '34', '25 + 9 = 34', 'medium', 2.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 1, 3, 'Calcule : racine(144) - racine(81) = ?', 'FILL_BLANK', '3', '12 - 9 = 3', 'medium', 2.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 1, 4, 'Calcule : 2^3 x 2^2 = ?', 'FILL_BLANK', '32', '8 x 4 = 32', 'hard', 3.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 1, 5, 'Calcule : (3,5 x 4,2) - 5,7 = ?', 'FILL_BLANK', '9', '14,7 - 5,7 = 9', 'hard', 3.0);

-- OBJECTIF 2: Algebre (Questions 6-10)
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 2, 6, 'Resous : 2x - 5 = 13', 'FILL_BLANK', '9', '2x = 18, x = 9', 'medium', 2.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 2, 7, 'Resous : 3(x+2) = 18', 'FILL_BLANK', '4', 'x+2=6, x=4', 'hard', 3.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 2, 8, 'Simplifie : 4x - 2x + 5x = ?', 'FILL_BLANK', '7x', '4x-2x+5x = 7x', 'medium', 2.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 2, 9, 'Si f(x) = 2x + 3, calcule f(5)', 'FILL_BLANK', '13', 'f(5) = 2x5+3 = 13', 'hard', 3.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 2, 10, 'Systeme : x+y=10 et x-y=2. Trouve x', 'FILL_BLANK', '6', 'x=6, y=4', 'hard', 4.0);

-- OBJECTIF 3: Geometrie avancee (Questions 11-15)
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 3, 11, 'Triangle rectangle : cotes 5 et 12. Hypotenuse ?', 'FILL_BLANK', '13', '5^2+12^2=25+144=169, racine(169)=13', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 3, 12, 'Volume cylindre : r=3cm, h=10cm (pi=3,14)', 'FILL_BLANK', '282.6', 'V=pi x r^2 x h = 3,14 x 9 x 10 = 282,6 cm3', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 3, 13, 'Volume pyramide : base=25 m2, hauteur=12m', 'FILL_BLANK', '100', 'V=(25x12)/3=100 m3', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 3, 14, 'Aire trapeze : B=12, b=8, h=5', 'FILL_BLANK', '50', 'A=((12+8)x5)/2=50', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 3, 15, 'Triangle isocele : angles base = 65 degres. Troisieme angle ?', 'FILL_BLANK', '50', '180-(65+65)=50 degres', 'hard', 4.0);

-- OBJECTIF 4: Statistiques (Questions 16-20)
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 4, 16, 'Moyenne ponderee : 12(x2), 15(x3), 18(x1)', 'FILL_BLANK', '14.5', '(12x2+15x3+18x1)/6=14,5', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 4, 17, 'Mediane de : 5, 8, 12, 15, 18, 22', 'FILL_BLANK', '13.5', '(12+15)/2 = 13,5', 'medium', 2.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 4, 18, 'Mode de : 3, 5, 7, 5, 9, 5, 11', 'FILL_BLANK', '5', 'Valeur la plus frequente = 5', 'easy', 2.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, points) VALUES (1, 4, 19, 'Probabilite de 2 piles consecutifs (piece equilibree)', 'MULTIPLE_CHOICE', '["1/2", "1/4", "1/8", "2/3"]'::jsonb, '1/4', '(1/2)x(1/2) = 1/4', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 4, 20, 'Dans une classe de 30 : 18 filles. Pourcentage de filles ?', 'FILL_BLANK', '60', '(18/30)x100 = 60%', 'medium', 3.0);

-- OBJECTIF 5: Resolution complexe (Questions 21-25)
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 5, 21, 'Voiture a 90 km/h pendant 2,5h. Distance ?', 'FILL_BLANK', '225', '90 x 2,5 = 225 km', 'medium', 3.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 5, 22, 'Reservoir 500L vide a 25L/min. Temps total ?', 'FILL_BLANK', '20', '500 / 25 = 20 minutes', 'hard', 4.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 5, 23, 'Rectangle : perimetre=48cm, L=2l. Aire ?', 'FILL_BLANK', '128', 'l=8, L=16, A=128 cm2', 'hard', 5.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 5, 24, 'Investissement 5000 DH a 4%/an. Montant apres 2 ans ?', 'FILL_BLANK', '5400', '5000+(5000x0,04x2)=5400 DH', 'hard', 5.0);
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points) VALUES (1, 5, 25, '6 ouvriers en 8 jours. Combien pour 4 jours ?', 'FILL_BLANK', '12', 'Inversement proportionnel : 12 ouvriers', 'hard', 5.0);

\echo 'Importation terminee!'
\echo 'Total questions inserees: 25'

