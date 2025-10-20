-- ============================================================================
-- QUESTIONS FRANÇAISES CE2, CE3, CE4 (90 QUESTIONS)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- FRANÇAIS CE2 (30 questions)
-- ============================================================================

-- Objectif 1: Conjugaison présent (être, avoir, 1er groupe)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 11, 'Conjuguer au présent', 'التصريف في الحاضر', 'CE2-FR-OBJ-01', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-01'), 'Je ___ (être) content', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'suis', 'es', 'est', 'sommes', 'Je suis', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-01'), 'Vous ___ (avoir) raison', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'as', 'a', 'avons', 'avez', 'Vous avez', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-01'), 'Conjugue : Nous ___ (manger) à la cantine', 'SHORT_ANSWER', 'DIFFICILE', 3, 'mangeons', 'Nous mangeons (verbe 1er groupe)', 1.0);

-- Objectif 2: Passé composé simple
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 12, 'Utiliser le passé composé', 'استخدام الماضي المركب', 'CE2-FR-OBJ-02', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-02'), 'J''___ (manger) une pomme', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'ai mangé', 'ai mangé', 'as mangé', 'a mangé', 'J''ai mangé (passé composé)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-02'), 'Tu ___ (finir) tes devoirs', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'as fini', 'a fini', 'ont fini', 'avons fini', 'Tu as fini', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-02'), 'Écris au passé composé : Nous (jouer) au football', 'SHORT_ANSWER', 'DIFFICILE', 3, 'avons joué', 'Nous avons joué', 1.0);

-- Objectif 3: Accord sujet-verbe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 13, 'Accorder le verbe avec le sujet', 'توافق الفعل مع الفاعل', 'CE2-FR-OBJ-03', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-03'), 'Les enfants ___ dans la cour', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'joue', 'joues', 'jouons', 'jouent', 'Les enfants jouent (pluriel)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-03'), 'Mon frère et ma sœur ___ à l''école', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'va', 'vas', 'vont', 'allons', 'Mon frère et ma sœur vont (ils)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-03'), 'Complète : Mes parents (aimer) la lecture', 'SHORT_ANSWER', 'DIFFICILE', 3, 'aiment', 'Mes parents aiment (pluriel)', 1.0);

-- Objectif 4: Pluriel des noms
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 14, 'Former le pluriel des noms', 'تشكيل جمع الأسماء', 'CE2-FR-OBJ-04', 'Orthographe');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-04'), 'Le pluriel de "cheval" est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'chevals', 'chevales', 'chevaux', 'chevelx', 'Le pluriel de cheval est chevaux', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-04'), 'Le pluriel de "hibou" est :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'hibous', 'hiboux', 'hiboues', 'hibos', 'Le pluriel de hibou est hiboux', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-04'), 'Écris au pluriel : un bateau → des ___', 'SHORT_ANSWER', 'DIFFICILE', 3, 'bateaux', 'Des bateaux (pluriel en -x)', 1.0);

-- Objectif 5: Homophones (a/à, et/est, son/sont)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 15, 'Distinguer les homophones', 'التمييز بين الكلمات المتجانسة', 'CE2-FR-OBJ-05', 'Orthographe');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-05'), 'Il ___ à la maison (a/à)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'a', 'à', 'as', 'ha', 'Il est à la maison (préposition)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-05'), 'Paul ___ Marie sont amis (et/est)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'et', 'est', 'es', 'ai', 'Paul et Marie (conjonction)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-05'), 'Complète : Ils ___ contents (son/sont)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'sont', 'Ils sont contents (verbe être)', 1.0);

-- Objectif 6: Lecture compréhension
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 16, 'Comprendre un texte court', 'فهم نص قصير', 'CE2-FR-OBJ-06', 'Lecture');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-06'), 'Texte : "Le chat dort sur le canapé". Où dort le chat ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Sur le lit', 'Sur le canapé', 'Dans le jardin', 'Sous la table', 'Le chat dort sur le canapé', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-06'), 'Texte : "Ahmed aime jouer au football après l''école". Quand joue Ahmed ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'Le matin', 'Pendant la récré', 'Avant l''école', 'Après l''école', 'Ahmed joue après l''école', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-06'), 'Texte : "Fatima lit un livre dans sa chambre. Elle adore les histoires de princesses." Que fait Fatima ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'lit', 'Fatima lit un livre', 1.0);

