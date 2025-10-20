-- ============================================================================
-- COMPLÉTER LES QUESTIONS CE6 - ATTEINDRE 30 QUESTIONS PAR MATIÈRE
-- ============================================================================
-- Structure : 10 objectifs × 3 questions (FACILE, MOYENNE, DIFFICILE) = 30 questions
-- Durée : 30 minutes par test
-- Matières : Mathématiques, Français, Arabe
-- ============================================================================

\c tarl_assessments;

\echo '╔════════════════════════════════════════════════════════════════╗'
\echo '║  COMPLÉTER QUESTIONS CE6 - 30 QUESTIONS PAR MATIÈRE           ║'
\echo '║  10 objectifs × 3 questions = 30 questions                    ║'
\echo '║  Durée : 30 minutes                                           ║'
\echo '╚════════════════════════════════════════════════════════════════╝'

-- ============================================================================
-- MATHÉMATIQUES CE6 - COMPLÉTER À 30 QUESTIONS
-- ============================================================================

\echo ''
\echo '📐 MATHÉMATIQUES CE6...'

-- Supprimer toutes les questions actuelles pour recréer proprement
DELETE FROM questions WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = (
        SELECT id FROM placement_tests WHERE level = 'CE6' AND subject = 'maths'
    )
);

-- OBJECTIF 1 : Numération et grands nombres (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Écris en chiffres : quatre mille vingt-trois', 'اكتب بالأرقام: أربعة آلاف وثلاثة وعشرون', 'SHORT_ANSWER', 'FACILE', 1, '4023', NULL, NULL, NULL, NULL, 'Quatre mille vingt-trois = 4023 (4 milliers, 0 centaine, 2 dizaines, 3 unités)', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Compare : 3,45 ... 3,5', 'قارن: 3,45 ... 3,5', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '<', '<', '>', '=', NULL, '3,45 < 3,50 car 45 centièmes < 50 centièmes', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle est la valeur du chiffre 8 dans 52 849 ?', 'ما قيمة الرقم 8 في 52 849؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, '800', '8', '80', '800', '8000', 'Le chiffre 8 est à la position des centaines = 800', 2.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-01';

-- OBJECTIF 2 : Addition et soustraction (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 456 + 278 = ?', 'احسب: 456 + 278 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '734', '456 + 278 = 734. Additionne colonne par colonne en commençant par les unités.', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 1 000 - 347 = ?', 'احسب: 1 000 - 347 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '653', '1000 - 347 = 653. Attention aux retenues !', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 5 487 + 3 926 = ?', 'احسب: 5 487 + 3 926 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '9413', '5487 + 3926 = 9413. Pense aux retenues !', 2.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-02';

-- OBJECTIF 3 : Multiplication (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 67 × 5 = ?', 'احسب: 67 × 5 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '335', '67 × 5 = (60 × 5) + (7 × 5) = 300 + 35 = 335', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 48 × 12 = ?', 'احسب: 48 × 12 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '576', '48 × 12 = (48 × 10) + (48 × 2) = 480 + 96 = 576', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 125 × 24 = ?', 'احسب: 125 × 24 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '3000', '125 × 24 = 125 × 8 × 3 = 1000 × 3 = 3000', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-03';

-- OBJECTIF 4 : Division (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 144 ÷ 12 = ?', 'احسب: 144 ÷ 12 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '12', '144 ÷ 12 = 12, car 12 × 12 = 144', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 256 ÷ 8 = ?', 'احسب: 256 ÷ 8 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '32', '256 ÷ 8 = 32', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 975 ÷ 25 = ?', 'احسب: 975 ÷ 25 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '39', '975 ÷ 25 = 39, car 25 × 39 = 975', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-04';

-- OBJECTIF 5 : Fractions (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle fraction représente 3 parts sur 8 ?', 'أي كسر يمثل 3 أجزاء من 8؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '3/8', '3/8', '8/3', '3/5', '5/8', '3 parts sur 8 = 3/8 (numérateur = parties prises, dénominateur = total)', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Simplifie la fraction 12/16', 'بسط الكسر 12/16', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '3/4', '3/4', '6/8', '2/3', '4/5', '12/16 = (12÷4)/(16÷4) = 3/4', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 1/4 + 1/2 = ? (Aide : mets au même dénominateur)', 'احسب: 1/4 + 1/2 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '3/4', '1/4 + 1/2 = 1/4 + 2/4 = 3/4', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-05';

-- OBJECTIF 6 : Nombres décimaux (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 12,5 + 3,75 = ?', 'احسب: 12,5 + 3,75 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '16.25', '12,5 + 3,75 = 12,50 + 3,75 = 16,25. Aligne les virgules !', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 8,6 - 3,25 = ?', 'احسب: 8,6 - 3,25 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '5.35', '8,60 - 3,25 = 5,35', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule : 4,5 × 2 = ?', 'احسب: 4,5 × 2 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '9', '4,5 × 2 = 9. On multiplie normalement puis place la virgule.', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

-- OBJECTIF 7 : Mesures (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Convertis : 2,5 m = ? cm', 'حول: 2,5 م = ؟ سم', 'SHORT_ANSWER', 'FACILE', 1, '250', '2,5 m = 2,5 × 100 = 250 cm (1 m = 100 cm)', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-07';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Convertis : 3 kg 250 g = ? g', 'حول: 3 كلغ و 250 غ = ؟ غ', 'SHORT_ANSWER', 'MOYENNE', 2, '3250', '3 kg 250 g = (3 × 1000) + 250 = 3250 g', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-07';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Convertis : 5,2 litres = ? centilitres', 'حول: 5,2 لتر = ؟ سنتلتر', 'SHORT_ANSWER', 'DIFFICILE', 3, '520', '5,2 L = 5,2 × 100 = 520 cL (1 L = 100 cL)', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-07';

-- OBJECTIF 8 : Géométrie (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Combien de côtés a un hexagone ?', 'كم عدد أضلاع الشكل السداسي؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '6', '4', '5', '6', '8', 'Un hexagone a 6 côtés (hexa = six en grec)', 1.0, 60
FROM objectives WHERE code = 'CE6-MATH-OBJ-08';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Un angle droit mesure combien de degrés ?', 'كم درجة تقيس الزاوية القائمة؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '90', '45', '60', '90', '180', 'Un angle droit = 90° (quart de tour)', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-08';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Combien d''axes de symétrie a un carré ?', 'كم محور تماثل للمربع؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, '4', '2', '3', '4', '8', 'Un carré a 4 axes de symétrie (2 diagonales + 2 médianes)', 2.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-08';

-- OBJECTIF 9 : Périmètre et aire (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule le périmètre d''un rectangle de longueur 8 cm et largeur 5 cm', 'احسب محيط مستطيل طوله 8 سم وعرضه 5 سم', 'SHORT_ANSWER', 'FACILE', 1, '26', 'Périmètre = 2 × (L + l) = 2 × (8 + 5) = 2 × 13 = 26 cm', 1.0, 90
FROM objectives WHERE code = 'CE6-MATH-OBJ-09';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Calcule l''aire d''un rectangle de longueur 12 cm et largeur 8 cm', 'احسب مساحة مستطيل طوله 12 سم وعرضه 8 سم', 'SHORT_ANSWER', 'MOYENNE', 2, '96', 'Aire = L × l = 12 × 8 = 96 cm²', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-09';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le périmètre d''un carré de côté 7 cm ?', 'ما محيط مربع طول ضلعه 7 سم؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '28', 'Périmètre carré = 4 × côté = 4 × 7 = 28 cm', 2.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-09';

-- OBJECTIF 10 : Résolution de problèmes (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Un bus transporte 42 élèves. Chaque rangée contient 6 élèves. Combien de rangées ?', 'تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ. كم صف؟', 'SHORT_ANSWER', 'FACILE', 1, '7', 'Nombre de rangées = 42 ÷ 6 = 7 rangées', 1.0, 120
FROM objectives WHERE code = 'CE6-MATH-OBJ-10';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Si 3 cahiers coûtent 15 dirhams, combien coûtent 5 cahiers ?', 'إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟', 'SHORT_ANSWER', 'MOYENNE', 2, '25', 'Prix 1 cahier = 15 ÷ 3 = 5 DH. Prix 5 cahiers = 5 × 5 = 25 DH', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-10';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Fatima a 120 dirhams. Elle achète un livre à 35 DH et un stylo à 8 DH. Combien reste-t-il ?', 'لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم. كم يتبقى؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '77', 'Total achats = 35 + 8 = 43 DH. Reste = 120 - 43 = 77 DH', 2.0, 150
FROM objectives WHERE code = 'CE6-MATH-OBJ-10';

\echo '✅ Mathématiques CE6 : 30 questions (10 objectifs × 3 questions)'

-- ============================================================================
-- FRANÇAIS CE6 - COMPLÉTER À 30 QUESTIONS
-- ============================================================================

\echo ''
\echo '📝 FRANÇAIS CE6...'

DELETE FROM questions WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = (
        SELECT id FROM placement_tests WHERE level = 'CE6' AND subject = 'francais'
    )
);

-- OBJECTIF 1 : Lecture et compréhension (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle est la nature du mot souligné : Le chat NOIR dort', 'ما طبيعة الكلمة المسطرة', 'MULTIPLE_CHOICE', 'FACILE', 1, 'adjectif', 'nom', 'verbe', 'adjectif', 'adverbe', 'NOIR qualifie le nom "chat", c''est un adjectif qualificatif', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le contraire de "monter" ?', 'ما عكس كلمة "monter"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'descendre', 'grimper', 'descendre', 'avancer', 'reculer', 'Le contraire de monter est descendre', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le synonyme de "content" ?', 'ما مرادف كلمة "content"؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'joyeux', 'triste', 'fâché', 'joyeux', 'calme', 'Content = joyeux (synonyme)', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-01';

-- OBJECTIF 2 : Grammaire - Nature des mots (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Dans "Elle chante bien", quel est le verbe ?', 'في "Elle chante bien"، ما الفعل؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'chante', 'Elle', 'chante', 'bien', NULL, '"chante" est le verbe (action)', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le déterminant dans : "Un enfant joue" ?', 'ما المحدد في: "Un enfant joue"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Un', 'Un', 'enfant', 'joue', NULL, '"Un" est un déterminant (article indéfini)', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle est la nature de "rapidement" dans : "Il court rapidement" ?', 'ما طبيعة "rapidement" في: "Il court rapidement"؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'adverbe', 'nom', 'verbe', 'adjectif', 'adverbe', '"rapidement" modifie le verbe "court", c''est un adverbe', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-02';

-- OBJECTIF 3 : Grammaire - Fonction des mots (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le sujet dans : "Le chien aboie" ?', 'ما الفاعل في: "Le chien aboie"؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'Le chien', 'Le chien', 'aboie', 'Le', NULL, '"Le chien" fait l''action, c''est le sujet', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le COD dans : "Paul mange une pomme" ?', 'ما المفعول به المباشر في: "Paul mange une pomme"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'une pomme', 'Paul', 'mange', 'une pomme', NULL, '"une pomme" = COD (Paul mange quoi ? → une pomme)', 1.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle est la fonction de "à sa mère" dans : "Il parle à sa mère" ?', 'ما وظيفة "à sa mère" في: "Il parle à sa mère"؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'COI', 'COD', 'COI', 'sujet', 'attribut', '"à sa mère" = COI (parler À quelqu''un)', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-03';

-- OBJECTIF 4 : Conjugaison (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Conjugue au présent : Je (finir) mon travail', 'صرف في الحاضر: Je (finir) mon travail', 'SHORT_ANSWER', 'FACILE', 1, 'finis', 'finir → je finis (présent, 2e groupe)', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Conjugue au futur : Tu (aller) à l''école', 'صرف في المستقبل: Tu (aller) à l''école', 'SHORT_ANSWER', 'MOYENNE', 2, 'iras', 'aller → tu iras (futur)', 1.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
SELECT id, 'Conjugue au passé composé : Il (finir) son travail', 'صرف في الماضي المركب: Il (finir) son travail', 'SHORT_ANSWER', 'DIFFICILE', 3, 'a fini', 'finir → il a fini (passé composé = auxiliaire avoir + participe passé)', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-04';

-- OBJECTIF 5 : Orthographe lexicale (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Comment s''écrit le nombre 20 en lettres ?', 'كيف يكتب العدد 20 بالحروف؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'vingt', 'vint', 'vain', 'vingt', 'vaingt', '20 = vingt', 1.0, 60
FROM objectives WHERE code = 'CE6-FRAN-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le pluriel de "journal" ?', 'ما جمع كلمة "journal"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'journaux', 'journals', 'journaus', 'journaux', 'journals', 'journal → journaux (-al → -aux)', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le féminin de "directeur" ?', 'ما مؤنث كلمة "directeur"؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'directrice', 'directeure', 'directrice', 'directeuse', 'directeure', 'directeur → directrice (-eur → -rice)', 2.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-05';

-- OBJECTIF 6 : Orthographe grammaticale (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Complète : Les filles sont (content)', 'أكمل: Les filles sont (content)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'contentes', 'content', 'contents', 'contente', 'contentes', '"filles" = féminin pluriel → contentes', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Complète : Ils (manger) une pomme', 'أكمل: Ils (manger) une pomme', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'mangent', 'mange', 'manges', 'mangent', 'mangeons', '"Ils" = 3e personne pluriel → mangent', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Complète : Les voitures que j''ai (voir) sont belles', 'أكمل: Les voitures que j''ai (voir) sont belles', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'vues', 'vu', 'vue', 'vus', 'vues', 'COD "que" (= les voitures) placé avant → accord : vues', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-06';

-- OBJECTIF 7 : Vocabulaire (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Que signifie le préfixe "dé-" dans "défaire" ?', 'ماذا يعني البادئة "dé-" في "défaire"؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'contraire', 'avec', 'avant', 'contraire', 'après', '"dé-" exprime l''action contraire (défaire ≠ faire)', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-07';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le sens de "bibliothèque" ?', 'ما معنى "bibliothèque"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'lieu de livres', 'magasin', 'lieu de livres', 'école', 'musée', 'biblio (livre) + thèque (lieu) = lieu où on garde des livres', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-07';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel mot appartient au champ lexical de la mer ?', 'أي كلمة تنتمي للحقل المعجمي للبحر؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'vague', 'montagne', 'forêt', 'vague', 'plaine', '"vague" fait partie du champ lexical de la mer', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-07';

-- OBJECTIF 8 : Expression écrite (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle phrase est correctement ponctuée ?', 'أي جملة مرقمة بشكل صحيح؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'Bonjour, comment vas-tu ?', 'Bonjour comment vas-tu', 'Bonjour, comment vas-tu ?', 'Bonjour comment, vas-tu ?', NULL, 'Virgule après "Bonjour" et ? à la fin de la question', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-08';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle phrase exprime une ordre ?', 'أي جملة تعبر عن أمر؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Range ta chambre !', 'Il fait beau.', 'Quel temps fait-il ?', 'Range ta chambre !', 'J''aime lire.', 'Phrase impérative = ordre : "Range ta chambre !"', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-08';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle phrase contient une métaphore ?', 'أي جملة تحتوي على استعارة؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'Cet homme est un lion.', 'Il court vite.', 'Elle chante bien.', 'Cet homme est un lion.', 'Le ciel est bleu.', '"Cet homme est un lion" = métaphore (comparaison sans "comme")', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-08';

-- OBJECTIF 9 : Analyse littéraire (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quel est le genre du texte "Il était une fois..." ?', 'ما نوع النص "Il était une fois..."؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'conte', 'poésie', 'théâtre', 'conte', 'article', '"Il était une fois" est la formule d''ouverture d''un conte', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-09';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Dans une histoire, le personnage principal s''appelle :',  'في قصة، الشخصية الرئيسية تسمى:', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'le héros', 'le narrateur', 'l''auteur', 'le héros', 'le lecteur', 'Le personnage principal = le héros ou l''héroïne', 1.0, 90
FROM objectives WHERE code = 'CE6-FRAN-OBJ-09';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle est la morale d''une fable ?', 'ما الحكمة من حكاية؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'la leçon à tirer', 'le début', 'le titre', 'la leçon à tirer', 'les personnages', 'La morale = la leçon, l''enseignement que l''on tire de l''histoire', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-09';

-- OBJECTIF 10 : Poésie et figures de style (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Combien de vers y a-t-il dans un quatrain ?', 'كم بيتا في الرباعية؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '4', '2', '3', '4', '6', 'Un quatrain = 4 vers (quatr- = quatre)', 1.0, 60
FROM objectives WHERE code = 'CE6-FRAN-OBJ-10';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Quelle figure de style dans : "La mer chante" ?', 'أي بديع في: "La mer chante"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'personnification', 'comparaison', 'métaphore', 'personnification', 'hyperbole', 'Donner des caractéristiques humaines à la mer = personnification', 1.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-10';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'Qu''est-ce qu''une rime ?', 'ما القافية؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'répétition de sons', 'un vers', 'un mot', 'répétition de sons', 'une strophe', 'La rime = répétition de sons en fin de vers', 2.0, 120
FROM objectives WHERE code = 'CE6-FRAN-OBJ-10';

\echo '✅ Français CE6 : 30 questions (10 objectifs × 3 questions)'

-- ============================================================================
-- ARABE CE6 - COMPLÉTER À 30 QUESTIONS
-- ============================================================================

\echo ''
\echo '📚 ARABE CE6...'

DELETE FROM questions WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = (
        SELECT id FROM placement_tests WHERE level = 'CE6' AND subject = 'arabe'
    )
);

-- OBJECTIF 1 : القراءة Lecture fluide (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما حركة الحرف الأول في كلمة "كِتَاب" ؟', 'Quelle voyelle porte la première lettre de "kitab" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'كسرة', 'فتحة', 'ضمة', 'كسرة', 'سكون', 'كِتاب - الكاف مكسورة', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'كم حرفا في كلمة "مَدْرَسَة" ؟', 'Combien de lettres dans le mot "madrasa" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '5', '4', '5', '6', '7', 'مدرسة: م-د-ر-س-ة = 5 حروف', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'كيف تُقرأ كلمة "الْمُعَلِّمُ" ؟', 'Comment lire le mot "al-mouallim" ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'المُعَلِّمُ', 'المَعَلِّمُ', 'المُعَلِّمُ', 'المُعْلِمُ', 'المُعَلِّمِ', 'الْمُعَلِّمُ - الميم الأولى مضمومة والثانية مشددة', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-01';

-- OBJECTIF 2 : الفهم Compréhension de texte (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما معنى كلمة "جَمِيل" ؟', 'Que signifie le mot "جميل" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'beau', 'laid', 'beau', 'grand', 'petit', 'جميل = beau, belle', 1.0, 60
FROM objectives WHERE code = 'CE6-ARAB-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما عكس كلمة "كَبِير" ؟', 'Quel est le contraire de "كبير" (grand) ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'صَغِير', 'جَمِيل', 'قَبِيح', 'صَغِير', 'طَوِيل', 'كبير (grand) ≠ صغير (petit)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'اقرأ: "ذَهَبَ أَحْمَدُ إِلَى المَدْرَسَةِ". أَيْنَ ذَهَبَ أَحْمَدُ ؟', 'Lis: "Ahmed est allé à l''école". Où est allé Ahmed ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'المَدْرَسَة', 'البَيْت', 'السُّوق', 'المَدْرَسَة', 'الحَدِيقَة', 'ذهب أحمد إلى المدرسة', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-02';

-- OBJECTIF 3 : النحو Grammaire (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما نوع كلمة "مُحَمَّد" في جملة "مُحَمَّدٌ تِلْمِيذٌ" ؟', 'Quelle est la nature de "Mohammed" dans "Mohammed est élève" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'مُبْتَدَأ', 'فِعْل', 'حَرْف', 'مُبْتَدَأ', 'خَبَر', 'محمد = المبتدأ (sujet nominal)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما الفاعل في جملة "كَتَبَ الوَلَدُ الدَّرْسَ" ؟', 'Quel est le sujet dans "L''enfant a écrit la leçon" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'الوَلَدُ', 'كَتَبَ', 'الوَلَدُ', 'الدَّرْسَ', NULL, 'الولد = الفاعل (qui a fait l''action)', 1.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما المفعول به في "أَكَلَ أَحْمَدُ التُّفَّاحَةَ" ؟', 'Quel est le COD dans "Ahmed a mangé la pomme" ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'التُّفَّاحَةَ', 'أَكَلَ', 'أَحْمَدُ', 'التُّفَّاحَةَ', NULL, 'التفاحة = المفعول به (COD)', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-03';

-- OBJECTIF 4 : الصرف Conjugaison (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'صرّف الفعل "كَتَبَ" مع الضمير "هُوَ" في الماضي', 'Conjugue "كتب" avec "il" au passé', 'MULTIPLE_CHOICE', 'FACILE', 1, 'كَتَبَ', 'يَكْتُبُ', 'كَتَبَ', 'كَتَبْتُ', 'كَتَبْنَا', 'هو كَتَبَ (il a écrit)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'صرّف الفعل "قَرَأَ" مع الضمير "أَنَا" في الماضي', 'Conjugue "قرأ" avec "je" au passé', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'قَرَأْتُ', 'قَرَأَ', 'أَقْرَأُ', 'قَرَأْتُ', 'قَرَأْنَا', 'أنا قرأتُ (j''ai lu)', 1.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'صرّف الفعل "ذَهَبَ" مع الضمير "هُمْ" في المضارع', 'Conjugue "ذهب" avec "ils" au présent', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'يَذْهَبُونَ', 'ذَهَبُوا', 'يَذْهَبُ', 'يَذْهَبُونَ', 'ذَهَبْتُ', 'هم يذهبون (ils vont)', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-04';

-- OBJECTIF 5 : الإملاء Vocabulaire (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما معنى كلمة "مَاء" باللغة الفرنسية ؟', 'Que signifie "ماء" en français ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'eau', 'air', 'terre', 'eau', 'feu', 'ماء = eau', 1.0, 60
FROM objectives WHERE code = 'CE6-ARAB-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما جمع كلمة "كِتَاب" ؟', 'Quel est le pluriel de "كتاب" (livre) ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'كُتُب', 'كِتَابَان', 'كُتُب', 'كَتَبَ', 'كِتَابَات', 'كتاب → كتب (pluriel irrégulier)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما مؤنث كلمة "مُعَلِّم" ؟', 'Quel est le féminin de "معلم" (enseignant) ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'مُعَلِّمَة', 'مُعَلِّم', 'مُعَلِّمَة', 'مُعَلِّمُون', 'مُعَلِّمِين', 'معلم → معلمة (ajout du ة pour le féminin)', 2.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-05';

-- OBJECTIF 6 : الإملاء Orthographe (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'كيف تُكتب الهمزة في كلمة "سَأَلَ" ؟', 'Comment écrire le hamza dans "سأل" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'على السطر', 'على الألف', 'على السطر', 'على الواو', 'على الياء', 'سأل - الهمزة على السطر', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'أي كلمة مكتوبة بشكل صحيح ؟', 'Quel mot est correctement écrit ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'قَرَأَ', 'قَرَا', 'قَرَء', 'قَرَأَ', 'قَرَعَ', 'قرأ (il a lu) - avec همزة على الألف', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'كيف تُكتب الهمزة في كلمة "مَسْؤُول" ؟', 'Comment écrire le hamza dans "masoul" (responsable) ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'على الواو', 'على الألف', 'على الياء', 'على الواو', 'على السطر', 'مسؤول - الهمزة على الواو', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-06';

-- OBJECTIF 7 : التعبير Expression écrite (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما علامة الترقيم في نهاية الجملة الخبرية ؟', 'Quel signe de ponctuation à la fin d''une phrase déclarative ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'نقطة (.)', 'فاصلة (،)', 'نقطة (.)', 'علامة استفهام (؟)', 'علامة تعجب (!)', 'الجملة الخبرية تنتهي بنقطة', 1.0, 60
FROM objectives WHERE code = 'CE6-ARAB-OBJ-07';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما نوع الجملة "اذْهَبْ إِلَى المَدْرَسَةِ" ؟', 'Quel type de phrase: "Va à l''école" ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'جملة أمر', 'جملة خبرية', 'جملة استفهامية', 'جملة أمر', 'جملة تعجبية', 'اذهب = فعل أمر → جملة أمر (phrase impérative)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-07';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'أي جملة تحتوي على تشبيه ؟', 'Quelle phrase contient une comparaison ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'مُحَمَّدٌ كَالأَسَدِ', 'مُحَمَّدٌ تِلْمِيذٌ', 'الشَّمْسُ مُشْرِقَةٌ', 'مُحَمَّدٌ كَالأَسَدِ', 'السَّمَاءُ زَرْقَاءُ', 'محمد كالأسد (comme un lion) = تشبيه (comparaison)', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-07';

-- OBJECTIF 8 : الشعر Poésie et rhétorique (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما اسم الجملة الشعرية ؟', 'Comment appelle-t-on un vers de poésie ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'بَيْت', 'جُملة', 'بَيْت', 'كَلِمَة', 'فِقْرَة', 'الجملة الشعرية = البيت', 1.0, 60
FROM objectives WHERE code = 'CE6-ARAB-OBJ-08';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما اسم نهاية البيت الشعري ؟', 'Comment appelle-t-on la fin d''un vers ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'قَافِيَة', 'بَدَايَة', 'وَسَط', 'قَافِيَة', 'عَجُز', 'نهاية البيت = القافية (la rime)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-08';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'كم بيتا في الرباعية ؟', 'Combien de vers dans un quatrain ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, '4', '2', '3', '4', '6', 'الرباعية = 4 أبيات', 2.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-08';

-- OBJECTIF 9 : النصوص الدينية Textes religieux (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'كم عدد سور القرآن الكريم ؟', 'Combien de sourates dans le Coran ?', 'MULTIPLE_CHOICE', 'FACILE', 1, '114', '100', '110', '114', '120', 'القرآن الكريم يحتوي على 114 سورة', 1.0, 60
FROM objectives WHERE code = 'CE6-ARAB-OBJ-09';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما اسم أقصر سورة في القرآن ؟', 'Quelle est la plus courte sourate du Coran ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'الكَوْثَر', 'الفاتحة', 'الإخلاص', 'الكَوْثَر', 'الناس', 'أقصر سورة = الكوثر (3 آيات)', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-09';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما معنى "بِسْمِ اللهِ الرَّحْمَنِ الرَّحِيمِ" ؟', 'Que signifie "Bismillah ar-Rahman ar-Rahim" ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'Au nom d''Allah', 'Louange à Allah', 'Allah est Grand', 'Au nom d''Allah', 'Il n''y a qu''Allah', 'بسم الله = Au nom d''Allah, le Tout Miséricordieux, le Très Miséricordieux', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-09';

-- OBJECTIF 10 : الثقافة العربية Culture arabe (3 questions)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما عاصمة المغرب ؟', 'Quelle est la capitale du Maroc ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'الرِّبَاط', 'الدَّارُ البَيْضَاء', 'الرِّبَاط', 'فَاس', 'مَرَّاكُش', 'عاصمة المغرب = الرباط (Rabat)', 1.0, 60
FROM objectives WHERE code = 'CE6-ARAB-OBJ-10';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'ما اسم اللغة الوطنية الثانية في المغرب ؟', 'Quelle est la deuxième langue nationale du Maroc ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'الأَمَازِيغِيَّة', 'الفَرَنْسِيَّة', 'الإِنْجْلِيزِيَّة', 'الأَمَازِيغِيَّة', 'الإِسْبَانِيَّة', 'اللغتان الرسميتان في المغرب: العربية والأمازيغية', 1.0, 90
FROM objectives WHERE code = 'CE6-ARAB-OBJ-10';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
SELECT id, 'من هو شاعر "ألف ليلة وليلة" ؟', 'Qui est l''auteur des "Mille et Une Nuits" ?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'مجهول', 'أبو القاسم الشابي', 'أحمد شوقي', 'مجهول', 'المتنبي', 'ألف ليلة وليلة - مؤلف مجهول (auteur anonyme)', 2.0, 120
FROM objectives WHERE code = 'CE6-ARAB-OBJ-10';

\echo '✅ Arabe CE6 : 30 questions (10 objectifs × 3 questions)'

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

\echo ''
\echo '╔════════════════════════════════════════════════════════════════╗'
\echo '║  VÉRIFICATION FINALE                                          ║'
\echo '╚════════════════════════════════════════════════════════════════╝'
\echo ''

-- Statistiques finales
SELECT 
    t.subject AS "Matière",
    COUNT(DISTINCT o.id) AS "Objectifs",
    COUNT(q.id) AS "Questions",
    t.duration_minutes AS "Durée (min)"
FROM placement_tests t
JOIN objectives o ON o.placement_test_id = t.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE t.level = 'CE6'
GROUP BY t.subject, t.duration_minutes
ORDER BY t.subject;

\echo ''
\echo '╔════════════════════════════════════════════════════════════════╗'
\echo '║  ✅ IMPORT TERMINÉ AVEC SUCCÈS !                              ║'
\echo '║                                                                ║'
\echo '║  📊 3 matières × 10 objectifs × 3 questions = 90 questions    ║'
\echo '║  ⏱  Durée : 30 minutes par test                               ║'
\echo '║  🎯 Structure TARL V2 respectée                               ║'
\echo '╚════════════════════════════════════════════════════════════════╝'

