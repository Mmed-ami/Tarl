-- Script d'import de toutes les questions TARL
-- Généré automatiquement depuis les fichiers JSON
-- Date: 19 Octobre 2025

\c tarl_assessments

BEGIN;


-- Objectifs pour Test de Positionnement CE1 - Arabe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 1, 'Objectif 1', '', '', 'CE1-ARAB-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 2, 'Objectif 2', '', '', 'CE1-ARAB-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 3, 'Objectif 3', '', '', 'CE1-ARAB-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 4, 'Objectif 4', '', '', 'CE1-ARAB-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 5, 'Objectif 5', '', '', 'CE1-ARAB-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 6, 'Objectif 6', '', '', 'CE1-ARAB-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 7, 'Objectif 7', '', '', 'CE1-ARAB-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 8, 'Objectif 8', '', '', 'CE1-ARAB-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 9, 'Objectif 9', '', '', 'CE1-ARAB-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (13, 10, 'Objectif 10', '', '', 'CE1-ARAB-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE1 - Arabe
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE1 - Francais
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 1, 'Objectif 1', '', '', 'CE1-FRAN-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 2, 'Objectif 2', '', '', 'CE1-FRAN-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 3, 'Objectif 3', '', '', 'CE1-FRAN-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 4, 'Objectif 4', '', '', 'CE1-FRAN-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 5, 'Objectif 5', '', '', 'CE1-FRAN-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 6, 'Objectif 6', '', '', 'CE1-FRAN-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 7, 'Objectif 7', '', '', 'CE1-FRAN-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 8, 'Objectif 8', '', '', 'CE1-FRAN-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 9, 'Objectif 9', '', '', 'CE1-FRAN-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (7, 10, 'Objectif 10', '', '', 'CE1-FRAN-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE1 - Francais
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE1 - Maths
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 1, 'Objectif 1', '', '', 'CE1-MATH-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 2, 'Objectif 2', '', '', 'CE1-MATH-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 3, 'Objectif 3', '', '', 'CE1-MATH-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 4, 'Objectif 4', '', '', 'CE1-MATH-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 5, 'Objectif 5', '', '', 'CE1-MATH-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 6, 'Objectif 6', '', '', 'CE1-MATH-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 7, 'Objectif 7', '', '', 'CE1-MATH-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 8, 'Objectif 8', '', '', 'CE1-MATH-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 9, 'Objectif 9', '', '', 'CE1-MATH-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (1, 10, 'Objectif 10', '', '', 'CE1-MATH-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE1 - Maths
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE1-MATH-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE2 - Arabe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 1, 'Objectif 1', '', '', 'CE2-ARAB-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 2, 'Objectif 2', '', '', 'CE2-ARAB-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 3, 'Objectif 3', '', '', 'CE2-ARAB-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 4, 'Objectif 4', '', '', 'CE2-ARAB-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 5, 'Objectif 5', '', '', 'CE2-ARAB-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 6, 'Objectif 6', '', '', 'CE2-ARAB-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 7, 'Objectif 7', '', '', 'CE2-ARAB-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 8, 'Objectif 8', '', '', 'CE2-ARAB-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 9, 'Objectif 9', '', '', 'CE2-ARAB-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (14, 10, 'Objectif 10', '', '', 'CE2-ARAB-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE2 - Arabe
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE2 - Francais
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 1, 'Objectif 1', '', '', 'CE2-FRAN-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 2, 'Objectif 2', '', '', 'CE2-FRAN-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 3, 'Objectif 3', '', '', 'CE2-FRAN-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 4, 'Objectif 4', '', '', 'CE2-FRAN-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 5, 'Objectif 5', '', '', 'CE2-FRAN-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 6, 'Objectif 6', '', '', 'CE2-FRAN-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 7, 'Objectif 7', '', '', 'CE2-FRAN-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 8, 'Objectif 8', '', '', 'CE2-FRAN-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 9, 'Objectif 9', '', '', 'CE2-FRAN-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (8, 10, 'Objectif 10', '', '', 'CE2-FRAN-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE2 - Francais
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE2 - Maths
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 1, 'Objectif 1', '', '', 'CE2-MATH-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 2, 'Objectif 2', '', '', 'CE2-MATH-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 3, 'Objectif 3', '', '', 'CE2-MATH-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 4, 'Objectif 4', '', '', 'CE2-MATH-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 5, 'Objectif 5', '', '', 'CE2-MATH-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 6, 'Objectif 6', '', '', 'CE2-MATH-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 7, 'Objectif 7', '', '', 'CE2-MATH-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 8, 'Objectif 8', '', '', 'CE2-MATH-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 9, 'Objectif 9', '', '', 'CE2-MATH-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (2, 10, 'Objectif 10', '', '', 'CE2-MATH-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE2 - Maths
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE2-MATH-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE3 - Arabe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 1, 'Objectif 1', '', '', 'CE3-ARAB-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 2, 'Objectif 2', '', '', 'CE3-ARAB-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 3, 'Objectif 3', '', '', 'CE3-ARAB-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 4, 'Objectif 4', '', '', 'CE3-ARAB-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 5, 'Objectif 5', '', '', 'CE3-ARAB-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 6, 'Objectif 6', '', '', 'CE3-ARAB-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 7, 'Objectif 7', '', '', 'CE3-ARAB-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 8, 'Objectif 8', '', '', 'CE3-ARAB-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 9, 'Objectif 9', '', '', 'CE3-ARAB-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (15, 10, 'Objectif 10', '', '', 'CE3-ARAB-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE3 - Arabe
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE3 - Francais
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 1, 'Objectif 1', '', '', 'CE3-FRAN-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 2, 'Objectif 2', '', '', 'CE3-FRAN-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 3, 'Objectif 3', '', '', 'CE3-FRAN-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 4, 'Objectif 4', '', '', 'CE3-FRAN-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 5, 'Objectif 5', '', '', 'CE3-FRAN-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 6, 'Objectif 6', '', '', 'CE3-FRAN-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 7, 'Objectif 7', '', '', 'CE3-FRAN-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 8, 'Objectif 8', '', '', 'CE3-FRAN-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 9, 'Objectif 9', '', '', 'CE3-FRAN-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (9, 10, 'Objectif 10', '', '', 'CE3-FRAN-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE3 - Francais
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE3 - Maths
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 1, 'Objectif 1', '', '', 'CE3-MATH-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 2, 'Objectif 2', '', '', 'CE3-MATH-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 3, 'Objectif 3', '', '', 'CE3-MATH-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 4, 'Objectif 4', '', '', 'CE3-MATH-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 5, 'Objectif 5', '', '', 'CE3-MATH-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 6, 'Objectif 6', '', '', 'CE3-MATH-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 7, 'Objectif 7', '', '', 'CE3-MATH-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 8, 'Objectif 8', '', '', 'CE3-MATH-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 9, 'Objectif 9', '', '', 'CE3-MATH-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (3, 10, 'Objectif 10', '', '', 'CE3-MATH-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE3 - Maths
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE3-MATH-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE4 - Arabe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 1, 'Objectif 1', '', '', 'CE4-ARAB-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 2, 'Objectif 2', '', '', 'CE4-ARAB-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 3, 'Objectif 3', '', '', 'CE4-ARAB-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 4, 'Objectif 4', '', '', 'CE4-ARAB-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 5, 'Objectif 5', '', '', 'CE4-ARAB-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 6, 'Objectif 6', '', '', 'CE4-ARAB-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 7, 'Objectif 7', '', '', 'CE4-ARAB-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 8, 'Objectif 8', '', '', 'CE4-ARAB-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 9, 'Objectif 9', '', '', 'CE4-ARAB-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (16, 10, 'Objectif 10', '', '', 'CE4-ARAB-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE4 - Arabe
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE4 - Francais
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 1, 'Objectif 1', '', '', 'CE4-FRAN-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 2, 'Objectif 2', '', '', 'CE4-FRAN-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 3, 'Objectif 3', '', '', 'CE4-FRAN-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 4, 'Objectif 4', '', '', 'CE4-FRAN-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 5, 'Objectif 5', '', '', 'CE4-FRAN-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 6, 'Objectif 6', '', '', 'CE4-FRAN-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 7, 'Objectif 7', '', '', 'CE4-FRAN-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 8, 'Objectif 8', '', '', 'CE4-FRAN-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 9, 'Objectif 9', '', '', 'CE4-FRAN-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (10, 10, 'Objectif 10', '', '', 'CE4-FRAN-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE4 - Francais
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE4 - Maths
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 1, 'Objectif 1', '', '', 'CE4-MATH-OBJ-01', 'Domaine 1')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 2, 'Objectif 2', '', '', 'CE4-MATH-OBJ-02', 'Domaine 2')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 3, 'Objectif 3', '', '', 'CE4-MATH-OBJ-03', 'Domaine 3')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 4, 'Objectif 4', '', '', 'CE4-MATH-OBJ-04', 'Domaine 4')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 5, 'Objectif 5', '', '', 'CE4-MATH-OBJ-05', 'Domaine 5')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 6, 'Objectif 6', '', '', 'CE4-MATH-OBJ-06', 'Domaine 6')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 7, 'Objectif 7', '', '', 'CE4-MATH-OBJ-07', 'Domaine 7')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 8, 'Objectif 8', '', '', 'CE4-MATH-OBJ-08', 'Domaine 8')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 9, 'Objectif 9', '', '', 'CE4-MATH-OBJ-09', 'Domaine 9')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (4, 10, 'Objectif 10', '', '', 'CE4-MATH-OBJ-10', 'Domaine 10')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE4 - Maths
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 1 - Objectif 1 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_1', 'A', 'B', 'C', 'D',
    'Explication pour la question 1', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 2 - Objectif 1 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_2', 'A', 'B', 'C', 'D',
    'Explication pour la question 2', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 3 - Objectif 1 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_3', NULL, NULL, NULL, NULL,
    'Explication pour la question 3', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 4 - Objectif 2 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_4', 'A', 'B', 'C', 'D',
    'Explication pour la question 4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 5 - Objectif 2 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_5', 'A', 'B', 'C', 'D',
    'Explication pour la question 5', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 6 - Objectif 2 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_6', NULL, NULL, NULL, NULL,
    'Explication pour la question 6', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 7 - Objectif 3 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_7', 'A', 'B', 'C', 'D',
    'Explication pour la question 7', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 8 - Objectif 3 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_8', 'A', 'B', 'C', 'D',
    'Explication pour la question 8', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 9 - Objectif 3 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_9', NULL, NULL, NULL, NULL,
    'Explication pour la question 9', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 10 - Objectif 4 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_10', 'A', 'B', 'C', 'D',
    'Explication pour la question 10', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 11 - Objectif 4 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_11', 'A', 'B', 'C', 'D',
    'Explication pour la question 11', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 12 - Objectif 4 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_12', NULL, NULL, NULL, NULL,
    'Explication pour la question 12', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 13 - Objectif 5 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_13', 'A', 'B', 'C', 'D',
    'Explication pour la question 13', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 14 - Objectif 5 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_14', 'A', 'B', 'C', 'D',
    'Explication pour la question 14', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 15 - Objectif 5 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_15', NULL, NULL, NULL, NULL,
    'Explication pour la question 15', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 16 - Objectif 6 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_16', 'A', 'B', 'C', 'D',
    'Explication pour la question 16', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 17 - Objectif 6 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_17', 'A', 'B', 'C', 'D',
    'Explication pour la question 17', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 18 - Objectif 6 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_18', NULL, NULL, NULL, NULL,
    'Explication pour la question 18', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 19 - Objectif 7 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_19', 'A', 'B', 'C', 'D',
    'Explication pour la question 19', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 20 - Objectif 7 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_20', 'A', 'B', 'C', 'D',
    'Explication pour la question 20', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 21 - Objectif 7 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_21', NULL, NULL, NULL, NULL,
    'Explication pour la question 21', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 22 - Objectif 8 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_22', 'A', 'B', 'C', 'D',
    'Explication pour la question 22', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 23 - Objectif 8 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_23', 'A', 'B', 'C', 'D',
    'Explication pour la question 23', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 24 - Objectif 8 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_24', NULL, NULL, NULL, NULL,
    'Explication pour la question 24', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 25 - Objectif 9 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_25', 'A', 'B', 'C', 'D',
    'Explication pour la question 25', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 26 - Objectif 9 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_26', 'A', 'B', 'C', 'D',
    'Explication pour la question 26', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 27 - Objectif 9 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_27', NULL, NULL, NULL, NULL,
    'Explication pour la question 27', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 28 - Objectif 10 (FACILE)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'reponse_28', 'A', 'B', 'C', 'D',
    'Explication pour la question 28', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 29 - Objectif 10 (MOYENNE)', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'reponse_29', 'A', 'B', 'C', 'D',
    'Explication pour la question 29', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Question 30 - Objectif 10 (DIFFICILE)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'reponse_30', NULL, NULL, NULL, NULL,
    'Explication pour la question 30', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE4-MATH-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE5 - Arabe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 1, 'القراءة الصحيحة', '', '', 'CE5-ARAB-OBJ-01', 'القراءة')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 2, 'الفهم', '', '', 'CE5-ARAB-OBJ-02', 'الفهم')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 3, 'النحو', '', '', 'CE5-ARAB-OBJ-03', 'النحو')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 4, 'الصرف', '', '', 'CE5-ARAB-OBJ-04', 'الصرف')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 5, 'المفردات', '', '', 'CE5-ARAB-OBJ-05', 'المفردات')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 6, 'الإملاء', '', '', 'CE5-ARAB-OBJ-06', 'الإملاء')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 7, 'التعبير', '', '', 'CE5-ARAB-OBJ-07', 'التعبير')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 8, 'الشعر', '', '', 'CE5-ARAB-OBJ-08', 'الشعر')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 9, 'النصوص الدينية', '', '', 'CE5-ARAB-OBJ-09', 'الدين')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (17, 10, 'الثقافة', '', '', 'CE5-ARAB-OBJ-10', 'الثقافة')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE5 - Arabe
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'أي كلمة تبدأ بحرف "س"؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'سمك', 'قلم', 'سمك', 'باب', 'نافذة',
    'سمك يبدأ بالسين', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم حرفا في كلمة "تلميذ" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '5', '4', '5', '6', '7',
    'تلميذ: ت-ل-م-ي-ذ = 5 حروف', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كيف تُقرأ كلمة "الْكِتَابُ" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'الكِتَابُ', 'الكَتَابُ', 'الكِتَابُ', 'الكُتَابُ', 'الكِتَابِ',
    'الكِتَابُ - الكاف مكسورة', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما معنى كلمة "سَرِيع" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'rapide', 'lent', 'rapide', 'grand', 'petit',
    'سريع = rapide', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما عكس كلمة "طَوِيل" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'قَصِير', 'عَرِيض', 'ضَيِّق', 'قَصِير', 'كَبِير',
    'طويل ≠ قصير', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'اقرأ: "يحب محمد الرياضة". ماذا يحب محمد ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'الرياضة', 'القراءة', 'الموسيقى', 'الرياضة', 'الرسم',
    'يحب محمد الرياضة', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'في "يلعب الطفل" ما الفعل؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'يلعب', 'يلعب', 'الطفل', 'في', NULL,
    'الفعل: يلعب', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما الفاعل في "يدرس الطالب الدرس"؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'الطالب', 'يدرس', 'الطالب', 'الدرس', NULL,
    'الفاعل: الطالب', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما المفعول به في "كتب الولد الواجب"؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'الواجب', 'كتب', 'الولد', 'الواجب', NULL,
    'المفعول به: الواجب', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'صرّف "كتب" مع "أنا" في الماضي', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'كَتَبْتُ', 'كَتَبَ', 'كَتَبْتُ', 'أَكْتُبُ', 'كَتَبْنَا',
    'أنا كتبتُ', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'صرّف "ذهب" مع "هي" في الماضي', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'ذَهَبَتْ', 'ذَهَبَ', 'ذَهَبَتْ', 'تَذْهَبُ', 'ذَهَبْتُ',
    'هي ذهبت', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'صرّف "لعب" مع "نحن" في المضارع', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'نَلْعَبُ', 'لَعِبَ', 'يَلْعَبُ', 'نَلْعَبُ', 'تَلْعَبُ',
    'نحن نلعب', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما معنى كلمة "شَجَرَة" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'arbre', 'fleur', 'arbre', 'herbe', 'fruit',
    'شجرة = arbre', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما جمع كلمة "طالِب" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'طُلاّب', 'طالبان', 'طُلاّب', 'طالبون', 'طالبات',
    'طالب → طلاّب', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما مؤنث كلمة "طالِب" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'طالِبَة', 'طالِب', 'طالِبَة', 'طُلاّب', 'طالبات',
    'طالب → طالبة', '', 2.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كيف تُكتب الهمزة في كلمة "أَكَلَ" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'على الألف', 'على الألف', 'على الواو', 'على الياء', 'على السطر',
    'أكل - الهمزة على الألف', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'أي كلمة مكتوبة بشكل صحيح ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'كَتَبَ', 'كتابَ', 'كَتَبَ', 'كتاب', 'كَتِبَ',
    'كَتَبَ - الكتابة الصحيحة', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كيف تُكتب التاء في نهاية "مَدْرَسَة" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'تاء مربوطة', 'تاء مفتوحة', 'تاء مربوطة', 'هاء', 'لا شيء',
    'مدرسة - تاء مربوطة ة', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما علامة الترقيم للسؤال ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, '؟', '.', '؟', '!', '،',
    'علامة السؤال: ؟', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما نوع الجملة "اجْلِسْ" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'جملة أمر', 'جملة خبرية', 'جملة استفهامية', 'جملة أمر', 'جملة تعجبية',
    'اجلس = فعل أمر', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'رتب الكلمات: "في / الطفل / يلعب / الحديقة"', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'يلعب الطفل في الحديقة', NULL, NULL, NULL, NULL,
    'الترتيب الصحيح: الفعل + الفاعل + المكان', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما اسم جزء من الشعر ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'بَيْت', 'جُملة', 'بَيْت', 'كَلِمَة', 'فِقْرَة',
    'جزء من الشعر = البيت', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما القافية ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'نهاية البيت', 'بداية البيت', 'وسط البيت', 'نهاية البيت', 'عدد الكلمات',
    'القافية = نهاية البيت', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم بيتا في المثنى ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '2', '2', '3', '4', '6',
    'المثنى = بيتان', '', 2.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم سورة في القرآن ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, '114', '100', '110', '114', '120',
    'القرآن = 114 سورة', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما أطول سورة في القرآن ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'البقرة', 'الفاتحة', 'البقرة', 'آل عمران', 'النساء',
    'أطول سورة = البقرة', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم ركعة في صلاة المغرب ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '3', '2', '3', '4', '5',
    'المغرب = 3 ركعات', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما عاصمة المغرب ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'الرباط', 'الدار البيضاء', 'الرباط', 'فاس', 'مراكش',
    'عاصمة المغرب = الرباط', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما اللغتان الرسميتان في المغرب ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'العربية والأمازيغية', 'العربية والفرنسية', 'العربية والأمازيغية', 'العربية والإنجليزية', 'الأمازيغية والفرنسية',
    'اللغتان الرسميتان: العربية والأمازيغية', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'من هو شاعر "البردة" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'البوصيري', 'أحمد شوقي', 'البوصيري', 'المتنبي', 'أبو القاسم الشابي',
    'شاعر البردة = البوصيري', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE5 - Français
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 1, 'Lecture', '', 'Lire et comprendre des textes', 'CE5-FRAN-OBJ-01', 'Lecture')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 2, 'Nature des mots', '', 'Reconnaître la nature des mots', 'CE5-FRAN-OBJ-02', 'Grammaire')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 3, 'Fonction des mots', '', 'Identifier les fonctions', 'CE5-FRAN-OBJ-03', 'Grammaire')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 4, 'Conjugaison', '', 'Conjuguer aux temps simples', 'CE5-FRAN-OBJ-04', 'Conjugaison')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 5, 'Orthographe lexicale', '', 'Écrire les mots correctement', 'CE5-FRAN-OBJ-05', 'Orthographe')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 6, 'Orthographe grammaticale', '', 'Accords simples', 'CE5-FRAN-OBJ-06', 'Orthographe')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 7, 'Vocabulaire', '', 'Synonymes et antonymes', 'CE5-FRAN-OBJ-07', 'Vocabulaire')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 8, 'Expression', '', 'Construire des phrases', 'CE5-FRAN-OBJ-08', 'Expression')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 9, 'Types de textes', '', 'Reconnaître les genres', 'CE5-FRAN-OBJ-09', 'Littérature')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (11, 10, 'Poésie', '', 'Comprendre la poésie', 'CE5-FRAN-OBJ-10', 'Poésie')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE5 - Français
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel mot contient le son "ou" ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'Poule', 'Porte', 'Poule', 'Poire', 'Pale',
    'P-ou-le contient "ou"', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est l''idée principale : "Le chat dort sur le tapis" ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'Le chat dort', 'Le tapis', 'Le chat dort', 'Le chat mange', 'La maison',
    'L''idée principale: le chat dort', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Que signifie "s''enfuir" ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'Partir vite', 'Arriver', 'Partir vite', 'Rester', 'Dormir',
    'S''enfuir = partir rapidement', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la nature de "beau" dans "Un beau chat" ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'adjectif', 'nom', 'verbe', 'adjectif', 'adverbe',
    '"beau" qualifie le chat = adjectif', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le verbe : "Il mange une pomme" ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'mange', 'Il', 'mange', 'une', 'pomme',
    '"mange" est le verbe', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la nature de "vite" dans "Il court vite" ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'adverbe', 'nom', 'verbe', 'adjectif', 'adverbe',
    '"vite" modifie le verbe = adverbe', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le sujet : "Le chien aboie" ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'Le chien', 'Le chien', 'aboie', 'Le', NULL,
    '"Le chien" = sujet', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le COD : "Je lis un livre" ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'un livre', 'Je', 'lis', 'un livre', NULL,
    '"un livre" = COD (je lis quoi ?)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Fonction de "dans le jardin" : "Il joue dans le jardin" ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'complément de lieu', 'sujet', 'COD', 'complément de lieu', 'COI',
    '"dans le jardin" = complément de lieu', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Conjugue au présent : Je (chanter)', '', 'SHORT_ANSWER',
    'FACILE', 1, 'chante', NULL, NULL, NULL, NULL,
    'je chante (présent)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Conjugue au futur : Tu (manger)', '', 'SHORT_ANSWER',
    'MOYENNE', 2, 'mangeras', NULL, NULL, NULL, NULL,
    'tu mangeras (futur)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Conjugue au passé composé : Il (partir)', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'est parti', NULL, NULL, NULL, NULL,
    'il est parti (passé composé avec être)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Comment s''écrit le nombre 10 en lettres ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'dix', 'dis', 'dix', 'die', 'dise',
    '10 = dix', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le pluriel de "cheval" ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'chevaux', 'chevals', 'chevaus', 'chevaux', 'chevales',
    'cheval → chevaux', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le féminin de "acteur" ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'actrice', 'acteure', 'actrice', 'acteuse', 'acteure',
    'acteur → actrice', '', 2.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : Le chat est (noir)', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'noir', 'noir', 'noire', 'noirs', 'noires',
    'chat = masculin singulier → noir', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : Elles (chanter) bien', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'chantent', 'chante', 'chantes', 'chantent', 'chantons',
    'Elles = 3e personne pluriel → chantent', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : Les filles sont (beau)', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'belles', 'beau', 'beaux', 'belle', 'belles',
    'filles = féminin pluriel → belles', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le contraire de "grand" ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'petit', 'gros', 'petit', 'large', 'mince',
    'grand ≠ petit', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le synonyme de "joyeux" ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'content', 'triste', 'content', 'fâché', 'calme',
    'joyeux = content', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel mot de la famille de "terre" ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'terrasse', 'mer', 'air', 'terrasse', 'ciel',
    'terre → terrasse (même famille)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle phrase est correcte ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'Le chat dort.', 'Chat le dort', 'Le dort chat', 'Le chat dort.', 'Dort chat le',
    'Ordre correct: sujet + verbe + complément', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle ponctuation pour une question ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '?', '.', '?', '!', ',',
    'Question → point d''interrogation ?', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : "J''aime ___ pommes"', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'les', 'le', 'la', 'les', 'l''',
    'pommes = pluriel → les', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, '"Il était une fois" commence quel type de texte ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'conte', 'poésie', 'conte', 'lettre', 'article',
    '"Il était une fois" = début de conte', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel texte donne des informations ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'documentaire', 'conte', 'poésie', 'documentaire', 'théâtre',
    'Le documentaire informe', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Dans un conte, qui est le personnage principal ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'le héros', 'l''auteur', 'le héros', 'le narrateur', 'le lecteur',
    'Personnage principal = héros', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien de vers dans un tercet ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, '3', '2', '3', '4', '6',
    'Un tercet = 3 vers', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Qu''est-ce qu''une rime ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'sons qui se répètent', 'un vers', 'sons qui se répètent', 'une strophe', 'un poème',
    'La rime = sons qui se répètent', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Dans "Le vent souffle", qu''est-ce que la personnification ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'Donner vie au vent', 'Comparer le vent', 'Donner vie au vent', 'Décrire le vent', 'Copier le vent',
    'Personnification = donner des qualités humaines', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE5 - Mathématiques
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 1, 'Nombres jusqu''à 100 000', '', '', 'CE5-MATH-OBJ-01', 'Numération')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 2, 'Addition et soustraction avancées', '', '', 'CE5-MATH-OBJ-02', 'Calcul')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 3, 'Multiplication avancée', '', '', 'CE5-MATH-OBJ-03', 'Calcul')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 4, 'Division avec reste', '', '', 'CE5-MATH-OBJ-04', 'Calcul')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 5, 'Fractions simples', '', '', 'CE5-MATH-OBJ-05', 'Numération')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 6, 'Nombres décimaux simples', '', '', 'CE5-MATH-OBJ-06', 'Numération')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 7, 'Mesures et conversions', '', '', 'CE5-MATH-OBJ-07', 'Mesures')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 8, 'Géométrie plane', '', '', 'CE5-MATH-OBJ-08', 'Géométrie')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 9, 'Périmètre et aire simples', '', '', 'CE5-MATH-OBJ-09', 'Mesures')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (5, 10, 'Problèmes du quotidien', '', '', 'CE5-MATH-OBJ-10', 'Problèmes')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE5 - Mathématiques
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Écris en chiffres : trois mille cinq cents', '', 'SHORT_ANSWER',
    'FACILE', 1, '3500', NULL, NULL, NULL, NULL,
    'Trois mille cinq cents = 3500', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Compare : 3 450 ... 3 540', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '<', '<', '>', '=', NULL,
    '3450 < 3540', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le chiffre des dizaines dans 45 782 ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '8', '2', '8', '7', '5',
    'Le chiffre des dizaines est 8', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 345 + 189 = ?', '', 'SHORT_ANSWER',
    'FACILE', 1, '534', NULL, NULL, NULL, NULL,
    '345 + 189 = 534', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 800 - 267 = ?', '', 'SHORT_ANSWER',
    'MOYENNE', 2, '533', NULL, NULL, NULL, NULL,
    '800 - 267 = 533', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 3 456 + 2 789 = ?', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '6245', NULL, NULL, NULL, NULL,
    '3456 + 2789 = 6245', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 45 × 3 = ?', '', 'SHORT_ANSWER',
    'FACILE', 1, '135', NULL, NULL, NULL, NULL,
    '45 × 3 = 135', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 27 × 8 = ?', '', 'SHORT_ANSWER',
    'MOYENNE', 2, '216', NULL, NULL, NULL, NULL,
    '27 × 8 = 216', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 56 × 12 = ?', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '672', NULL, NULL, NULL, NULL,
    '56 × 12 = 672', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 84 ÷ 7 = ?', '', 'SHORT_ANSWER',
    'FACILE', 1, '12', NULL, NULL, NULL, NULL,
    '84 ÷ 7 = 12', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 125 ÷ 5 = ?', '', 'SHORT_ANSWER',
    'MOYENNE', 2, '25', NULL, NULL, NULL, NULL,
    '125 ÷ 5 = 25', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien reste-t-il dans 47 ÷ 6 ?', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '5', NULL, NULL, NULL, NULL,
    '47 = 6 × 7 + 5, reste = 5', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle fraction représente 1 part sur 4 ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, '1/4', '1/4', '4/1', '1/2', '2/4',
    '1 part sur 4 = 1/4', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Compare : 1/2 ... 1/4', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '>', '<', '>', '=', NULL,
    '1/2 > 1/4 (une moitié est plus grande qu''un quart)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 1/2 de 10', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '5', NULL, NULL, NULL, NULL,
    '1/2 de 10 = 10 ÷ 2 = 5', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Écris en chiffres : cinq unités et trois dixièmes', '', 'SHORT_ANSWER',
    'FACILE', 1, '5.3', NULL, NULL, NULL, NULL,
    '5 unités et 3 dixièmes = 5,3', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Compare : 2,5 ... 2,3', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '>', '<', '>', '=', NULL,
    '2,5 > 2,3', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 3,5 + 2,2 = ?', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '5.7', NULL, NULL, NULL, NULL,
    '3,5 + 2,2 = 5,7', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Convertis : 2 m = ? cm', '', 'SHORT_ANSWER',
    'FACILE', 1, '200', NULL, NULL, NULL, NULL,
    '2 m = 200 cm', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Convertis : 2 kg = ? g', '', 'SHORT_ANSWER',
    'MOYENNE', 2, '2000', NULL, NULL, NULL, NULL,
    '2 kg = 2000 g', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Convertis : 3 L = ? cL', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '300', NULL, NULL, NULL, NULL,
    '3 L = 300 cL', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien de côtés a un pentagone ?', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, '5', '4', '5', '6', '7',
    'Un pentagone a 5 côtés', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Un angle de 90° s''appelle ?', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'angle droit', 'angle aigu', 'angle droit', 'angle obtus', 'angle plat',
    '90° = angle droit', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien d''axes de symétrie a un rectangle ?', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '2', '1', '2', '3', '4',
    'Un rectangle a 2 axes de symétrie', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Périmètre d''un carré de côté 6 cm ?', '', 'SHORT_ANSWER',
    'FACILE', 1, '24', NULL, NULL, NULL, NULL,
    'P = 4 × 6 = 24 cm', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Aire d''un carré de côté 5 cm ?', '', 'SHORT_ANSWER',
    'MOYENNE', 2, '25', NULL, NULL, NULL, NULL,
    'A = 5 × 5 = 25 cm²', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Périmètre d''un rectangle 10 cm × 4 cm ?', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '28', NULL, NULL, NULL, NULL,
    'P = 2 × (10 + 4) = 28 cm', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'J''ai 30 bonbons pour 6 enfants. Combien par enfant ?', '', 'SHORT_ANSWER',
    'FACILE', 1, '5', NULL, NULL, NULL, NULL,
    '30 ÷ 6 = 5 bonbons', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Si 2 stylos coûtent 10 DH, combien pour 4 ?', '', 'SHORT_ANSWER',
    'MOYENNE', 2, '20', NULL, NULL, NULL, NULL,
    '4 stylos = 2 × 10 = 20 DH', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Ali a 80 DH. Il achète 3 cahiers à 15 DH. Reste ?', '', 'SHORT_ANSWER',
    'DIFFICILE', 3, '35', NULL, NULL, NULL, NULL,
    '80 - (3 × 15) = 80 - 45 = 35 DH', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE5-MATH-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE6 - Arabe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 1, 'القراءة والنطق الصحيح', '', 'قراءة الكلمات والجمل بشكل صحيح', 'CE6-ARAB-OBJ-01', 'القراءة')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 2, 'الفهم والاستيعاب', '', 'فهم معنى النص وتحديد الأفكار', 'CE6-ARAB-OBJ-02', 'الفهم')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 3, 'النحو والإعراب', '', 'التعرف على أنواع الكلمات والإعراب', 'CE6-ARAB-OBJ-03', 'النحو')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 4, 'الصرف والتحويل', '', 'تصريف الأفعال والضمائر', 'CE6-ARAB-OBJ-04', 'الصرف')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 5, 'المفردات', '', 'معرفة معاني الكلمات والجمع والمؤنث', 'CE6-ARAB-OBJ-05', 'المفردات')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 6, 'الإملاء والكتابة', '', 'كتابة الكلمات بشكل صحيح والهمزة', 'CE6-ARAB-OBJ-06', 'الإملاء')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 7, 'التعبير الكتابي', '', 'بناء جمل وتنظيم الأفكار', 'CE6-ARAB-OBJ-07', 'التعبير')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 8, 'الشعر والبلاغة', '', 'فهم الأبيات الشعرية والصور البلاغية', 'CE6-ARAB-OBJ-08', 'الشعر')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 9, 'النصوص الدينية', '', 'فهم النصوص الدينية البسيطة', 'CE6-ARAB-OBJ-09', 'الدين')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (18, 10, 'الثقافة العربية', '', 'معرفة أساسيات الثقافة العربية والمغربية', 'CE6-ARAB-OBJ-10', 'الثقافة')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE6 - Arabe
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما حركة الحرف الأول في كلمة "كِتَاب" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'كسرة', 'فتحة', 'ضمة', 'كسرة', 'سكون',
    'كِتاب - الكاف مكسورة', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم حرفا في كلمة "مَدْرَسَة" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '5', '4', '5', '6', '7',
    'مدرسة: م-د-ر-س-ة = 5 حروف', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كيف تُقرأ كلمة "الْمُعَلِّمُ" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'المُعَلِّمُ', 'المَعَلِّمُ', 'المُعَلِّمُ', 'المُعْلِمُ', 'المُعَلِّمِ',
    'الْمُعَلِّمُ - الميم الأولى مضمومة والثانية مشددة', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما معنى كلمة "جَمِيل" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'beau', 'laid', 'beau', 'grand', 'petit',
    'جميل = beau, belle', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما عكس كلمة "كَبِير" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'صَغِير', 'جَمِيل', 'قَبِيح', 'صَغِير', 'طَوِيل',
    'كبير (grand) ≠ صغير (petit)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'اقرأ: "ذَهَبَ أَحْمَدُ إِلَى المَدْرَسَةِ". أَيْنَ ذَهَبَ أَحْمَدُ ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'المَدْرَسَة', 'البَيْت', 'السُّوق', 'المَدْرَسَة', 'الحَدِيقَة',
    'ذهب أحمد إلى المدرسة', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما نوع كلمة "مُحَمَّد" في جملة "مُحَمَّدٌ تِلْمِيذٌ" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'مُبْتَدَأ', 'فِعْل', 'حَرْف', 'مُبْتَدَأ', 'خَبَر',
    'محمد = المبتدأ (sujet nominal)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما الفاعل في جملة "كَتَبَ الوَلَدُ الدَّرْسَ" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'الوَلَدُ', 'كَتَبَ', 'الوَلَدُ', 'الدَّرْسَ', NULL,
    'الولد = الفاعل (qui a fait l''action)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما المفعول به في "أَكَلَ أَحْمَدُ التُّفَّاحَةَ" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'التُّفَّاحَةَ', 'أَكَلَ', 'أَحْمَدُ', 'التُّفَّاحَةَ', NULL,
    'التفاحة = المفعول به (COD)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'صرّف الفعل "كَتَبَ" مع الضمير "هُوَ" في الماضي', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'كَتَبَ', 'يَكْتُبُ', 'كَتَبَ', 'كَتَبْتُ', 'كَتَبْنَا',
    'هو كَتَبَ (il a écrit)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'صرّف الفعل "قَرَأَ" مع الضمير "أَنَا" في الماضي', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'قَرَأْتُ', 'قَرَأَ', 'أَقْرَأُ', 'قَرَأْتُ', 'قَرَأْنَا',
    'أنا قرأتُ (j''ai lu)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'صرّف الفعل "ذَهَبَ" مع الضمير "هُمْ" في المضارع', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'يَذْهَبُونَ', 'ذَهَبُوا', 'يَذْهَبُ', 'يَذْهَبُونَ', 'ذَهَبْتُ',
    'هم يذهبون (ils vont)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما معنى كلمة "مَاء" باللغة الفرنسية ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'eau', 'air', 'terre', 'eau', 'feu',
    'ماء = eau', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما جمع كلمة "كِتَاب" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'كُتُب', 'كِتَابَان', 'كُتُب', 'كَتَبَ', 'كِتَابَات',
    'كتاب → كتب (pluriel irrégulier)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما مؤنث كلمة "مُعَلِّم" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'مُعَلِّمَة', 'مُعَلِّم', 'مُعَلِّمَة', 'مُعَلِّمُون', 'مُعَلِّمِين',
    'معلم → معلمة (ajout du ة pour le féminin)', '', 2.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كيف تُكتب الهمزة في كلمة "سَأَلَ" ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'على السطر', 'على الألف', 'على السطر', 'على الواو', 'على الياء',
    'سأل - الهمزة على السطر', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'أي كلمة مكتوبة بشكل صحيح ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'قَرَأَ', 'قَرَا', 'قَرَء', 'قَرَأَ', 'قَرَعَ',
    'قرأ (il a lu) - avec همزة على الألف', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كيف تُكتب الهمزة في كلمة "مَسْؤُول" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'على الواو', 'على الألف', 'على الياء', 'على الواو', 'على السطر',
    'مسؤول - الهمزة على الواو', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما علامة الترقيم في نهاية الجملة الخبرية ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'نقطة (.)', 'فاصلة (،)', 'نقطة (.)', 'علامة استفهام (؟)', 'علامة تعجب (!)',
    'الجملة الخبرية تنتهي بنقطة', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما نوع الجملة "اذْهَبْ إِلَى المَدْرَسَةِ" ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'جملة أمر', 'جملة خبرية', 'جملة استفهامية', 'جملة أمر', 'جملة تعجبية',
    'اذهب = فعل أمر → جملة أمر (phrase impérative)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'أي جملة تحتوي على تشبيه ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'مُحَمَّدٌ كَالأَسَدِ', 'مُحَمَّدٌ تِلْمِيذٌ', 'الشَّمْسُ مُشْرِقَةٌ', 'مُحَمَّدٌ كَالأَسَدِ', 'السَّمَاءُ زَرْقَاءُ',
    'محمد كالأسد (comme un lion) = تشبيه (comparaison)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما اسم الجملة الشعرية ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'بَيْت', 'جُملة', 'بَيْت', 'كَلِمَة', 'فِقْرَة',
    'الجملة الشعرية = البيت', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما اسم نهاية البيت الشعري ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'قَافِيَة', 'بَدَايَة', 'وَسَط', 'قَافِيَة', 'عَجُز',
    'نهاية البيت = القافية (la rime)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم بيتا في الرباعية ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '4', '2', '3', '4', '6',
    'الرباعية = 4 أبيات', '', 2.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'كم عدد سور القرآن الكريم ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, '114', '100', '110', '114', '120',
    'القرآن الكريم يحتوي على 114 سورة', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما اسم أقصر سورة في القرآن ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'الكَوْثَر', 'الفاتحة', 'الإخلاص', 'الكَوْثَر', 'الناس',
    'أقصر سورة = الكوثر (3 آيات)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما معنى "بِسْمِ اللهِ الرَّحْمَنِ الرَّحِيمِ" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'Au nom d''Allah', 'Louange à Allah', 'Allah est Grand', 'Au nom d''Allah', 'Il n''y a qu''Allah',
    'بسم الله = Au nom d''Allah, le Tout Miséricordieux, le Très Miséricordieux', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما عاصمة المغرب ؟', '', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'الرِّبَاط', 'الدَّارُ البَيْضَاء', 'الرِّبَاط', 'فَاس', 'مَرَّاكُش',
    'عاصمة المغرب = الرباط (Rabat)', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'ما اسم اللغة الوطنية الثانية في المغرب ؟', '', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'الأَمَازِيغِيَّة', 'الفَرَنْسِيَّة', 'الإِنْجْلِيزِيَّة', 'الأَمَازِيغِيَّة', 'الإِسْبَانِيَّة',
    'اللغتان الرسميتان في المغرب: العربية والأمازيغية', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'من هو شاعر "ألف ليلة وليلة" ؟', '', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'مجهول', 'أبو القاسم الشابي', 'أحمد شوقي', 'مجهول', 'المتنبي',
    'ألف ليلة وليلة - مؤلف مجهول (auteur anonyme)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-ARAB-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE6 - Français
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 1, 'Lecture et compréhension', '', 'Lire et comprendre des textes variés', 'CE6-FRAN-OBJ-01', 'Lecture')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 2, 'Grammaire - Nature des mots', '', 'Reconnaître la nature des mots (nom, verbe, adjectif...)', 'CE6-FRAN-OBJ-02', 'Grammaire')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 3, 'Grammaire - Fonction des mots', '', 'Identifier la fonction des mots dans la phrase', 'CE6-FRAN-OBJ-03', 'Grammaire')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 4, 'Conjugaison', '', 'Conjuguer aux temps usuels', 'CE6-FRAN-OBJ-04', 'Conjugaison')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 5, 'Orthographe lexicale', '', 'Écrire correctement les mots', 'CE6-FRAN-OBJ-05', 'Orthographe')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 6, 'Orthographe grammaticale', '', 'Maîtriser les accords', 'CE6-FRAN-OBJ-06', 'Orthographe')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 7, 'Vocabulaire', '', 'Enrichir et utiliser son vocabulaire', 'CE6-FRAN-OBJ-07', 'Vocabulaire')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 8, 'Expression écrite', '', 'Construire des phrases correctes', 'CE6-FRAN-OBJ-08', 'Expression')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 9, 'Analyse littéraire', '', 'Comprendre les genres littéraires', 'CE6-FRAN-OBJ-09', 'Littérature')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (12, 10, 'Poésie et figures de style', '', 'Reconnaître les procédés poétiques', 'CE6-FRAN-OBJ-10', 'Poésie')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE6 - Français
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la nature du mot souligné : Le chat NOIR dort', 'ما طبيعة الكلمة المسطرة', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'adjectif', 'nom', 'verbe', 'adjectif', 'adverbe',
    'NOIR qualifie le nom "chat", c''est un adjectif qualificatif', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le contraire de "monter" ?', 'ما عكس كلمة "monter"؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'descendre', 'grimper', 'descendre', 'avancer', 'reculer',
    'Le contraire de monter est descendre', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le synonyme de "content" ?', 'ما مرادف كلمة "content"؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'joyeux', 'triste', 'fâché', 'joyeux', 'calme',
    'Content = joyeux (synonyme)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Dans "Elle chante bien", quel est le verbe ?', 'في "Elle chante bien"، ما الفعل؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'chante', 'Elle', 'chante', 'bien', NULL,
    '"chante" est le verbe (action)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le déterminant dans : "Un enfant joue" ?', 'ما المحدد في: "Un enfant joue"؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'Un', 'Un', 'enfant', 'joue', NULL,
    '"Un" est un déterminant (article indéfini)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la nature de "rapidement" dans : "Il court rapidement" ?', 'ما طبيعة "rapidement" في: "Il court rapidement"؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'adverbe', 'nom', 'verbe', 'adjectif', 'adverbe',
    '"rapidement" modifie le verbe "court", c''est un adverbe', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le sujet dans : "Le chien aboie" ?', 'ما الفاعل في: "Le chien aboie"؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'Le chien', 'Le chien', 'aboie', 'Le', NULL,
    '"Le chien" fait l''action, c''est le sujet', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le COD dans : "Paul mange une pomme" ?', 'ما المفعول به المباشر في: "Paul mange une pomme"؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'une pomme', 'Paul', 'mange', 'une pomme', NULL,
    '"une pomme" = COD (Paul mange quoi ? → une pomme)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la fonction de "à sa mère" dans : "Il parle à sa mère" ?', 'ما وظيفة "à sa mère" في: "Il parle à sa mère"؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'COI', 'COD', 'COI', 'sujet', 'attribut',
    '"à sa mère" = COI (parler À quelqu''un)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Conjugue au présent : Je (finir) mon travail', 'صرف في الحاضر: Je (finir) mon travail', 'SHORT_ANSWER',
    'FACILE', 1, 'finis', NULL, NULL, NULL, NULL,
    'finir → je finis (présent, 2e groupe)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Conjugue au futur : Tu (aller) à l''école', 'صرف في المستقبل: Tu (aller) à l''école', 'SHORT_ANSWER',
    'MOYENNE', 2, 'iras', NULL, NULL, NULL, NULL,
    'aller → tu iras (futur)', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Conjugue au passé composé : Il (finir) son travail', 'صرف في الماضي المركب: Il (finir) son travail', 'SHORT_ANSWER',
    'DIFFICILE', 3, 'a fini', NULL, NULL, NULL, NULL,
    'finir → il a fini (passé composé = auxiliaire avoir + participe passé)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Comment s''écrit le nombre 20 en lettres ?', 'كيف يكتب العدد 20 بالحروف؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'vingt', 'vint', 'vain', 'vingt', 'vaingt',
    '20 = vingt', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le pluriel de "journal" ?', 'ما جمع كلمة "journal"؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'journaux', 'journals', 'journaus', 'journaux', 'journals',
    'journal → journaux (-al → -aux)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le féminin de "directeur" ?', 'ما مؤنث كلمة "directeur"؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'directrice', 'directeure', 'directrice', 'directeuse', 'directeure',
    'directeur → directrice (-eur → -rice)', '', 2.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : Les filles sont (content)', 'أكمل: Les filles sont (content)', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'contentes', 'content', 'contents', 'contente', 'contentes',
    '"filles" = féminin pluriel → contentes', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : Ils (manger) une pomme', 'أكمل: Ils (manger) une pomme', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'mangent', 'mange', 'manges', 'mangent', 'mangeons',
    '"Ils" = 3e personne pluriel → mangent', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Complète : Les voitures que j''ai (voir) sont belles', 'أكمل: Les voitures que j''ai (voir) sont belles', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'vues', 'vu', 'vue', 'vus', 'vues',
    'COD "que" (= les voitures) placé avant → accord : vues', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Que signifie le préfixe "dé-" dans "défaire" ?', 'ماذا يعني البادئة "dé-" في "défaire"؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'contraire', 'avec', 'avant', 'contraire', 'après',
    '"dé-" exprime l''action contraire (défaire ≠ faire)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le sens de "bibliothèque" ?', 'ما معنى "bibliothèque"؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'lieu de livres', 'magasin', 'lieu de livres', 'école', 'musée',
    'biblio (livre) + thèque (lieu) = lieu où on garde des livres', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel mot appartient au champ lexical de la mer ?', 'أي كلمة تنتمي للحقل المعجمي للبحر؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'vague', 'montagne', 'forêt', 'vague', 'plaine',
    '"vague" fait partie du champ lexical de la mer', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle phrase est correctement ponctuée ?', 'أي جملة مرقمة بشكل صحيح؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'Bonjour, comment vas-tu ?', 'Bonjour comment vas-tu', 'Bonjour, comment vas-tu ?', 'Bonjour comment, vas-tu ?', NULL,
    'Virgule après "Bonjour" et ? à la fin de la question', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle phrase exprime un ordre ?', 'أي جملة تعبر عن أمر؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'Range ta chambre !', 'Il fait beau.', 'Quel temps fait-il ?', 'Range ta chambre !', 'J''aime lire.',
    'Phrase impérative = ordre : "Range ta chambre !"', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle phrase contient une métaphore ?', 'أي جملة تحتوي على استعارة؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'Cet homme est un lion.', 'Il court vite.', 'Elle chante bien.', 'Cet homme est un lion.', 'Le ciel est bleu.',
    '"Cet homme est un lion" = métaphore (comparaison sans "comme")', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le genre du texte "Il était une fois..." ?', 'ما نوع النص "Il était une fois..."؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, 'conte', 'poésie', 'théâtre', 'conte', 'article',
    '"Il était une fois" est la formule d''ouverture d''un conte', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Dans une histoire, le personnage principal s''appelle :', 'في قصة، الشخصية الرئيسية تسمى:', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'le héros', 'le narrateur', 'l''auteur', 'le héros', 'le lecteur',
    'Le personnage principal = le héros ou l''héroïne', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la morale d''une fable ?', 'ما الحكمة من حكاية؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'la leçon à tirer', 'le début', 'le titre', 'la leçon à tirer', 'les personnages',
    'La morale = la leçon, l''enseignement que l''on tire de l''histoire', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien de vers y a-t-il dans un quatrain ?', 'كم بيتا في الرباعية؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, '4', '2', '3', '4', '6',
    'Un quatrain = 4 vers (quatr- = quatre)', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle figure de style dans : "La mer chante" ?', 'أي بديع في: "La mer chante"؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, 'personnification', 'comparaison', 'métaphore', 'personnification', 'hyperbole',
    'Donner des caractéristiques humaines à la mer = personnification', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Qu''est-ce qu''une rime ?', 'ما القافية؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, 'répétition de sons', 'un vers', 'un mot', 'répétition de sons', 'une strophe',
    'La rime = répétition de sons en fin de vers', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-FRAN-OBJ-10'
ON CONFLICT DO NOTHING;

-- Objectifs pour Test de Positionnement CE6 - Mathématiques
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 1, 'Numération et grands nombres', 'الأعداد والتعداد', 'Lire, écrire, comparer les nombres entiers et décimaux. Fractions simples.', 'CE6-MATH-OBJ-01', 'Numération')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 2, 'Addition et soustraction', 'الجمع والطرح', 'Maîtriser l''addition et la soustraction sur grands nombres', 'CE6-MATH-OBJ-02', 'Calcul')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 3, 'Multiplication', 'الضرب', 'Multiplication de nombres entiers et décimaux', 'CE6-MATH-OBJ-03', 'Calcul')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 4, 'Division', 'القسمة', 'Division euclidienne et division décimale', 'CE6-MATH-OBJ-04', 'Calcul')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 5, 'Fractions', 'الكسور', 'Comprendre et manipuler les fractions simples', 'CE6-MATH-OBJ-05', 'Numération')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 6, 'Nombres décimaux', 'الأعداد العشرية', 'Opérations sur les nombres décimaux', 'CE6-MATH-OBJ-06', 'Numération')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 7, 'Mesures et conversions', 'القياسات والتحويلات', 'Conversions d''unités (longueur, masse, capacité)', 'CE6-MATH-OBJ-07', 'Mesures')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 8, 'Géométrie', 'الهندسة', 'Figures planes, solides, angles et propriétés', 'CE6-MATH-OBJ-08', 'Géométrie')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 9, 'Périmètre et aire', 'المحيط والمساحة', 'Calcul de périmètres et d''aires', 'CE6-MATH-OBJ-09', 'Mesures')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
VALUES (6, 10, 'Résolution de problèmes', 'حل المسائل', 'Problèmes contextualisés multi-étapes', 'CE6-MATH-OBJ-10', 'Problèmes')
ON CONFLICT (code) DO UPDATE SET
    title = EXCLUDED.title,
    title_ar = EXCLUDED.title_ar,
    description = EXCLUDED.description,
    competency_domain = EXCLUDED.competency_domain;

-- Questions pour Test de Positionnement CE6 - Mathématiques
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Écris en chiffres : quatre mille vingt-trois', 'اكتب بالأرقام: أربعة آلاف وثلاثة وعشرون', 'SHORT_ANSWER',
    'FACILE', 1, '4023', NULL, NULL, NULL, NULL,
    'Quatre mille vingt-trois = 4023 (4 milliers, 0 centaine, 2 dizaines, 3 unités)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Compare : 3,45 ... 3,5', 'قارن: 3,45 ... 3,5', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '<', '<', '>', '=', NULL,
    '3,45 < 3,50 car 45 centièmes < 50 centièmes', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle est la valeur du chiffre 8 dans 52 849 ?', 'ما قيمة الرقم 8 في 52 849؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '800', '8', '80', '800', '8000',
    'Le chiffre 8 est à la position des centaines = 800', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-01'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 456 + 278 = ?', 'احسب: 456 + 278 = ؟', 'SHORT_ANSWER',
    'FACILE', 1, '734', NULL, NULL, NULL, NULL,
    '456 + 278 = 734. Additionne colonne par colonne en commençant par les unités', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 1 000 - 347 = ?', 'احسب: 1 000 - 347 = ؟', 'SHORT_ANSWER',
    'MOYENNE', 2, '653', NULL, NULL, NULL, NULL,
    '1000 - 347 = 653. Attention aux retenues !', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 5 487 + 3 926 = ?', 'احسب: 5 487 + 3 926 = ؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '9413', NULL, NULL, NULL, NULL,
    '5487 + 3926 = 9413. Pense aux retenues !', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-02'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 67 × 5 = ?', 'احسب: 67 × 5 = ؟', 'SHORT_ANSWER',
    'FACILE', 1, '335', NULL, NULL, NULL, NULL,
    '67 × 5 = (60 × 5) + (7 × 5) = 300 + 35 = 335', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 48 × 12 = ?', 'احسب: 48 × 12 = ؟', 'SHORT_ANSWER',
    'MOYENNE', 2, '576', NULL, NULL, NULL, NULL,
    '48 × 12 = (48 × 10) + (48 × 2) = 480 + 96 = 576', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 125 × 24 = ?', 'احسب: 125 × 24 = ؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '3000', NULL, NULL, NULL, NULL,
    '125 × 24 = 125 × 8 × 3 = 1000 × 3 = 3000', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-03'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 144 ÷ 12 = ?', 'احسب: 144 ÷ 12 = ؟', 'SHORT_ANSWER',
    'FACILE', 1, '12', NULL, NULL, NULL, NULL,
    '144 ÷ 12 = 12, car 12 × 12 = 144', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 256 ÷ 8 = ?', 'احسب: 256 ÷ 8 = ؟', 'SHORT_ANSWER',
    'MOYENNE', 2, '32', NULL, NULL, NULL, NULL,
    '256 ÷ 8 = 32', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 975 ÷ 25 = ?', 'احسب: 975 ÷ 25 = ؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '39', NULL, NULL, NULL, NULL,
    '975 ÷ 25 = 39, car 25 × 39 = 975', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-04'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quelle fraction représente 3 parts sur 8 ?', 'أي كسر يمثل 3 أجزاء من 8؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, '3/8', '3/8', '8/3', '3/5', '5/8',
    '3 parts sur 8 = 3/8 (numérateur = parties prises, dénominateur = total)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Simplifie la fraction 12/16', 'بسط الكسر 12/16', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '3/4', '3/4', '6/8', '2/3', '4/5',
    '12/16 = (12÷4)/(16÷4) = 3/4', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 1/4 + 1/2 = ? (Aide : mets au même dénominateur)', 'احسب: 1/4 + 1/2 = ؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '3/4', NULL, NULL, NULL, NULL,
    '1/4 + 1/2 = 1/4 + 2/4 = 3/4', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-05'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 12,5 + 3,75 = ?', 'احسب: 12,5 + 3,75 = ؟', 'SHORT_ANSWER',
    'FACILE', 1, '16.25', NULL, NULL, NULL, NULL,
    '12,5 + 3,75 = 12,50 + 3,75 = 16,25. Aligne les virgules !', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 8,6 - 3,25 = ?', 'احسب: 8,6 - 3,25 = ؟', 'SHORT_ANSWER',
    'MOYENNE', 2, '5.35', NULL, NULL, NULL, NULL,
    '8,60 - 3,25 = 5,35', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule : 4,5 × 2 = ?', 'احسب: 4,5 × 2 = ؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '9', NULL, NULL, NULL, NULL,
    '4,5 × 2 = 9. On multiplie normalement puis place la virgule', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-06'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Convertis : 2,5 m = ? cm', 'حول: 2,5 م = ؟ سم', 'SHORT_ANSWER',
    'FACILE', 1, '250', NULL, NULL, NULL, NULL,
    '2,5 m = 2,5 × 100 = 250 cm (1 m = 100 cm)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Convertis : 3 kg 250 g = ? g', 'حول: 3 كلغ و 250 غ = ؟ غ', 'SHORT_ANSWER',
    'MOYENNE', 2, '3250', NULL, NULL, NULL, NULL,
    '3 kg 250 g = (3 × 1000) + 250 = 3250 g', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Convertis : 5,2 litres = ? centilitres', 'حول: 5,2 لتر = ؟ سنتلتر', 'SHORT_ANSWER',
    'DIFFICILE', 3, '520', NULL, NULL, NULL, NULL,
    '5,2 L = 5,2 × 100 = 520 cL (1 L = 100 cL)', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-07'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien de côtés a un hexagone ?', 'كم عدد أضلاع الشكل السداسي؟', 'MULTIPLE_CHOICE',
    'FACILE', 1, '6', '4', '5', '6', '8',
    'Un hexagone a 6 côtés (hexa = six en grec)', '', 1.0, 60, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Un angle droit mesure combien de degrés ?', 'كم درجة تقيس الزاوية القائمة؟', 'MULTIPLE_CHOICE',
    'MOYENNE', 2, '90', '45', '60', '90', '180',
    'Un angle droit = 90° (quart de tour)', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Combien d''axes de symétrie a un carré ?', 'كم محور تماثل للمربع؟', 'MULTIPLE_CHOICE',
    'DIFFICILE', 3, '4', '2', '3', '4', '8',
    'Un carré a 4 axes de symétrie (2 diagonales + 2 médianes)', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-08'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule le périmètre d''un rectangle de longueur 8 cm et largeur 5 cm', 'احسب محيط مستطيل طوله 8 سم وعرضه 5 سم', 'SHORT_ANSWER',
    'FACILE', 1, '26', NULL, NULL, NULL, NULL,
    'Périmètre = 2 × (L + l) = 2 × (8 + 5) = 2 × 13 = 26 cm', '', 1.0, 90, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Calcule l''aire d''un rectangle de longueur 12 cm et largeur 8 cm', 'احسب مساحة مستطيل طوله 12 سم وعرضه 8 سم', 'SHORT_ANSWER',
    'MOYENNE', 2, '96', NULL, NULL, NULL, NULL,
    'Aire = L × l = 12 × 8 = 96 cm²', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Quel est le périmètre d''un carré de côté 7 cm ?', 'ما محيط مربع طول ضلعه 7 سم؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '28', NULL, NULL, NULL, NULL,
    'Périmètre carré = 4 × côté = 4 × 7 = 28 cm', '', 2.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-09'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Un bus transporte 42 élèves. Chaque rangée contient 6 élèves. Combien de rangées ?', 'تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ. كم صف؟', 'SHORT_ANSWER',
    'FACILE', 1, '7', NULL, NULL, NULL, NULL,
    'Nombre de rangées = 42 ÷ 6 = 7 rangées', '', 1.0, 120, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Si 3 cahiers coûtent 15 dirhams, combien coûtent 5 cahiers ?', 'إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟', 'SHORT_ANSWER',
    'MOYENNE', 2, '25', NULL, NULL, NULL, NULL,
    'Prix 1 cahier = 15 ÷ 3 = 5 DH. Prix 5 cahiers = 5 × 5 = 25 DH', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-10'
ON CONFLICT DO NOTHING;
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, 
    difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d,
    explanation, explanation_ar, points, time_limit_seconds, is_active)
SELECT o.id, 'Fatima a 120 dirhams. Elle achète un livre à 35 DH et un stylo à 8 DH. Combien reste-t-il ?', 'لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم. كم يتبقى؟', 'SHORT_ANSWER',
    'DIFFICILE', 3, '77', NULL, NULL, NULL, NULL,
    'Total achats = 35 + 8 = 43 DH. Reste = 120 - 43 = 77 DH', '', 2.0, 150, true
FROM objectives o
WHERE o.code = 'CE6-MATH-OBJ-10'
ON CONFLICT DO NOTHING;

COMMIT;

-- Total: 180 objectifs, 540 questions importées