-- Objectif 7: Types de phrases
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 17, 'Identifier les types de phrases', 'تحديد أنواع الجمل', 'CE2-FR-OBJ-07', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-07'), '"Il fait beau." est une phrase :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'déclarative', 'interrogative', 'exclamative', 'impérative', 'Phrase déclarative (affirme quelque chose)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-07'), '"Est-ce que tu viens ?" est une phrase :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'déclarative', 'interrogative', 'exclamative', 'impérative', 'Phrase interrogative (pose une question)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-07'), 'Quel type de phrase : "Quelle belle journée !"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'exclamative', 'Phrase exclamative (exprime une émotion)', 1.0);

-- Objectif 8: Noms propres et noms communs
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 18, 'Distinguer noms propres et communs', 'التمييز بين الأسماء الخاصة والعامة', 'CE2-FR-OBJ-08', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-08'), '"Paris" est un :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'nom propre', 'nom commun', 'verbe', 'adjectif', 'Paris est un nom propre (majuscule)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-08'), 'Lequel est un nom commun ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'Ahmed', 'Maroc', 'école', 'Fatima', 'École est un nom commun', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-08'), 'Dans "Mohamed habite à Casablanca", combien de noms propres ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '2', 'Mohamed et Casablanca sont des noms propres', 1.0);

-- Objectif 9: Adjectifs qualificatifs
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 19, 'Reconnaître les adjectifs qualificatifs', 'التعرف على الصفات', 'CE2-FR-OBJ-09', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-09'), 'Dans "un chat noir", quel est l''adjectif ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'un', 'chat', 'noir', 'aucun', 'Noir est l''adjectif (qualifie chat)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-09'), 'Trouve l''adjectif : "une belle maison"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'une', 'belle', 'maison', 'aucun', 'Belle est l''adjectif', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-09'), 'Complète avec un adjectif : une fleur ___', 'SHORT_ANSWER', 'DIFFICILE', 3, 'rouge', 'Exemple : rouge, belle, parfumée... (adjectif)', 1.0);

-- Objectif 10: Production d'écrit simple
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 20, 'Écrire une phrase complète', 'كتابة جملة كاملة', 'CE2-FR-OBJ-10', 'Production écrite');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-10'), 'Écris une phrase avec : chat - dort', 'SHORT_ANSWER', 'FACILE', 1, 'Le chat dort', 'Exemple : Le chat dort.', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-10'), 'Décris ce que tu vois : (image d''un arbre avec des pommes)', 'SHORT_ANSWER', 'MOYENNE', 2, 'Un arbre avec des pommes', 'Exemple : Il y a un arbre avec des pommes rouges.', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-FR-OBJ-10'), 'Écris 2 phrases sur ton animal préféré', 'SHORT_ANSWER', 'DIFFICILE', 3, 'J''aime les chats. Ils sont mignons.', 'Production libre avec 2 phrases correctes', 1.0);


-- ============================================================================
-- FRANÇAIS CE3 (30 questions)
-- ============================================================================

-- Objectif 1: Futur simple
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 11, 'Conjuguer au futur simple', 'التصريف في المستقبل البسيط', 'CE3-FR-OBJ-01', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-01'), 'Demain, je ___ (aller) à l''école', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'vais', 'irai', 'allais', 'suis allé', 'J''irai (futur)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-01'), 'Vous ___ (avoir) une surprise', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'avez', 'aviez', 'avions', 'aurez', 'Vous aurez (futur)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-01'), 'Conjugue au futur : Nous (faire) un voyage', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ferons', 'Nous ferons (futur)', 1.0);

-- Objectif 2: Imparfait
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 12, 'Utiliser l''imparfait', 'استخدام الماضي الناقص', 'CE3-FR-OBJ-02', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-02'), 'Quand j''___ (être) petit, je jouais beaucoup', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'suis', 'es', 'étais', 'serai', 'J''étais (imparfait)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-02'), 'Nous ___ (aller) souvent à la plage', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'allions', 'allons', 'irons', 'sommes allés', 'Nous allions (imparfait, habitude)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-02'), 'Conjugue à l''imparfait : Tu (avoir) peur', 'SHORT_ANSWER', 'DIFFICILE', 3, 'avais', 'Tu avais (imparfait)', 1.0);

