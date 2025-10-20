-- ============================================================================
-- QUESTIONS PÉDAGOGIQUES FRANÇAISCE1-CE6 (180 QUESTIONS)
-- ============================================================================
-- Basé sur le curriculum officiel marocain
-- 10 objectifs × 6 niveaux × 3 difficultés = 180 questions
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- FRANÇAIS CE1 (30 questions)
-- ============================================================================

-- Objectif 1: Alphabet et ordre alphabétique
DELETE FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE code LIKE 'CE1-FR-%');
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 11, 'Alphabet et ordre alphabétique', 'الأبجدية والترتيب الأبجدي', 'CE1-FR-OBJ-01', 'Lecture');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-01'), 'Combien de lettres y a-t-il dans l''alphabet français ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '20', '24', '25', '26', 'L''alphabet français a 26 lettres', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-01'), 'Quelle lettre vient après M ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'L', 'N', 'O', 'P', 'Après M vient N dans l''alphabet', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-01'), 'Quel mot vient en premier dans l''ordre alphabétique : banane, pomme, ananas', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ananas', 'Ananas commence par A, donc vient en premier', 1.0);

-- Objectif 2: Lire et comprendre des mots simples
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 12, 'Lire et comprendre des mots simples', 'قراءة وفهم كلمات بسيطة', 'CE1-FR-OBJ-02', 'Lecture');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-02'), 'Quel mot désigne un animal ? chat, table, stylo, maison', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'chat', 'table', 'stylo', 'maison', 'Le chat est un animal', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-02'), 'Quel mot désigne un fruit ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'chaise', 'cahier', 'pomme', 'voiture', 'La pomme est un fruit', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-02'), 'Complète : Le soleil _____ dans le ciel. (brille/court/mange)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'brille', 'Le soleil brille dans le ciel', 1.0);

-- Objectif 3: Identifier les voyelles et consonnes
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 13, 'Identifier les voyelles et consonnes', 'تحديد حروف العلة والحروف الساكنة', 'CE1-FR-OBJ-03', 'Phonétique');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-03'), 'Combien de voyelles y a-t-il en français ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '4', '5', '6', '7', 'Il y a 6 voyelles : a, e, i, o, u, y', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-03'), 'Dans le mot "maison", combien y a-t-il de voyelles ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '1', '2', '3', '4', 'maison contient a, i, o = 3 voyelles', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-03'), 'Est-ce que la lettre "B" est une voyelle ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'non', 'B est une consonne, pas une voyelle', 1.0);

-- Objectif 4: Former des syllabes simples
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 14, 'Former des syllabes simples', 'تشكيل مقاطع بسيطة', 'CE1-FR-OBJ-04', 'Phonétique');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-04'), 'Comment prononce-t-on "BA" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'ba', 'ab', 'be', 'bo', 'B + A = BA (ba)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-04'), 'Combien de syllabes dans le mot "to-ma-te" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '1', '2', '3', '4', 'to-ma-te = 3 syllabes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-04'), 'Quelle est la première syllabe de "papa" ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'pa', 'La première syllabe de pa-pa est "pa"', 1.0);

-- Objectif 5: Reconnaître les articles (le, la, un, une)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 15, 'Reconnaître les articles simples', 'التعرف على أدوات التعريف البسيطة', 'CE1-FR-OBJ-05', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-05'), 'Quel article va avec "chat" : ___ chat', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'la', 'le', 'les', 'des', 'Le chat (masculin singulier)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-05'), 'Quel article va avec "maison" : ___ maison', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'la', 'le', 'un', 'des', 'La maison (féminin singulier)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-05'), 'Complète : ___ pomme rouge (un/une)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'une', 'Une pomme (féminin)', 1.0);

-- Objectif 6: Lire des phrases simples
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 16, 'Lire et comprendre des phrases simples', 'قراءة وفهم جمل بسيطة', 'CE1-FR-OBJ-06', 'Lecture');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-06'), 'Dans "Le chat dort", qui dort ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Le chat', 'Le chien', 'L''oiseau', 'Le poisson', 'C''est le chat qui dort', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-06'), 'Que fait Ahmed ? "Ahmed mange une pomme"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'court', 'mange', 'dort', 'joue', 'Ahmed mange une pomme', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-06'), 'Lis : "Le soleil brille". Que fait le soleil ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'brille', 'Le soleil brille', 1.0);

-- Objectif 7: Écrire des mots simples
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 17, 'Écrire des mots simples correctement', 'كتابة كلمات بسيطة بشكل صحيح', 'CE1-FR-OBJ-07', 'Orthographe');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-07'), 'Quelle est la bonne orthographe ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'chat', 'cha', 'chatt', 'shat', 'L''orthographe correcte est "chat"', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-07'), 'Comment écrit-on le nombre "trois" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'troi', 'troix', 'trois', 'troa', 'Le nombre trois s''écrit "trois"', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-07'), 'Écris le mot : (image d''une table)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'table', 'Le mot est "table"', 1.0);

-- Objectif 8: Masculin et féminin
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 18, 'Distinguer masculin et féminin', 'التمييز بين المذكر والمؤنث', 'CE1-FR-OBJ-08', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-08'), 'Le mot "garçon" est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'masculin', 'féminin', 'les deux', 'aucun', 'Garçon est masculin', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-08'), 'Le mot "fille" est :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'masculin', 'féminin', 'les deux', 'aucun', 'Fille est féminin', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-08'), 'Quel est le féminin de "ami" ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'amie', 'Le féminin de ami est "amie"', 1.0);

-- Objectif 9: Ponctuation de base (point, virgule)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 19, 'Utiliser la ponctuation de base', 'استخدام علامات الترقيم الأساسية', 'CE1-FR-OBJ-09', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-09'), 'Quelle ponctuation termine une phrase ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'un point', 'une virgule', 'un tiret', 'rien', 'Une phrase se termine par un point', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-09'), 'Que met-on pour poser une question ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'un point', 'une virgule', 'un point d''interrogation', 'un point-virgule', 'Une question se termine par ?', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-09'), 'Complète : Bonjour_ comment vas-tu', 'SHORT_ANSWER', 'DIFFICILE', 3, ',', 'On met une virgule après bonjour', 1.0);

-- Objectif 10: Singulier et pluriel simple
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 20, 'Former le pluriel simple', 'تشكيل الجمع البسيط', 'CE1-FR-OBJ-10', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-10'), 'Quel est le pluriel de "chat" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'chat', 'chats', 'chates', 'chatx', 'Le pluriel de chat est "chats" (+ s)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-10'), 'Quel est le pluriel de "table" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'tables', 'tabless', 'tablees', 'tablex', 'Le pluriel de table est "tables"', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-FR-OBJ-10'), 'Écris au pluriel : un livre → des ___', 'SHORT_ANSWER', 'DIFFICILE', 3, 'livres', 'Le pluriel de livre est "livres"', 1.0);


-- ============================================================================
-- 🎯 FRANÇAIS CE2-CE6 : Ce fichier est un exemple détaillé
-- Pour avoir les 180 questions complètes de Français, il faut continuer
-- avec CE2, CE3, CE4, CE5, CE6 sur le même modèle
-- ============================================================================

COMMIT;

-- Message
DO $$
BEGIN
  RAISE NOTICE '✅ Import des 30 premières questions de Français (CE1) terminé !';
  RAISE NOTICE '📝 Format : Alphabet, Lecture, Grammaire, Orthographe';
  RAISE NOTICE '🎯 Reste à créer : CE2-CE6 (150 questions)';
END $$;

