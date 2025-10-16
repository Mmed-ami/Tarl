-- =====================================================
-- IMPORT CE6 MATHÉMATIQUES - 5 OBJECTIFS, 25 QUESTIONS
-- Adapté pour la structure tarl_*
-- =====================================================

\c tarl_assessments;

-- Vérifier que le test CE6 Mathématiques existe (assessment_id = 1)

-- =====================================================
-- PARTIE 1 : IMPORTER LES 5 OBJECTIFS
-- =====================================================

-- OBJECTIF 1 : Calcul avancé
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar, description)
VALUES ('CE6', 'Mathématiques', 1, 'Calcul avancé', 'الحساب المتقدم', 'Fractions complexes, puissances, racines');

-- OBJECTIF 2 : Algèbre
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar, description)
VALUES ('CE6', 'Mathématiques', 2, 'Algèbre', 'الجبر', 'Équations, systèmes, fonctions');

-- OBJECTIF 3 : Géométrie avancée
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar, description)
VALUES ('CE6', 'Mathématiques', 3, 'Géométrie avancée', 'الهندسة', 'Pythagore, volumes, trigonométrie');

-- OBJECTIF 4 : Statistiques
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar, description)
VALUES ('CE6', 'Mathématiques', 4, 'Statistiques', 'الإحصاء', 'Moyenne pondérée, écart-type basique');

-- OBJECTIF 5 : Résolution complexe
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar, description)
VALUES ('CE6', 'Mathématiques', 5, 'Résolution complexe', 'حل المسائل', 'Problèmes multi-étapes, raisonnement');

-- =====================================================
-- PARTIE 2 : IMPORTER LES 25 QUESTIONS
-- =====================================================

-- OBJECTIF 1 : Calcul avancé (5 questions)

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, points)
VALUES (1, 1, 1, 'احسب | Calcule : 3/4 ÷ 2/3 = ?', 'MULTIPLE_CHOICE', '["9/8", "6/12", "1/2", "5/7"]'::jsonb, '9/8', '(3/4)×(3/2) = 9/8', 'hard', 3.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 1, 2, 'احسب | Calcule : 5² + 3² = ?', 'FILL_BLANK', '34', '25 + 9 = 34', 'medium', 2.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 1, 3, 'احسب | Calcule : √144 - √81 = ?', 'FILL_BLANK', '3', '12 - 9 = 3', 'medium', 2.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 1, 4, 'احسب | Calcule : 2³ × 2² = ?', 'FILL_BLANK', '32', '8 × 4 = 32 (ou 2⁵)', 'hard', 3.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 1, 5, 'احسب | Calcule : (3,5 × 4,2) - 5,7 = ?', 'FILL_BLANK', '9', '14,7 - 5,7 = 9', 'hard', 3.0);

-- OBJECTIF 2 : Algèbre (5 questions)

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 2, 6, 'حل | Résous : 2x - 5 = 13', 'FILL_BLANK', '9', '2x = 18, x = 9', 'medium', 2.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 2, 7, 'حل | Résous : 3(x+2) = 18', 'FILL_BLANK', '4', 'x+2=6, x=4', 'hard', 3.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 2, 8, 'بسط | Simplifie : 4x - 2x + 5x = ?', 'FILL_BLANK', '7x', '4x-2x+5x = 7x', 'medium', 2.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 2, 9, 'دالة | Si f(x) = 2x + 3, calcule f(5)', 'FILL_BLANK', '13', 'f(5) = 2×5+3 = 13', 'hard', 3.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 2, 10, 'نظام | Système : x+y=10 et x-y=2. Trouve x', 'FILL_BLANK', '6', 'x=6, y=4', 'hard', 4.0);

-- OBJECTIF 3 : Géométrie avancée (5 questions)

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 3, 11, 'فيثاغورس | Triangle rectangle : côtés 5 et 12. Hypoténuse ?', 'FILL_BLANK', '13', '5²+12²=25+144=169, √169=13', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 3, 12, 'حجم أسطوانة | Volume cylindre : r=3cm, h=10cm (π=3,14)', 'FILL_BLANK', '282.6', 'V=π×r²×h=3,14×9×10=282,6 cm³', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 3, 13, 'حجم هرم | Volume pyramide : base=25 m², hauteur=12m', 'FILL_BLANK', '100', 'V=(25×12)÷3=100 m³', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 3, 14, 'مساحة شبه منحرف | Aire trapèze : B=12, b=8, h=5', 'FILL_BLANK', '50', 'A=((12+8)×5)÷2=50', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 3, 15, 'في مثلث متساوي الساقين، الزاويتان القاعديتان متساويتان. إذا كانت إحداهما 65°، فما الزاوية الثالثة؟ | Triangle isocèle : angles base = 65°. Troisième angle ?', 'FILL_BLANK', '50', '180-(65+65)=50°', 'hard', 4.0);

