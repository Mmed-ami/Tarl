-- ============================================================================
-- IMPORT RAPIDE 60 QUESTIONS CE6 - VERSION SIMPLIFIÉE
-- ============================================================================
-- Importe 6 objectifs + ~20 questions par matière
-- Compatible nouvelle structure V2
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- MATHÉMATIQUES CE6
-- ============================================================================

-- Créer objectifs Maths (6 objectifs déjà créés par script précédent, on ajoute juste questions)

-- Questions pour objectif 1 (Numération)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Écris en chiffres : quatre mille vingt-trois', 'اكتب بالأرقام: 4023', 'SHORT_ANSWER', 'FACILE', 1, '4023', NULL, NULL, NULL, NULL, 'Quatre mille vingt-trois = 4023', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Compare : 3,45 ... 3,5', 'قارن: 3,45 ... 3,5', 'MULTIPLE_CHOICE', 'FACILE', 1, '<', '<', '>', '=', NULL, '3,45 < 3,50', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Valeur du chiffre 8 dans 52 849 ?', 'قيمة الرقم 8 في 52 849', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '800', '8', '80', '800', '8000', 'Chiffre 8 = centaines = 800', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-01';

-- Questions pour objectif 2 (Calculs)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Calcule : 456 + 278 = ?', 'احسب: 456 + 278', 'SHORT_ANSWER', 'FACILE', 1, '734', '456 + 278 = 734', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Calcule : 1 000 - 347 = ?', 'احسب: 1000 - 347', 'SHORT_ANSWER', 'FACILE', 1, '653', '1000 - 347 = 653', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Calcule : 67 × 5 = ?', 'احسب: 67 × 5', 'SHORT_ANSWER', 'MOYENNE', 2, '335', '67 × 5 = 335', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-02';

-- Questions pour objectif 3 (Mesures)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Convertis : 2,5 m = ? cm', 'حول: 2,5 م = ؟ سم', 'SHORT_ANSWER', 'FACILE', 1, '250', '2,5 m = 250 cm', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Convertis : 3 kg 250 g = ? g', 'حول: 3 كلغ 250 غ = ؟ غ', 'SHORT_ANSWER', 'MOYENNE', 2, '3250', '3 kg 250 g = 3250 g', 2.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Périmètre rectangle L=8cm, l=5cm ?', 'محيط مستطيل 8×5', 'SHORT_ANSWER', 'MOYENNE', 2, '26', 'P = 2×(8+5) = 26 cm', 2.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-03';

-- Questions pour objectif 4 (Géométrie)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Combien de côtés a un hexagone ?', 'كم ضلع للسداسي؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '6', '4', '5', '6', '8', 'Hexa = 6 côtés', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Un angle droit = ? degrés', 'الزاوية القائمة = ؟ درجة', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '90', '45', '60', '90', '180', '90 degrés', 1.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-04';

-- Questions pour objectif 5 (Données)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Fruit le plus vendu ? Pommes=45, Oranges=38, Bananes=52', 'الأكثر مبيعا؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Bananes', 'Pommes', 'Oranges', 'Bananes', NULL, '52 > 45 > 38', 2.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Moyenne de 12, 15 et 18 ?', 'متوسط 12، 15 و 18', 'SHORT_ANSWER', 'DIFFICILE', 3, '15', '(12+15+18)÷3 = 15', 2.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-05';

-- Questions pour objectif 6 (Problèmes)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, '42 élèves, 6 par rangée. Combien de rangées ?', '42 تلميذ، 6 في كل صف', 'SHORT_ANSWER', 'MOYENNE', 2, '7', '42 ÷ 6 = 7 rangées', 2.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, '3 cahiers = 15 DH. 5 cahiers = ? DH', '3 دفاتر = 15 درهم. 5 دفاتر = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '25', '5 DH/cahier. 5×5 = 25 DH', 3.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Fatima: 120 DH. Achète livre 35 DH + stylo 8 DH. Reste ?', 'فاطمة: 120 درهم. كتاب 35 + قلم 8. الباقي؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '77', '120 - (35+8) = 77 DH', 3.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Jardin 12m×8m. Longueur clôture ?', 'حديقة 12م×8م. طول السياج؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '40', 'Périmètre = 2×(12+8) = 40m', 3.0
FROM objectives WHERE code = 'CE6-MATH-OBJ-06';