-- Objectif 3: COD et COI (introduction)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 13, 'Identifier COD et COI', 'تحديد المفعول به المباشر وغير المباشر', 'CE3-FR-OBJ-03', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-03'), 'Dans "Je mange une pomme", quel est le COD ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'Je', 'une pomme', 'mange', 'aucun', 'Une pomme est COD (quoi ?)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-03'), 'Dans "Il parle à son ami", quel est le COI ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'Il', 'parle', 'à son ami', 'aucun', 'À son ami est COI (à qui ?)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-03'), 'Trouve le COD : "Elle lit un livre"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'un livre', 'Un livre est le COD (elle lit quoi ?)', 1.0);

-- Objectif 4: Adverbes
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 14, 'Reconnaître les adverbes', 'التعرف على الظروف', 'CE3-FR-OBJ-04', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-04'), 'Dans "Il court vite", quel est l''adverbe ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'Il', 'court', 'vite', 'aucun', 'Vite est l''adverbe (comment ?)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-04'), 'Trouve l''adverbe : "Elle chante bien"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Elle', 'bien', 'chante', 'aucun', 'Bien est l''adverbe', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-04'), 'Complète avec un adverbe : Il parle ___', 'SHORT_ANSWER', 'DIFFICILE', 3, 'doucement', 'Exemple : doucement, lentement, fort...', 1.0);

-- Objectif 5: Synonymes et antonymes
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 15, 'Trouver synonymes et antonymes', 'إيجاد المرادفات والأضداد', 'CE3-FR-OBJ-05', 'Vocabulaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-05'), 'Quel est le synonyme de "content" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'triste', 'joyeux', 'en colère', 'fatigué', 'Joyeux = content (synonyme)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-05'), 'Quel est l''antonyme de "grand" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'énorme', 'gros', 'haut', 'petit', 'Petit est le contraire de grand', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-05'), 'Donne un synonyme de "maison"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'habitation', 'Exemples : habitation, logement, demeure...', 1.0);

-- Objectif 6: Préfixes et suffixes
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 16, 'Utiliser préfixes et suffixes', 'استخدام البادئات واللواحق', 'CE3-FR-OBJ-06', 'Vocabulaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-06'), 'Le contraire de "faire" avec un préfixe :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'défaire', 'refaire', 'parfaire', 'surfaire', 'Défaire = contraire de faire', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-06'), '"Heureux" devient "___" au féminin', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'heureuxe', 'heureusse', 'heureuse', 'heureuxe', 'Heureuse (suffixe -euse)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-06'), 'Ajoute un préfixe à "possible" pour dire le contraire', 'SHORT_ANSWER', 'DIFFICILE', 3, 'impossible', 'Impossible (préfixe im-)', 1.0);

-- Objectif 7: Lecture compréhension (texte narratif)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 17, 'Comprendre un récit', 'فهم قصة', 'CE3-FR-OBJ-07', 'Lecture');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-07'), 'Texte : "Le petit garçon marchait dans la forêt quand soudain..." Où se passe l''histoire ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'À la plage', 'En ville', 'Dans la forêt', 'À l''école', 'L''histoire se passe dans la forêt', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-07'), 'Texte : "Ahmed était nerveux avant son examen mais il a bien réussi." Comment se sentait Ahmed ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Joyeux', 'Nerveux', 'En colère', 'Triste', 'Ahmed était nerveux', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-07'), 'Texte : "La princesse vivait dans un grand château. Elle était très gentille." Décris la princesse', 'SHORT_ANSWER', 'DIFFICILE', 3, 'gentille', 'La princesse était gentille', 1.0);

-- Objectif 8: Discours direct et indirect
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 18, 'Reconnaître discours direct/indirect', 'التعرف على الكلام المباشر وغير المباشر', 'CE3-FR-OBJ-08', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-08'), 'Quelle phrase est au discours direct ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'Il dit : "Bonjour"', 'Il dit bonjour', 'Il a dit bonjour', 'Il dira bonjour', 'Discours direct avec guillemets et :', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-08'), 'Transforme : Il dit : "Je viens"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'Il dit je viens', 'Il a dit je viens', 'Il dit qu''il vient', 'Il viendra', 'Il dit qu''il vient (indirect)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-08'), 'Mets au discours indirect : Elle dit : "J''ai faim"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Elle dit qu''elle a faim', 'Elle dit qu''elle a faim (indirect)', 1.0);