-- OBJECTIF 4 : Statistiques (5 questions)

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 4, 16, 'متوسط موزون | Moyenne pondérée : 12(×2), 15(×3), 18(×1)', 'FILL_BLANK', '14.5', '(12×2+15×3+18×1)÷6=14,5', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 4, 17, 'وسيط | Médiane de : 5, 8, 12, 15, 18, 22', 'FILL_BLANK', '13.5', '(12+15)÷2 = 13,5', 'medium', 2.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 4, 18, 'منوال | Mode de : 3, 5, 7, 5, 9, 5, 11', 'FILL_BLANK', '5', 'Valeur la plus fréquente = 5', 'easy', 2.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, explanation, difficulty_level, points)
VALUES (1, 4, 19, 'احتمال | Probabilité de 2 piles consécutifs (pièce équilibrée)', 'MULTIPLE_CHOICE', '["1/2", "1/4", "1/8", "2/3"]'::jsonb, '1/4', '(1/2)×(1/2) = 1/4', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 4, 20, 'نسبة مئوية | Dans une classe de 30 : 18 filles. Pourcentage de filles ?', 'FILL_BLANK', '60', '(18÷30)×100 = 60%', 'medium', 3.0);

-- OBJECTIF 5 : Résolution complexe (5 questions)

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 5, 21, 'سيارة تسير بسرعة 90 كلم/س. كم تقطع في 2,5 ساعة؟ | Voiture à 90 km/h pendant 2,5h. Distance ?', 'FILL_BLANK', '225', '90 × 2,5 = 225 km', 'medium', 3.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 5, 22, 'خزان 500 لتر يفرغ بمعدل 25 لتر/دقيقة. كم دقيقة للإفراغ الكامل؟ | Réservoir 500L vidé à 25L/min. Temps total ?', 'FILL_BLANK', '20', '500 ÷ 25 = 20 minutes', 'hard', 4.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 5, 23, 'مستطيل محيطه 48 سم وطوله ضعف عرضه. ما مساحته؟ | Rectangle : périmètre=48cm, L=2l. Aire ?', 'FILL_BLANK', '128', 'l=8, L=16, A=128 cm²', 'hard', 5.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 5, 24, 'استثمار 5000 درهم بفائدة 4% سنويا. كم بعد سنتين؟ | Investissement 5000 DH à 4%/an. Montant après 2 ans ?', 'FILL_BLANK', '5400', '5000+(5000×0,04×2)=5400 DH', 'hard', 5.0);

INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, correct_answer, explanation, difficulty_level, points)
VALUES (1, 5, 25, 'يعمل 6 عمال مهمة في 8 أيام. كم عاملا لإنجازها في 4 أيام؟ | 6 ouvriers en 8 jours. Combien pour 4 jours ?', 'FILL_BLANK', '12', 'Inversement proportionnel : 12 ouvriers', 'hard', 5.0);

-- =====================================================
-- VÉRIFICATION
-- =====================================================

\echo '=== VÉRIFICATION DES OBJECTIFS ==='
SELECT objective_number, objective_text, objective_text_ar, description 
FROM tarl_objectives 
WHERE level = 'CE6' AND subject = 'Mathématiques'
ORDER BY objective_number;

\echo ''
\echo '=== VÉRIFICATION DES QUESTIONS ==='
SELECT question_number, objective_number, LEFT(question_text, 50) as question, difficulty_level, points
FROM tarl_questions 
WHERE assessment_id = 1
ORDER BY question_number;

\echo ''
\echo '=== STATISTIQUES ==='
SELECT 
    'Total Objectifs' as type,
    COUNT(DISTINCT objective_number) as count
FROM tarl_objectives
WHERE level = 'CE6' AND subject = 'Mathématiques'
UNION ALL
SELECT 
    'Total Questions' as type,
    COUNT(*) as count
FROM tarl_questions
WHERE assessment_id = 1
UNION ALL
SELECT 
    'Total Points' as type,
    SUM(points)::integer as count
FROM tarl_questions
WHERE assessment_id = 1;

\echo ''
\echo '✅ Import terminé avec succès!'
\echo '📊 5 objectifs et 25 questions importés pour CE6 Mathématiques'

