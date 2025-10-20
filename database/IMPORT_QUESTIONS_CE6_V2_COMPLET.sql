-- ============================================================================
-- IMPORT COMPLET DES QUESTIONS CE6 - NOUVELLE STRUCTURE V2
-- ============================================================================
-- Adapté automatiquement depuis les fichiers existants
-- Tables utilisées : placement_tests, objectives, questions
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  IMPORT QUESTIONS CE6 - STRUCTURE V2                        ║';
    RAISE NOTICE '║  3 matières × ~20 questions = ~60 questions                 ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- MATHÉMATIQUES CE6 - 20 QUESTIONS
-- ============================================================================

DO $$
DECLARE
    test_id_maths BIGINT;
    obj_id1 BIGINT;
    obj_id2 BIGINT;
    obj_id3 BIGINT;
    obj_id4 BIGINT;
    obj_id5 BIGINT;
    obj_id6 BIGINT;
BEGIN
    RAISE NOTICE '📊 IMPORT MATHÉMATIQUES CE6...';
    
    -- Récupérer l'ID du test
    SELECT id INTO test_id_maths FROM placement_tests WHERE level = 'CE6' AND subject = 'maths';
    
    IF test_id_maths IS NULL THEN
        RAISE EXCEPTION 'Test Maths CE6 non trouvé. Exécutez d''abord IMPORT_QUESTIONS_CE6_V2.sql';
    END IF;
    
    -- Supprimer anciennes données
    DELETE FROM questions WHERE objective_id IN (
        SELECT id FROM objectives WHERE placement_test_id = test_id_maths
    );
    DELETE FROM objectives WHERE placement_test_id = test_id_maths;
    
    -- Créer les 6 objectifs
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_maths, 1, 'Numération et Sens du Nombre', 'الأعداد والتعداد', 'Lire, écrire, comparer les nombres entiers et décimaux. Fractions simples.', 'CE6-MATH-OBJ-01', 'Numération')
    RETURNING id INTO obj_id1;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_maths, 2, 'Calculs Opératoires', 'العمليات الحسابية', 'Les quatre opérations sur entiers et décimaux.', 'CE6-MATH-OBJ-02', 'Calcul')
    RETURNING id INTO obj_id2;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_maths, 3, 'Mesures et Grandeurs', 'القياسات والأحجام', 'Conversions d''unités. Calcul de périmètres et d''aires.', 'CE6-MATH-OBJ-03', 'Mesures')
    RETURNING id INTO obj_id3;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_maths, 4, 'Géométrie', 'الهندسة', 'Figures planes et solides. Angles. Propriétés.', 'CE6-MATH-OBJ-04', 'Géométrie')
    RETURNING id INTO obj_id4;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_maths, 5, 'Gestion de Données', 'تنظيم البيانات', 'Tableaux, graphiques, moyennes.', 'CE6-MATH-OBJ-05', 'Données')
    RETURNING id INTO obj_id5;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_maths, 6, 'Résolution de Problèmes', 'حل المسائل', 'Problèmes contextualisés multi-étapes.', 'CE6-MATH-OBJ-06', 'Problèmes')
    RETURNING id INTO obj_id6;
    
    -- Créer les 20 questions
    
    -- OBJECTIF 1 : Numération (4 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_id1, 'Écris en chiffres le nombre suivant : quatre mille vingt-trois', 'اكتب بالأرقام العدد التالي: أربعة آلاف وثلاثة وعشرون', 'SHORT_ANSWER', 'FACILE', 1, '4023', 'Le nombre quatre mille vingt-trois s''écrit 4023 (4 milliers, 0 centaine, 2 dizaines, 3 unités).', 1.0, 120),
    (obj_id1, 'Compare les deux nombres avec <, > ou = : 3,45 ... 3,5', 'قارن بين العددين باستخدام <، > أو =: 3,45 ... 3,5', 'MULTIPLE_CHOICE', 'FACILE', 1, '<', '3,5 = 3,50, donc 3,45 < 3,50. La réponse est <.', 1.0, 90),
    (obj_id1, 'Dans le nombre 52 849, quelle est la valeur du chiffre 8 ?', 'في العدد 52 849، ما قيمة الرقم 8؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '800', 'Le chiffre 8 est à la position des centaines, donc sa valeur est 800.', 1.0, 90),
    (obj_id1, 'Quelle fraction représente la partie colorée si 3 parts sur 8 sont coloriées ?', 'ما هو الكسر الذي يمثل الجزء الملون إذا كانت 3 أجزاء من 8 ملونة؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '3/8', 'Si 3 parts sur 8 sont coloriées, la fraction est 3/8.', 1.0, 120);
    
    -- Ajouter options pour questions QCM
    UPDATE questions SET 
        option_a = '<', option_b = '>', option_c = '=', option_d = NULL
    WHERE objective_id = obj_id1 AND question_text LIKE '%Compare%';
    
    UPDATE questions SET 
        option_a = '8', option_b = '80', option_c = '800', option_d = '8000'
    WHERE objective_id = obj_id1 AND question_text LIKE '%valeur du chiffre%';
    
    UPDATE questions SET 
        option_a = '3/8', option_b = '8/3', option_c = '3/5', option_d = '5/8'
    WHERE objective_id = obj_id1 AND question_text LIKE '%fraction%';
    
    -- OBJECTIF 2 : Calculs (5 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_id2, 'Calcule : 456 + 278 = ?', 'احسب: 456 + 278 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '734', '456 + 278 = 734. Additionne chaque colonne en commençant par les unités.', 1.0, 120),
    (obj_id2, 'Calcule : 1 000 - 347 = ?', 'احسب: 1 000 - 347 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '653', '1000 - 347 = 653. Attention aux retenues !', 1.0, 120),
    (obj_id2, 'Calcule : 67 × 5 = ? 💡 Aide : Tu peux utiliser la distributivité : (60 × 5) + (7 × 5)', 'احسب: 67 × 5 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '335', '67 × 5 = (60 × 5) + (7 × 5) = 300 + 35 = 335', 1.0, 150),
    (obj_id2, 'Calcule : 144 ÷ 12 = ?', 'احسب: 144 ÷ 12 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '12', '144 ÷ 12 = 12, car 12 × 12 = 144', 1.0, 150),
    (obj_id2, 'Calcule : 12,5 + 3,75 = ? 💡 Aide : Aligne les virgules avant d''additionner.', 'احسب: 12,5 + 3,75 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '16.25', '12,5 + 3,75 = 12,50 + 3,75 = 16,25', 2.0, 150);
    
    -- OBJECTIF 3 : Mesures (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_id3, 'Convertis en centimètres : 2,5 mètres = ? cm 💡 Aide : 1 mètre = 100 centimètres.', 'حول إلى سنتمتر: 2,5 متر = ؟ سم', 'SHORT_ANSWER', 'FACILE', 1, '250', '2,5 m = 2,5 × 100 = 250 cm', 1.0, 120),
    (obj_id3, 'Convertis en grammes : 3 kg 250 g = ? g 💡 Aide : 1 kg = 1000 g.', 'حول إلى غرام: 3 كلغ و 250 غ = ؟ غ', 'SHORT_ANSWER', 'MOYENNE', 2, '3250', '3 kg 250 g = (3 × 1000) + 250 = 3250 g', 2.0, 150),
    (obj_id3, 'Calcule le périmètre d''un rectangle de longueur 8 cm et de largeur 5 cm. 💡 Aide : Périmètre = 2 × (longueur + largeur)', 'احسب محيط مستطيل طوله 8 سم وعرضه 5 سم', 'SHORT_ANSWER', 'MOYENNE', 2, '26', 'Périmètre = 2 × (8 + 5) = 2 × 13 = 26 cm', 2.0, 180);
    
    -- OBJECTIF 4 : Géométrie (2 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_id4, 'Combien de côtés a un hexagone ? 💡 Aide : Hexa = six en grec.', 'كم عدد أضلاع السداسي؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '6', '4', '5', '6', '8', 'Un hexagone a 6 côtés (hexa = six).', 1.0, 90),
    (obj_id4, 'Un angle droit mesure combien de degrés ?', 'الزاوية القائمة تقيس كم درجة؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '90', '45', '60', '90', '180', 'Un angle droit mesure 90 degrés (un quart de tour).', 1.0, 90);
    
    -- OBJECTIF 5 : Données (2 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_id5, 'Le tableau montre les ventes de fruits : Pommes = 45, Oranges = 38, Bananes = 52. Quel fruit a été le plus vendu ?', 'يوضح الجدول مبيعات الفواكه: التفاح = 45، البرتقال = 38، الموز = 52', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Bananes', 'Pommes', 'Oranges', 'Bananes', NULL, 'Les Bananes ont été le plus vendues avec 52 unités.', 2.0, 120);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_id5, 'Calcule la moyenne de ces trois notes : 12, 15 et 18. 💡 Aide : Moyenne = (somme) ÷ (nombre)', 'احسب متوسط هذه النقط: 12، 15 و 18', 'SHORT_ANSWER', 'DIFFICILE', 3, '15', 'Moyenne = (12 + 15 + 18) ÷ 3 = 45 ÷ 3 = 15', 2.0, 180);
    
    -- OBJECTIF 6 : Problèmes (4 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_id6, 'Un bus transporte 42 élèves. Chaque rangée contient 6 élèves. Combien de rangées y a-t-il ?', 'تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ', 'SHORT_ANSWER', 'MOYENNE', 2, '7', 'Nombre de rangées = 42 ÷ 6 = 7 rangées', 2.0, 180),
    (obj_id6, 'Si 3 cahiers coûtent 15 dirhams, combien coûtent 5 cahiers ? 💡 Aide : Trouve d''abord le prix d''un cahier.', 'إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '25', 'Prix 1 cahier = 15 ÷ 3 = 5 DH. Prix 5 cahiers = 5 × 5 = 25 DH', 3.0, 240),
    (obj_id6, 'Fatima a 120 dirhams. Elle achète un livre à 35 dirhams et un stylo à 8 dirhams. Combien lui reste-t-il ?', 'لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم', 'SHORT_ANSWER', 'DIFFICILE', 3, '77', 'Total achats = 35 + 8 = 43 DH. Reste = 120 - 43 = 77 DH', 3.0, 240),
    (obj_id6, 'Un jardin rectangulaire mesure 12 mètres de long et 8 mètres de large. Quelle longueur de clôture faut-il acheter ?', 'حديقة مستطيلة طولها 12 مترا وعرضها 8 أمتار. ما طول السياج؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '40', 'Périmètre = 2 × (12 + 8) = 2 × 20 = 40 mètres', 3.0, 240);
    
    RAISE NOTICE '✅ 20 questions Mathématiques CE6 importées';
END $$;

-- ============================================================================
-- ARABE CE6 - 20 QUESTIONS
-- ============================================================================

DO $$
DECLARE
    test_id_arabe BIGINT;
    obj_ids BIGINT[6];
BEGIN
    RAISE NOTICE '📊 IMPORT ARABE CE6...';
    
    SELECT id INTO test_id_arabe FROM placement_tests WHERE level = 'CE6' AND subject = 'arabe';
    
    IF test_id_arabe IS NULL THEN
        RAISE EXCEPTION 'Test Arabe CE6 non trouvé';
    END IF;
    
    DELETE FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE placement_test_id = test_id_arabe);
    DELETE FROM objectives WHERE placement_test_id = test_id_arabe;
    
    -- Créer les 6 objectifs
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_arabe, 1, 'القراءة والنطق الصحيح', 'Lecture et prononciation', 'قراءة الكلمات والجمل بشكل صحيح', 'CE6-ARAB-OBJ-01', 'القراءة')
    RETURNING id INTO obj_ids[1];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_arabe, 2, 'الفهم والاستيعاب', 'Compréhension', 'فهم معنى النص وتحديد الأفكار', 'CE6-ARAB-OBJ-02', 'الفهم')
    RETURNING id INTO obj_ids[2];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_arabe, 3, 'النحو والإعراب', 'Grammaire', 'التعرف على أنواع الكلمات والإعراب', 'CE6-ARAB-OBJ-03', 'النحو')
    RETURNING id INTO obj_ids[3];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_arabe, 4, 'الصرف والتحويل', 'Conjugaison', 'تصريف الأفعال والضمائر', 'CE6-ARAB-OBJ-04', 'الصرف')
    RETURNING id INTO obj_ids[4];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_arabe, 5, 'الإملاء والكتابة الصحيحة', 'Orthographe', 'كتابة الكلمات بشكل صحيح والهمزة', 'CE6-ARAB-OBJ-05', 'الإملاء')
    RETURNING id INTO obj_ids[5];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain)
    VALUES 
    (test_id_arabe, 6, 'التعبير الكتابي', 'Expression écrite', 'بناء جمل وتنظيم الأفكار', 'CE6-ARAB-OBJ-06', 'التعبير')
    RETURNING id INTO obj_ids[6];
    
    -- Créer les 20 questions
    
    -- OBJECTIF 1 : القراءة (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[1], 'اقرأ هذه الكلمة: "مَدْرَسَة"', 'Lis ce mot : "مَدْرَسَة" (madrasa - école)', 'SHORT_ANSWER', 'FACILE', 1, 'مدرسة', 'القراءة الصحيحة تتطلب نطق الحركات بشكل صحيح: مَدْ-رَ-سَة', 1.0, 60);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[1], 'أي كلمة تبدأ بحرف "ك"؟', 'Quel mot commence par "ك" (kaf)?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'كتاب', 'قلم', 'كتاب', 'باب', 'نافذة', 'كتاب (kitab - livre) يبدأ بحرف الكاف', 1.0, 60);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[1], 'أكمل الجملة: "يذهب الطالب إلى _____"', 'Complète : "يذهب الطالب إلى _____"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'المدرسة', 'المدرسة', 'السوق', 'البيت', 'الحديقة', 'المدرسة (l''école) هي الإجابة المنطقية', 1.0, 90);
    
    -- OBJECTIF 2 : الفهم (4 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[2], 'النص: "يستيقظ أحمد كل صباح في الساعة السابعة. يذهب إلى المدرسة مشياً" السؤال: كيف يذهب أحمد؟', 'Ahmed va à l''école à pied', 'MULTIPLE_CHOICE', 'FACILE', 1, 'مشياً على الأقدام', 'بالسيارة', 'بالحافلة', 'مشياً على الأقدام', 'بالدراجة', 'في النص يقول "مشياً على الأقدام"', 2.0, 120),
    (obj_ids[2], 'ما هي الفكرة الرئيسية؟ النص: "الماء ضروري للحياة. نحتاج للماء للشرب والطهي"', 'L''eau est nécessaire', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'أهمية الماء للحياة', 'الماء مهم', 'أهمية الماء للحياة', 'الماء للشرب', 'الماء نظيف', 'الفكرة الرئيسية تلخص النص', 2.0, 120),
    (obj_ids[2], 'في "الأسد يزأر"، ماذا تعني "يزأر"؟', 'Que signifie "يزأر" (rugir)?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'يصرخ بقوة', 'ينام', 'يصرخ بقوة', 'يأكل', 'يجري', 'يزأر = إصدار صوت قوي', 1.0, 90),
    (obj_ids[2], 'النص: "أخذت فاطمة معطفها ومظلتها" ما الطقس؟', 'Quel temps fait-il?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'ممطر', 'مشمس', 'ممطر', 'حار', 'ثلجي', 'المعطف والمظلة يدلان على المطر', 2.0, 90);
    
    -- OBJECTIF 3 : النحو (4 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[3], 'في "يلعب الولد الكرة"، ما الفعل؟', 'Quel est le verbe?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'يلعب', 'يلعب', 'الولد', 'الكرة', 'ال', 'الفعل يدل على الحدث', 1.0, 90),
    (obj_ids[3], 'ما الفاعل في: "كتب التلميذ الدرس"؟', 'Quel est le sujet?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'التلميذ', 'كتب', 'التلميذ', 'الدرس', 'لا شيء', 'الفاعل هو من قام بالفعل', 1.0, 90),
    (obj_ids[3], 'ما المفعول به في: "قرأت الطالبة القصة"؟', 'Quel est le COD?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'القصة', 'قرأت', 'الطالبة', 'القصة', 'لا شيء', 'المفعول به هو ما وقع عليه الفعل', 2.0, 90),
    (obj_ids[3], 'أعرب "المعلم" في: "جاء المعلم"', 'Fonction de "المعلم"?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'فاعل', 'فاعل', 'مفعول به', 'مبتدأ', 'خبر', 'المعلم فاعل مرفوع', 2.0, 90);
    
    -- OBJECTIF 4 : الصرف (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[4], 'صرّف "كتب" في المضارع مع "نحن"', 'Conjugue "كتب" au présent avec "نحن"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'نكتب', 'نكتب', 'تكتب', 'يكتب', 'أكتب', 'الفعل مع نحن: نكتب', 1.0, 90),
    (obj_ids[4], 'أكمل: "_____ الطالب الواجب" (أنهى، الماضي)', 'Complète avec le verbe "أنهى"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'أنهى', 'ينهي', 'أنهى', 'ينهون', 'أنهيت', 'الماضي مع هو: أنهى', 2.0, 90),
    (obj_ids[4], 'صرّف "قرأ" في الأمر مع "أنتَ"', 'Impératif de "قرأ"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'اقرأ', 'اقرأ', 'قرأت', 'تقرأ', 'يقرأ', 'فعل الأمر: اقرأ', 2.0, 120);
    
    -- OBJECTIF 5 : الإملاء (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[5], 'أي كلمة مكتوبة بشكل صحيح؟', 'Quel mot est correct?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'مدرسة', 'مدرست', 'مدرسه', 'مدرسة', 'مدرسا', 'الكتابة الصحيحة: مدرسة', 2.0, 90),
    (obj_ids[5], 'اختر الكتابة الصحيحة:', 'Choisis l''écriture correcte', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, 'سؤال', 'سؤال', 'سوال', 'سئال', 'سوءال', 'الصحيح: سؤال بالهمزة على الواو', 2.0, 90),
    (obj_ids[5], 'أكمل بالتنوين: "قرأت كتاب___"', 'Complète avec tanwin', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'ً', 'ً', 'ٌ', 'ٍ', 'َ', 'مفعول به منصوب: تنوين الفتح', 1.0, 90);
    
    -- OBJECTIF 6 : التعبير (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[6], 'رتب: "الحديقة / في / الأطفال / يلعبون"', 'Remets dans l''ordre', 'SHORT_ANSWER', 'MOYENNE', 2, 'يلعب الأطفال في الحديقة', 'الترتيب الصحيح: الفعل + الفاعل + المكان', 2.0, 120);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[6], 'ما علامة الترقيم: "كم عمرك"', 'Quelle ponctuation?', 'MULTIPLE_CHOICE', 'FACILE', 1, '؟', '.', '؟', '!', '،', 'سؤال → علامة استفهام', 1.0, 60);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[6], 'اكتب جملة بـ "الشمس" و "تشرق"', 'Phrase avec "الشمس" et "تشرق"', 'SHORT_ANSWER', 'MOYENNE', 2, 'تشرق الشمس في الصباح', 'مثال لجملة صحيحة', 3.0, 180);
    
    RAISE NOTICE '✅ 20 questions Arabe CE6 importées';
END $$;

-- ============================================================================
-- FRANÇAIS CE6 - 20 QUESTIONS
-- ============================================================================

DO $$
DECLARE
    test_id_francais BIGINT;
    obj_ids BIGINT[6];
BEGIN
    RAISE NOTICE '📊 IMPORT FRANÇAIS CE6...';
    
    SELECT id INTO test_id_francais FROM placement_tests WHERE level = 'CE6' AND subject = 'francais';
    
    IF test_id_francais IS NULL THEN
        RAISE EXCEPTION 'Test Français CE6 non trouvé';
    END IF;
    
    DELETE FROM questions WHERE objective_id IN (SELECT id FROM objectives WHERE placement_test_id = test_id_francais);
    DELETE FROM objectives WHERE placement_test_id = test_id_francais;
    
    -- Créer les 6 objectifs
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain)
    VALUES 
    (test_id_francais, 1, 'Lecture et Déchiffrage', 'Lire mots, phrases et textes courts', 'CE6-FRAN-OBJ-01', 'Lecture')
    RETURNING id INTO obj_ids[1];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain)
    VALUES 
    (test_id_francais, 2, 'Compréhension de Texte', 'Comprendre le sens, identifier les idées', 'CE6-FRAN-OBJ-02', 'Compréhension')
    RETURNING id INTO obj_ids[2];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain)
    VALUES 
    (test_id_francais, 3, 'Grammaire et Analyse', 'Natures et fonctions des mots', 'CE6-FRAN-OBJ-03', 'Grammaire')
    RETURNING id INTO obj_ids[3];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain)
    VALUES 
    (test_id_francais, 4, 'Conjugaison', 'Conjuguer aux temps usuels', 'CE6-FRAN-OBJ-04', 'Conjugaison')
    RETURNING id INTO obj_ids[4];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain)
    VALUES 
    (test_id_francais, 5, 'Orthographe', 'Écrire correctement, accords', 'CE6-FRAN-OBJ-05', 'Orthographe')
    RETURNING id INTO obj_ids[5];
    
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain)
    VALUES 
    (test_id_francais, 6, 'Expression Écrite', 'Construire phrases, organiser idées', 'CE6-FRAN-OBJ-06', 'Expression')
    RETURNING id INTO obj_ids[6];
    
    -- Créer les 20 questions
    
    -- OBJECTIF 1 : Lecture (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[1], 'Lis ce mot : "Bibliothèque"', 'اقرأ: "Bibliothèque"', 'SHORT_ANSWER', 'MOYENNE', 2, 'Bibliothèque', 'Décompose : Bi-bli-o-thè-que', 1.0, 60);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[1], 'Quel mot contient le son "an" ?', 'أي كلمة تحتوي على "an"؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'Manger', 'Lampe', 'Manger', 'Livre', 'Porte', 'M-an-ger contient "an"', 1.0, 60),
    (obj_ids[1], 'Complète : "Le chat _____ sur le tapis."', 'أكمل الجملة', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'dort', 'dort', 'dormir', 'dormi', 'dors', 'Conjugaison 3ème personne', 1.0, 90);
    
    -- OBJECTIF 2 : Compréhension (4 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[2], 'Texte: "Sara va à l''école tous les matins." Que fait Sara?', 'ماذا تفعل سارة؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'Elle va à l''école', 'Elle dort', 'Elle va à l''école', 'Elle joue', 'Elle mange', 'Dans le texte: va à l''école', 2.0, 120),
    (obj_ids[2], 'Texte: "Les oiseaux migrent en hiver pour trouver chaleur". Idée principale?', 'الفكرة الرئيسية؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Les oiseaux migrent en hiver', 'Les oiseaux volent', 'Les oiseaux migrent en hiver', 'L''hiver est froid', 'Le sud est chaud', 'Résume tout le texte', 2.0, 120),
    (obj_ids[2], 'Dans "Le lion rugit", que signifie "rugir"?', 'معنى "rugir"؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Crier fort', 'Dormir', 'Crier fort', 'Manger', 'Courir', 'Rugir = cri puissant du lion', 1.0, 90),
    (obj_ids[2], 'Texte: "Ahmed ouvre son parapluie" Quel temps?', 'ما الطقس؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Il pleut', 'Il fait beau', 'Il pleut', 'Il fait chaud', 'Il neige', 'Parapluie = pluie', 2.0, 90);
    
    -- OBJECTIF 3 : Grammaire (4 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[3], 'Dans "Le petit chien aboie", quel est le nom?', 'ما الاسم؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'chien', 'Le', 'petit', 'chien', 'aboie', 'Le nom désigne un être/chose', 1.0, 90),
    (obj_ids[3], 'Quel est le verbe: "Les enfants jouent dans le jardin"?', 'ما الفعل؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'jouent', 'enfants', 'jouent', 'dans', 'jardin', 'Le verbe exprime l''action', 1.0, 90),
    (obj_ids[3], 'Complète : "Les fleurs sont ______"', 'أكمل', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'belles', 'belle', 'beau', 'belles', 'beaux', 'Accord féminin pluriel', 2.0, 90),
    (obj_ids[3], 'Sujet dans: "Marie et Sophie lisent un livre"?', 'ما الفاعل؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'Marie et Sophie', 'Marie', 'Sophie', 'Marie et Sophie', 'un livre', 'Ce sont elles qui font l''action', 2.0, 90);
    
    -- OBJECTIF 4 : Conjugaison (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[4], 'Conjugue "avoir" au présent: "Nous _____ un prof"', 'صرف "avoir"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'avons', 'avons', 'avez', 'ont', 'as', 'Nous avons', 1.0, 90),
    (obj_ids[4], 'Conjugue "aller" au futur: "Demain, je _____ au marché"', 'صرف المستقبل', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'irai', 'vais', 'irai', 'allais', 'suis allé', 'Futur: j''irai', 2.0, 90),
    (obj_ids[4], 'Passé composé: "Hier, tu _____ (manger) une pomme"', 'الماضي المركب', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'as mangé', 'manges', 'mangeras', 'as mangé', 'mangeais', 'Passé composé: as mangé', 2.0, 120);
    
    -- OBJECTIF 5 : Orthographe (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[5], 'Complète : "Il va _____ la plage"', 'أكمل', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'à', 'a', 'à', 'as', 'ah', 'à = préposition, a = verbe avoir', 2.0, 90);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[5], 'Écris au pluriel : "Un animal" → "Des _____"', 'الجمع', 'SHORT_ANSWER', 'DIFFICILE', 3, 'animaux', 'Pluriel irrégulier: des animaux', 2.0, 90);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[5], 'Quel mot est correct?', 'أي كلمة صحيحة؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'élève', 'eleève', 'eleve', 'élève', 'éléve', 'Deux accents: é-lè-ve', 1.0, 90);
    
    -- OBJECTIF 6 : Expression (3 questions)
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[6], 'Remets dans l''ordre: "dans / chante / oiseau / L'' / arbre / l''"', 'رتب الكلمات', 'SHORT_ANSWER', 'MOYENNE', 2, 'L''oiseau chante dans l''arbre', 'Ordre: Sujet + Verbe + Complément', 2.0, 120);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[6], 'Ponctuation: "Quel âge as-tu"', 'علامة الترقيم', 'MULTIPLE_CHOICE', 'FACILE', 1, '?', '.', '?', '!', ',', 'Question → point d''interrogation', 1.0, 60);
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES
    (obj_ids[6], 'Écris une phrase avec "école" et "amis"', 'جملة بـ "école" و "amis"', 'SHORT_ANSWER', 'MOYENNE', 2, 'Je vais à l''école avec mes amis', 'Exemple de phrase correcte', 3.0, 180);
    
    RAISE NOTICE '✅ 20 questions Français CE6 importées';
END $$;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

DO $$
DECLARE
    total_questions INTEGER;
    total_objectives INTEGER;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🔍 VÉRIFICATION FINALE...';
    
    SELECT COUNT(*) INTO total_objectives FROM objectives WHERE placement_test_id IN (
        SELECT id FROM placement_tests WHERE level = 'CE6'
    );
    
    SELECT COUNT(*) INTO total_questions FROM questions WHERE objective_id IN (
        SELECT id FROM objectives WHERE placement_test_id IN (
            SELECT id FROM placement_tests WHERE level = 'CE6'
        )
    );
    
    RAISE NOTICE '';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ IMPORT TERMINÉ AVEC SUCCÈS !';
    RAISE NOTICE '';
    RAISE NOTICE '📊 RÉSUMÉ :';
    RAISE NOTICE '   • Tests CE6 : 3 (maths, arabe, français)';
    RAISE NOTICE '   • Objectifs : % (6 par test)', total_objectives;
    RAISE NOTICE '   • Questions : % (~20 par test)', total_questions;
    RAISE NOTICE '';
    RAISE NOTICE '🎯 LOGIQUE :';
    RAISE NOTICE '   • Structure : 6 objectifs × ~3 questions';
    RAISE NOTICE '   • Difficultés : FACILE, MOYENNE, DIFFICILE';
    RAISE NOTICE '   • Support bilingue français/arabe';
    RAISE NOTICE '';
    RAISE NOTICE '🚀 PROCHAINE ÉTAPE :';
    RAISE NOTICE '   Tester le passage d''un test CE6';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