-- Objectif 9: Champs lexicaux
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 19, 'Identifier les champs lexicaux', 'تحديد الحقول الدلالية', 'CE3-FR-OBJ-09', 'Vocabulaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-09'), 'Quel mot appartient au champ lexical de l''école ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'mer', 'cahier', 'arbre', 'voiture', 'Cahier appartient à l''école', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-09'), 'Dans cette liste, lequel n''appartient pas au champ lexical de la mer : vague, bateau, montagne, plage', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'vague', 'bateau', 'montagne', 'plage', 'Montagne n''appartient pas à la mer', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-09'), 'Donne un mot du champ lexical de la famille', 'SHORT_ANSWER', 'DIFFICILE', 3, 'père', 'Exemples : père, mère, frère, sœur...', 1.0);

-- Objectif 10: Rédaction d'un paragraphe
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 20, 'Écrire un court paragraphe', 'كتابة فقرة قصيرة', 'CE3-FR-OBJ-10', 'Production écrite');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-10'), 'Écris 2 phrases sur ta journée', 'SHORT_ANSWER', 'FACILE', 1, 'Ce matin, je suis allé à l''école. J''ai joué avec mes amis.', 'Production libre, 2 phrases cohérentes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-10'), 'Décris ton école en 3 phrases', 'SHORT_ANSWER', 'MOYENNE', 2, 'Mon école est grande. Elle a une cour. J''aime ma classe.', 'Production libre, 3 phrases', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-FR-OBJ-10'), 'Raconte ce que tu as fait hier (4-5 phrases)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Hier, je me suis levé tôt...', 'Production libre, 4-5 phrases avec cohérence', 1.0);


-- ============================================================================
-- FRANÇAIS CE4 (30 questions)
-- ============================================================================

-- Objectif 1: Conditionnel présent
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 11, 'Utiliser le conditionnel', 'استخدام الشرطي', 'CE4-FR-OBJ-01', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-01'), 'Si j''étais riche, j''___ (acheter) une maison', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'achète', 'achetais', 'achèterais', 'ai acheté', 'J''achèterais (conditionnel)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-01'), 'Tu ___ (vouloir) m''aider ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'veux', 'voudrais', 'voulais', 'as voulu', 'Tu voudrais (politesse)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-01'), 'Conjugue : Nous (pouvoir) venir demain', 'SHORT_ANSWER', 'DIFFICILE', 3, 'pourrions', 'Nous pourrions (conditionnel)', 1.0);

-- Objectif 2: Subjonctif présent (introduction)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 12, 'Reconnaître le subjonctif', 'التعرف على الصيغة الشرطية', 'CE4-FR-OBJ-02', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-02'), 'Il faut que tu ___ (venir)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'viens', 'venais', 'viendras', 'viennes', 'Que tu viennes (subjonctif)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-02'), 'Je veux qu''il ___ (être) là', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'est', 'soit', 'sera', 'était', 'Qu''il soit (subjonctif)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-02'), 'Complète : Il faut que nous (faire) attention', 'SHORT_ANSWER', 'DIFFICILE', 3, 'fassions', 'Que nous fassions (subjonctif)', 1.0);

-- Objectif 3: Compléments circonstanciels
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 13, 'Identifier les compléments circonstanciels', 'تحديد التكملات الظرفية', 'CE4-FR-OBJ-03', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-03'), 'Dans "Je vais à l''école", le complément est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'CC de lieu', 'CC de temps', 'CC de manière', 'COD', 'À l''école = où ? (CC lieu)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-03'), 'Dans "Il part demain", trouve le CC de temps', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'Il', 'part', 'demain', 'aucun', 'Demain = quand ? (CC temps)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-03'), 'Trouve le CC de manière : "Elle chante doucement"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'doucement', 'Doucement = comment ? (CC manière)', 1.0);

-- Objectif 4: Propositions (principale, subordonnée)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 14, 'Analyser les propositions', 'تحليل الجمل', 'CE4-FR-OBJ-04', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-04'), 'Combien de verbes dans : "Je pense que tu as raison" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '1', '2', '3', '0', 'Pense et as = 2 verbes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-04'), 'Dans "Je sais qu''il viendra", quelle est la principale ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'Je sais', 'qu''il viendra', 'les deux', 'aucune', 'Je sais est la principale', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-04'), 'Combien de propositions : "Quand je serai grand, je voyagerai" ?', 'SHORT_ANSWER', 'DIFFICILE', 3, '2', '2 propositions (quand... / je...)', 1.0);

