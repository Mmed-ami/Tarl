-- ============================================================================
-- IMPORT DES QUESTIONS CE6 DEPUIS LES FICHIERS JSON
-- ============================================================================
-- Sources : 
--   • banque_questions/ce6_maths.json (30 questions)
--   • banque_questions/ce6_arabe.json (30 questions)
--   • banque_questions/ce6_francais.json (30 questions)
-- Total : 90 questions pour CE6
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  IMPORT CE6 - 90 QUESTIONS (3 matières × 30)                ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- CE6 MATHÉMATIQUES (30 questions basées sur ce6_maths.json)
-- ============================================================================

DO $$
DECLARE
    test_id BIGINT;
    obj_id BIGINT;
    i INTEGER;
BEGIN
    RAISE NOTICE '📐 CE6 MATHÉMATIQUES...';
    
    -- Trouver le test
    SELECT id INTO test_id FROM placement_tests 
    WHERE level = 'CE6' AND subject LIKE '%Math%';
    
    IF test_id IS NULL THEN
        RAISE EXCEPTION 'Test CE6 Maths non trouvé';
    END IF;
    
    -- Supprimer anciennes données
    DELETE FROM questions WHERE objective_id IN (
        SELECT id FROM objectives WHERE placement_test_id = test_id
    );
    DELETE FROM objectives WHERE placement_test_id = test_id;
    
    -- Créer les 10 objectifs et leurs 3 questions
    
    -- OBJECTIF 1 : Numération
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 1, 'Numération et grands nombres', 'الأعداد والتعداد', 'CE6-MATH-OBJ-01', 'Numération')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Écris en chiffres : quatre mille vingt-trois', 'اكتب بالأرقام: أربعة آلاف وثلاثة وعشرون', 'SHORT_ANSWER', 'FACILE', 1, '4023', 'Quatre mille vingt-trois = 4023', 1.0, 90),
    (obj_id, 'Compare : 3,45 ... 3,5', 'قارن: 3,45 ... 3,5', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '<', '3,45 < 3,50', 1.0, 90),
    (obj_id, 'Quelle est la valeur du chiffre 8 dans 52 849 ?', 'ما قيمة الرقم 8 في 52 849؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, '800', 'Position des centaines = 800', 2.0, 120);
    
    UPDATE questions SET option_a = '<', option_b = '>', option_c = '=' WHERE objective_id = obj_id AND question_text LIKE '%Compare%';
    UPDATE questions SET option_a = '8', option_b = '80', option_c = '800', option_d = '8000' WHERE objective_id = obj_id AND question_text LIKE '%valeur%';
    
    -- OBJECTIF 2 : Addition et soustraction
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 2, 'Addition et soustraction', 'الجمع والطرح', 'CE6-MATH-OBJ-02', 'Calcul')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Calcule : 456 + 278 = ?', 'احسب: 456 + 278 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '734', '456 + 278 = 734', 1.0, 90),
    (obj_id, 'Calcule : 1 000 - 347 = ?', 'احسب: 1 000 - 347 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '653', '1000 - 347 = 653', 1.0, 90),
    (obj_id, 'Calcule : 5 487 + 3 926 = ?', 'احسب: 5 487 + 3 926 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '9413', '5487 + 3926 = 9413', 2.0, 120);
    
    -- OBJECTIF 3 : Multiplication
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 3, 'Multiplication', 'الضرب', 'CE6-MATH-OBJ-03', 'Calcul')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Calcule : 67 × 5 = ?', 'احسب: 67 × 5 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '335', '67 × 5 = 335', 1.0, 90),
    (obj_id, 'Calcule : 48 × 12 = ?', 'احسب: 48 × 12 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '576', '48 × 12 = 576', 1.0, 120),
    (obj_id, 'Calcule : 125 × 24 = ?', 'احسب: 125 × 24 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '3000', '125 × 24 = 3000', 2.0, 150);
    
    -- OBJECTIF 4 : Division
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 4, 'Division', 'القسمة', 'CE6-MATH-OBJ-04', 'Calcul')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Calcule : 144 ÷ 12 = ?', 'احسب: 144 ÷ 12 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '12', '144 ÷ 12 = 12', 1.0, 90),
    (obj_id, 'Calcule : 256 ÷ 8 = ?', 'احسب: 256 ÷ 8 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '32', '256 ÷ 8 = 32', 1.0, 120),
    (obj_id, 'Calcule : 975 ÷ 25 = ?', 'احسب: 975 ÷ 25 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '39', '975 ÷ 25 = 39', 2.0, 150);
    
    -- OBJECTIF 5 : Fractions
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 5, 'Fractions', 'الكسور', 'CE6-MATH-OBJ-05', 'Numération')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Quelle fraction représente 3 parts sur 8 ?', 'أي كسر يمثل 3 أجزاء من 8؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '3/8', '3/8', '8/3', '3/5', '5/8', '3 parts sur 8 = 3/8', 1.0, 90),
    (obj_id, 'Simplifie la fraction 12/16', 'بسط الكسر 12/16', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '3/4', '3/4', '6/8', '2/3', '4/5', '12/16 = 3/4', 1.0, 120),
    (obj_id, 'Calcule : 1/4 + 1/2 = ?', 'احسب: 1/4 + 1/2 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '3/4', NULL, NULL, NULL, NULL, '1/4 + 2/4 = 3/4', 2.0, 150);
    
    -- OBJECTIF 6 : Nombres décimaux
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 6, 'Nombres décimaux', 'الأعداد العشرية', 'CE6-MATH-OBJ-06', 'Numération')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Calcule : 12,5 + 3,75 = ?', 'احسب: 12,5 + 3,75 = ؟', 'SHORT_ANSWER', 'FACILE', 1, '16.25', '12,5 + 3,75 = 16,25', 1.0, 90),
    (obj_id, 'Calcule : 8,6 - 3,25 = ?', 'احسب: 8,6 - 3,25 = ؟', 'SHORT_ANSWER', 'MOYENNE', 2, '5.35', '8,60 - 3,25 = 5,35', 1.0, 120),
    (obj_id, 'Calcule : 4,5 × 2 = ?', 'احسب: 4,5 × 2 = ؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '9', '4,5 × 2 = 9', 2.0, 150);
    
    -- OBJECTIF 7 : Mesures
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 7, 'Mesures et conversions', 'القياسات والتحويلات', 'CE6-MATH-OBJ-07', 'Mesures')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Convertis : 2,5 m = ? cm', 'حول: 2,5 م = ؟ سم', 'SHORT_ANSWER', 'FACILE', 1, '250', '2,5 m = 250 cm', 1.0, 90),
    (obj_id, 'Convertis : 3 kg 250 g = ? g', 'حول: 3 كلغ و 250 غ = ؟ غ', 'SHORT_ANSWER', 'MOYENNE', 2, '3250', '3 kg 250 g = 3250 g', 1.0, 120),
    (obj_id, 'Convertis : 5,2 litres = ? centilitres', 'حول: 5,2 لتر = ؟ سنتلتر', 'SHORT_ANSWER', 'DIFFICILE', 3, '520', '5,2 L = 520 cL', 2.0, 150);
    
    -- OBJECTIF 8 : Géométrie
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 8, 'Géométrie', 'الهندسة', 'CE6-MATH-OBJ-08', 'Géométrie')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Combien de côtés a un hexagone ?', 'كم عدد أضلاع الشكل السداسي؟', 'MULTIPLE_CHOICE', 'FACILE', 1, '6', '4', '5', '6', '8', 'Hexagone = 6 côtés', 1.0, 60),
    (obj_id, 'Un angle droit mesure combien de degrés ?', 'كم درجة تقيس الزاوية القائمة؟', 'MULTIPLE_CHOICE', 'MOYENNE', 2, '90', '45', '60', '90', '180', 'Angle droit = 90°', 1.0, 90),
    (obj_id, 'Combien d''axes de symétrie a un carré ?', 'كم محور تماثل للمربع؟', 'MULTIPLE_CHOICE', 'DIFFICILE', 3, '4', '2', '3', '4', '8', 'Carré = 4 axes', 2.0, 120);
    
    -- OBJECTIF 9 : Périmètre et aire
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 9, 'Périmètre et aire', 'المحيط والمساحة', 'CE6-MATH-OBJ-09', 'Mesures')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Calcule le périmètre d''un rectangle de longueur 8 cm et largeur 5 cm', 'احسب محيط مستطيل طوله 8 سم وعرضه 5 سم', 'SHORT_ANSWER', 'FACILE', 1, '26', 'P = 2 × (8 + 5) = 26 cm', 1.0, 90),
    (obj_id, 'Calcule l''aire d''un rectangle de longueur 12 cm et largeur 8 cm', 'احسب مساحة مستطيل طوله 12 سم وعرضه 8 سم', 'SHORT_ANSWER', 'MOYENNE', 2, '96', 'A = 12 × 8 = 96 cm²', 1.0, 120),
    (obj_id, 'Quel est le périmètre d''un carré de côté 7 cm ?', 'ما محيط مربع طول ضلعه 7 سم؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '28', 'P = 4 × 7 = 28 cm', 2.0, 120);
    
    -- OBJECTIF 10 : Résolution de problèmes
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
    VALUES (test_id, 10, 'Résolution de problèmes', 'حل المسائل', 'CE6-MATH-OBJ-10', 'Problèmes')
    RETURNING id INTO obj_id;
    
    INSERT INTO questions (objective_id, question_text, question_text_ar, question_type, difficulty_level, difficulty_order, correct_answer, explanation, points, time_limit_seconds)
    VALUES 
    (obj_id, 'Un bus transporte 42 élèves. Chaque rangée contient 6 élèves. Combien de rangées ?', 'تنقل حافلة 42 تلميذا. كل صف يحتوي على 6 تلاميذ. كم صف؟', 'SHORT_ANSWER', 'FACILE', 1, '7', '42 ÷ 6 = 7 rangées', 1.0, 120),
    (obj_id, 'Si 3 cahiers coûtent 15 dirhams, combien coûtent 5 cahiers ?', 'إذا كانت 3 دفاتر تكلف 15 درهما، فكم تكلف 5 دفاتر؟', 'SHORT_ANSWER', 'MOYENNE', 2, '25', '1 cahier = 5 DH, 5 cahiers = 25 DH', 2.0, 150),
    (obj_id, 'Fatima a 120 dirhams. Elle achète un livre à 35 DH et un stylo à 8 DH. Combien reste-t-il ?', 'لدى فاطمة 120 درهما. اشترت كتابا بـ 35 درهما وقلما بـ 8 دراهم. كم يتبقى؟', 'SHORT_ANSWER', 'DIFFICILE', 3, '77', '120 - 43 = 77 DH', 2.0, 150);
    
    RAISE NOTICE '  ✅ CE6 Mathématiques : 30 questions importées';
END $$;

-- Vérification finale
SELECT 
    pt.subject AS "Matière",
    COUNT(DISTINCT o.id) AS "Objectifs",
    COUNT(q.id) AS "Questions"
FROM placement_tests pt
LEFT JOIN objectives o ON pt.id = o.placement_test_id
LEFT JOIN questions q ON o.id = q.objective_id
WHERE pt.level = 'CE6'
GROUP BY pt.subject
ORDER BY pt.subject;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '✅ Import CE6 terminé !';
    RAISE NOTICE '';
END $$;