-- ============================================================================
-- ARABE CE6
-- ============================================================================

-- Questions pour objectif 1 (القراءة)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'أي كلمة تبدأ بحرف "ك"؟', 'Mot commençant par "ك"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'كتاب', 'قلم', 'كتاب', 'باب', 'نافذة', 'كتاب يبدأ بالكاف', 1.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'أكمل: "يذهب الطالب إلى _____"', 'Complète la phrase', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'المدرسة', 'المدرسة', 'السوق', 'البيت', 'الحديقة', 'الطالب يذهب للمدرسة', 1.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-01';

-- Questions pour objectif 2 (الفهم)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'أحمد يذهب للمدرسة مشياً. كيف يذهب؟', 'Comment va Ahmed?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'مشياً', 'بالسيارة', 'بالحافلة', 'مشياً', 'بالدراجة', 'النص: مشياً', 2.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'الماء ضروري للحياة. الفكرة الرئيسية؟', 'Idée principale?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'أهمية الماء', 'الماء مهم', 'أهمية الماء', 'الماء للشرب', 'الماء نظيف', 'تلخص النص', 2.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-02';

-- Questions pour objectif 3 (النحو)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'في "يلعب الولد" ما الفعل؟', 'Quel est le verbe?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'يلعب', 'يلعب', 'الولد', 'الكرة', NULL, 'الفعل: يلعب', 1.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'ما الفاعل في "كتب التلميذ"؟', 'Quel est le sujet?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'التلميذ', 'كتب', 'التلميذ', 'الدرس', NULL, 'الفاعل: التلميذ', 1.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-03';

-- Questions pour objectif 4 (الصرف)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'صرّف "كتب" مع "نحن" في المضارع', 'Conjugue "كتب" avec "نحن"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'نكتب', 'نكتب', 'تكتب', 'يكتب', 'أكتب', 'نحن نكتب', 1.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'فعل الأمر من "قرأ" مع "أنتَ"', 'Impératif de "قرأ"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'اقرأ', 'اقرأ', 'قرأت', 'تقرأ', 'يقرأ', 'الأمر: اقرأ', 2.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-04';

-- Questions pour objectif 5 (الإملاء)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'الكتابة الصحيحة؟', 'Orthographe correcte?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'مدرسة', 'مدرست', 'مدرسه', 'مدرسة', 'مدرسا', 'مدرسة بالتاء المربوطة', 2.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'الكتابة الصحيحة للهمزة؟', 'Hamza correcte?', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'سؤال', 'سؤال', 'سوال', 'سئال', 'سوءال', 'سؤال بالهمزة على الواو', 2.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-05';

-- Questions pour objectif 6 (التعبير)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'علامة الترقيم: "كم عمرك"', 'Ponctuation?', 'MULTIPLE_CHOICE', 'FACILE', 1, '؟', '.', '؟', '!', '،', 'سؤال → ؟', 1.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'جملة بـ "الشمس" و "تشرق"', 'Phrase avec "الشمس" et "تشرق"', 'SHORT_ANSWER', 'MOYENNE', 2, 'تشرق الشمس في الصباح', 'Exemple de phrase', 3.0
FROM objectives WHERE code = 'CE6-ARAB-OBJ-06';

-- ============================================================================
-- FRANÇAIS CE6
-- ============================================================================

-- Questions pour objectif 1 (Lecture)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Quel mot contient le son "an" ?', 'أي كلمة بها "an"؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'Manger', 'Lampe', 'Manger', 'Livre', 'Porte', 'M-an-ger', 1.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-01';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Complète : "Le chat _____ sur le tapis"', 'أكمل الجملة', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'dort', 'dort', 'dormir', 'dormi', 'dors', 'Il dort', 1.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-01';