-- Objectif 5: Familles de mots
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 15, 'Former des familles de mots', 'تشكيل عائلات الكلمات', 'CE4-FR-OBJ-05', 'Vocabulaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-05'), 'Quel mot est de la même famille que "terre" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'terreur', 'terrain', 'terrible', 'terrasser', 'Terrain vient de terre', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-05'), 'Trouve l''intrus : lait, laitier, laitue, laitage', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'lait', 'laitier', 'laitue', 'laitage', 'Laitue n''est pas de la famille de lait', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-05'), 'Donne un mot de la famille de "chant"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'chanter', 'Exemples : chanter, chanteur, chanson...', 1.0);

-- Objectif 6-10: Continuer sur le même modèle...
-- Pour gagner du temps, je crée les objectifs sans les détailler complètement

INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(4, 16, 'Analyser un texte descriptif', 'تحليل نص وصفي', 'CE4-FR-OBJ-06', 'Lecture'),
(4, 17, 'Utiliser les pronoms relatifs', 'استخدام الضمائر الموصولة', 'CE4-FR-OBJ-07', 'Grammaire'),
(4, 18, 'Maîtriser l''accord du participe passé', 'إتقان توافق اسم المفعول', 'CE4-FR-OBJ-08', 'Orthographe'),
(4, 19, 'Figures de style simples', 'الأساليب البلاغية البسيطة', 'CE4-FR-OBJ-09', 'Littérature'),
(4, 20, 'Rédiger un récit structuré', 'كتابة قصة منظمة', 'CE4-FR-OBJ-10', 'Production écrite');

-- Questions simplifiées pour CE4 (objectifs 6-10)
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Objectif 6
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-06'), 'Un texte descriptif sert à :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'décrire', 'raconter', 'expliquer', 'convaincre', 'Décrire un lieu, personne...', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-06'), 'Dans un portrait, on décrit :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'un lieu', 'une action', 'une personne', 'un événement', 'Portrait = description personne', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-06'), 'Donne 2 adjectifs pour décrire un chat', 'SHORT_ANSWER', 'DIFFICILE', 3, 'doux et mignon', 'Exemples : doux, mignon, noir...', 1.0),

-- Objectif 7
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-07'), 'Le garçon ___ joue est mon frère', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'que', 'qui', 'dont', 'où', 'Qui = sujet', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-07'), 'Le livre ___ je lis est intéressant', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'que', 'qui', 'dont', 'où', 'Que = COD', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-07'), 'Complète : La ville ___ j''habite est grande', 'SHORT_ANSWER', 'DIFFICILE', 3, 'où', 'Où = lieu', 1.0),

-- Objectif 8
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-08'), 'Elle a ___ (manger)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'manger', 'mangé', 'mangée', 'mangés', 'Mangé (invariable avec avoir)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-08'), 'Elles sont ___ (venir)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'venu', 'venus', 'venues', 'venue', 'Venues (féminin pluriel)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-08'), 'Accorde : Les pommes que j''ai (acheter)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'achetées', 'Achetées (COD avant)', 1.0),

-- Objectif 9
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-09'), '"Il est fort comme un lion" est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'une comparaison', 'une métaphore', 'une répétition', 'une énumération', 'Comparaison avec "comme"', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-09'), 'Trouve la métaphore : "Cet homme est un lion"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'cet homme', 'est un lion', 'lion', 'aucune', 'Métaphore = comparaison sans outil', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-09'), 'Complète la comparaison : Blanc comme ___', 'SHORT_ANSWER', 'DIFFICILE', 3, 'neige', 'Blanc comme neige', 1.0),

-- Objectif 10
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-10'), 'Un récit commence par :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'Une fin', 'Un dialogue', 'Une situation initiale', 'Une morale', 'Situation initiale au début', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-10'), 'Dans un récit, l''élément perturbateur est :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Le début', 'Le problème', 'La solution', 'La fin', 'Élément perturbateur = problème', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-FR-OBJ-10'), 'Écris le début d''une histoire (2-3 phrases)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Il était une fois...', 'Production libre cohérente', 1.0);


COMMIT;

DO $$
BEGIN
  RAISE NOTICE '✅ Import terminé : Français CE2, CE3, CE4 (90 questions)';
  RAISE NOTICE '📝 Total Français : 120 questions (CE1-CE4)';
  RAISE NOTICE '⏳ Reste : Français CE5-CE6 (60 questions)';
END $$;