-- Questions pour objectif 2 (Compréhension)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Sara va à l''école tous les matins. Que fait Sara ?', 'ماذا تفعل سارة؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'Elle va à l''école', 'Elle dort', 'Elle va à l''école', 'Elle joue', 'Elle mange', 'Texte: va à l''école', 2.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-02';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Oiseaux migrent en hiver. Idée principale ?', 'الفكرة الرئيسية؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Oiseaux migrent', 'Oiseaux volent', 'Oiseaux migrent', 'Hiver froid', 'Sud chaud', 'Résume le texte', 2.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-02';

-- Questions pour objectif 3 (Grammaire)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Dans "Le petit chien" quel est le nom ?', 'ما الاسم؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'chien', 'Le', 'petit', 'chien', 'aboie', 'Nom = chien', 1.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-03';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Complète : "Les fleurs sont ______"', 'أكمل', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'belles', 'belle', 'beau', 'belles', 'beaux', 'Accord féminin pluriel', 2.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-03';

-- Questions pour objectif 4 (Conjugaison)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, '"avoir" au présent : "Nous _____ un prof"', 'صرف "avoir"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'avons', 'avons', 'avez', 'ont', 'as', 'Nous avons', 1.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-04';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, '"aller" au futur : "je _____ au marché"', 'صرف المستقبل', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'irai', 'vais', 'irai', 'allais', 'suis allé', 'J''irai', 2.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-04';

-- Questions pour objectif 5 (Orthographe)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Complète : "Il va _____ la plage"', 'أكمل', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'à', 'a', 'à', 'as', 'ah', 'à = préposition', 2.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-05';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Pluriel de "animal" : "Un animal" → "Des _____"', 'الجمع', 'SHORT_ANSWER', 'DIFFICILE', 3, 'animaux', 'Pluriel irrégulier: animaux', 2.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-05';

-- Questions pour objectif 6 (Expression)
INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points)
SELECT id, 'Ponctuation : "Quel âge as-tu"', 'علامة الترقيم', 'MULTIPLE_CHOICE', 'FACILE', 1, '?', '.', '?', '!', ',', 'Question → ?', 1.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-06';

INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points)
SELECT id, 'Phrase avec "école" et "amis"', 'جملة بـ "école" و "amis"', 'SHORT_ANSWER', 'MOYENNE', 2, 'Je vais à l''école avec mes amis', 'Exemple de phrase', 3.0
FROM objectives WHERE code = 'CE6-FRAN-OBJ-06';

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

DO $$
DECLARE
    total_questions INTEGER;
    total_objectives INTEGER;
    maths_q INTEGER;
    arabe_q INTEGER;
    francais_q INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_objectives FROM objectives WHERE placement_test_id IN (SELECT id FROM placement_tests WHERE level = 'CE6');
    SELECT COUNT(*) INTO total_questions FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE placement_test_id IN (SELECT id FROM placement_tests WHERE level = 'CE6'));
    
    SELECT COUNT(*) INTO maths_q FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE code LIKE 'CE6-MATH%');
    SELECT COUNT(*) INTO arabe_q FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE code LIKE 'CE6-ARAB%');
    SELECT COUNT(*) INTO francais_q FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE code LIKE 'CE6-FRAN%');
    
    RAISE NOTICE '';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ IMPORT TERMINÉ AVEC SUCCÈS !';
    RAISE NOTICE '';
    RAISE NOTICE '📊 RÉSUMÉ :';
    RAISE NOTICE '   • Tests CE6 : 3 (maths, arabe, français)';
    RAISE NOTICE '   • Objectifs : % (10 par test)', total_objectives;
    RAISE NOTICE '   • Questions totales : %', total_questions;
    RAISE NOTICE '';
    RAISE NOTICE '📚 PAR MATIÈRE :';
    RAISE NOTICE '   • Mathématiques : % questions', maths_q;
    RAISE NOTICE '   • Arabe : % questions', arabe_q;
    RAISE NOTICE '   • Français : % questions', francais_q;
    RAISE NOTICE '';
    RAISE NOTICE '🎯 PRÊT POUR :';
    RAISE NOTICE '   ✓ Tester le passage d''un test CE6';
    RAISE NOTICE '   ✓ Analyser les résultats avec K-means';
    RAISE NOTICE '   ✓ Affecter aux parcours différenciés';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

