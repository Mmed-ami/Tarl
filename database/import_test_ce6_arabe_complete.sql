-- ============================================
-- IMPORT COMPLET DU TEST CE6 ARABE
-- Créé par : Système TARL
-- Date : 11 octobre 2025
-- Test de positionnement conforme au programme marocain
-- ============================================

-- Connexion à la base de données
\c tarl_assessments;

-- ============================================
-- 1. CRÉER LE TEST DE POSITIONNEMENT CE6 ARABE
-- ============================================

INSERT INTO placement_tests (
    subject,
    level,
    level_display_name,
    description,
    duration_minutes,
    max_questions,
    passing_threshold,
    objectives_count,
    is_active,
    created_at,
    updated_at
) VALUES (
    'arabe',
    'ce6',
    'CE6 - Sixième Année',
    'رائز الموضعة في اللغة العربية للمستوى السادس ابتدائي. يقيم 6 محاور: القراءة، الفهم، النحو، الصرف، الإملاء والتعبير. مطابق للبرنامج المغربي.',
    45,
    20,
    60.00,
    6,
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) ON CONFLICT (subject, level) DO NOTHING;

-- Récupérer l'ID du test
DO $$
DECLARE
    test_id_var INTEGER;
    obj_lecture_id INTEGER;
    obj_comprehension_id INTEGER;
    obj_grammaire_id INTEGER;
    obj_sarf_id INTEGER;
    obj_orthographe_id INTEGER;
    obj_expression_id INTEGER;
BEGIN
    -- Récupérer l'ID du test CE6 Arabe
    SELECT id INTO test_id_var FROM placement_tests WHERE level = 'ce6' AND subject = 'arabe';
    
    IF test_id_var IS NULL THEN
        RAISE EXCEPTION 'Erreur: Le test CE6 Arabe n''a pas été créé correctement';
    END IF;

-- ============================================
-- 2. CRÉER LES 6 OBJECTIFS
-- ============================================

-- OBJECTIF 1 : القراءة (Lecture)
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    1,
    'القراءة والنطق الصحيح',
    'قراءة الكلمات والجمل والنصوص القصيرة بشكل صحيح. التعرف على الحروف والحركات.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_lecture_id;

-- OBJECTIF 2 : الفهم (Compréhension)
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    2,
    'الفهم والاستيعاب',
    'فهم معنى النص، تحديد الأفكار الرئيسية، الإجابة على أسئلة حول النص.',
    4,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_comprehension_id;

-- OBJECTIF 3 : النحو (Grammaire)
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    3,
    'النحو والإعراب',
    'التعرف على أنواع الكلمات (اسم، فعل، حرف). تحديد الفاعل والمفعول. الإعراب.',
    4,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_grammaire_id;

-- OBJECTIF 4 : الصرف (Conjugaison)
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    4,
    'الصرف والتحويل',
    'تصريف الأفعال في الماضي والمضارع والأمر. التعرف على الضمائر.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_sarf_id;

-- OBJECTIF 5 : الإملاء (Orthographe)
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    5,
    'الإملاء والكتابة الصحيحة',
    'كتابة الكلمات الشائعة بشكل صحيح. التمييز بين الحروف المتشابهة. الهمزة.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_orthographe_id;

-- OBJECTIF 6 : التعبير (Expression)
INSERT INTO placement_test_objectives (
    test_id,
    objective_number,
    title,
    description,
    questions_count,
    passing_threshold,
    created_at,
    updated_at
) VALUES (
    test_id_var,
    6,
    'التعبير الكتابي',
    'بناء جمل صحيحة. تنظيم الأفكار. استخدام علامات الترقيم.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_expression_id;

-- ============================================
-- 3. CRÉER LES 20 QUESTIONS
-- ============================================

-- OBJECTIF 1 : القراءة (3 questions)

-- Q1 : قراءة كلمة
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_lecture_id, 1,
    'اقرأ هذه الكلمة: "مَدْرَسَة"
Lis ce mot : "مَدْرَسَة" (madrasa - école)',
    'text',
    NULL,
    'مدرسة',
    'القراءة الصحيحة تتطلب نطق الحركات بشكل صحيح: مَدْ-رَ-سَة',
    'facile',
    60,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q2 : التعرف على الحرف
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_lecture_id, 2,
    'أي كلمة تبدأ بحرف "ك"؟
Quel mot commence par la lettre "ك" (kaf)?',
    'multiple_choice',
    '["قلم", "كتاب", "باب", "نافذة"]',
    'كتاب',
    'كتاب (kitab - livre) يبدأ بحرف الكاف',
    'facile',
    60,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q3 : قراءة جملة
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_lecture_id, 3,
    'أكمل الجملة: "يذهب الطالب إلى _____"
Complète la phrase : "يذهب الطالب إلى _____" (L''étudiant va à _____)',
    'multiple_choice',
    '["المدرسة", "السوق", "البيت", "الحديقة"]',
    'المدرسة',
    'المدرسة (l''école) هي الإجابة المنطقية للطالب',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 2 : الفهم (4 questions)

-- Q4 : فهم النص
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 4,
    'النص: "يستيقظ أحمد كل صباح في الساعة السابعة. يذهب إلى المدرسة مشياً على الأقدام."
السؤال: كيف يذهب أحمد إلى المدرسة؟
Texte : Ahmed se réveille chaque matin à 7h. Il va à l''école à pied.
Question : Comment Ahmed va-t-il à l''école ?',
    'multiple_choice',
    '["بالسيارة", "بالحافلة", "مشياً على الأقدام", "بالدراجة"]',
    'مشياً على الأقدام',
    'في النص يقول "يذهب إلى المدرسة مشياً على الأقدام"',
    'facile',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q5 : الفكرة الرئيسية
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 5,
    'النص: "الماء ضروري للحياة. نحتاج إلى الماء للشرب والطهي والنظافة."
ما هي الفكرة الرئيسية؟
Texte : L''eau est nécessaire pour la vie. Nous avons besoin d''eau pour boire, cuisiner et nous laver.
Quelle est l''idée principale ?',
    'multiple_choice',
    '["الماء مهم", "أهمية الماء للحياة", "الماء للشرب", "الماء نظيف"]',
    'أهمية الماء للحياة',
    'الفكرة الرئيسية تلخص النص كاملا: أهمية الماء للحياة',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q6 : المفردات
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 6,
    'في الجملة "الأسد يزأر في الغابة"، ماذا تعني "يزأر"؟
Dans "الأسد يزأر في الغابة" (Le lion rugit dans la forêt), que signifie "يزأر"?',
    'multiple_choice',
    '["ينام", "يصرخ بقوة", "يأكل", "يجري"]',
    'يصرخ بقوة',
    'يزأر تعني إصدار صوت قوي (خاص بالأسد)',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q7 : الاستنتاج
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 7,
    'النص: "أخذت فاطمة معطفها ومظلتها قبل الخروج."
ما هو الطقس على الأرجح؟
Texte : Fatima a pris son manteau et son parapluie avant de sortir.
Quel temps fait-il probablement ?',
    'multiple_choice',
    '["مشمس", "ممطر", "حار", "ثلجي"]',
    'ممطر',
    'المعطف والمظلة يدلان على الطقس الممطر',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 3 : النحو (4 questions)

-- Q8 : نوع الكلمة
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 8,
    'في الجملة "يلعب الولد الكرة"، ما هو الفعل؟
Dans "يلعب الولد الكرة" (Le garçon joue au ballon), quel est le verbe ?',
    'multiple_choice',
    '["يلعب", "الولد", "الكرة", "ال"]',
    'يلعب',
    'الفعل يدل على الحدث أو الحركة. هنا "يلعب"',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q9 : الفاعل
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 9,
    'ما هو الفاعل في: "كتب التلميذ الدرس"؟
Quel est le sujet dans : "كتب التلميذ الدرس" (L''élève a écrit la leçon) ?',
    'multiple_choice',
    '["كتب", "التلميذ", "الدرس", "لا شيء"]',
    'التلميذ',
    'الفاعل هو من قام بالفعل. هنا "التلميذ" هو من كتب',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q10 : المفعول به
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 10,
    'ما هو المفعول به في: "قرأت الطالبة القصة"؟
Quel est le complément d''objet dans : "قرأت الطالبة القصة" (L''étudiante a lu l''histoire) ?',
    'multiple_choice',
    '["قرأت", "الطالبة", "القصة", "لا شيء"]',
    'القصة',
    'المفعول به هو ما وقع عليه فعل الفاعل. هنا "القصة"',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q11 : الإعراب
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 11,
    'أعرب كلمة "المعلم" في: "جاء المعلم"
Quelle est la fonction grammaticale de "المعلم" dans : "جاء المعلم" (Le professeur est venu) ?',
    'multiple_choice',
    '["فاعل", "مفعول به", "مبتدأ", "خبر"]',
    'فاعل',
    '"المعلم" فاعل مرفوع لأنه قام بفعل المجيء',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 4 : الصرف (3 questions)

-- Q12 : المضارع
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_sarf_id, 12,
    'صرّف الفعل "كتب" في المضارع مع "نحن"
Conjugue le verbe "كتب" (écrire) au présent avec "نحن" (nous)',
    'multiple_choice',
    '["نكتب", "تكتب", "يكتب", "أكتب"]',
    'نكتب',
    'الفعل "كتب" مع "نحن" في المضارع: نكتب',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q13 : الماضي
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_sarf_id, 13,
    'أكمل: "_____ الطالب الواجب" (الفعل: أنهى، الماضي)
Complète : "_____ الطالب الواجب" (verbe : terminer, au passé)',
    'multiple_choice',
    '["ينهي", "أنهى", "ينهون", "أنهيت"]',
    'أنهى',
    'الفعل "أنهى" في الماضي مع الطالب (هو): أنهى',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q14 : الأمر
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_sarf_id, 14,
    'صرّف الفعل "قرأ" في صيغة الأمر مع "أنتَ"
Conjugue "قرأ" (lire) à l''impératif avec "أنتَ" (tu)',
    'multiple_choice',
    '["اقرأ", "قرأت", "تقرأ", "يقرأ"]',
    'اقرأ',
    'فعل الأمر من "قرأ" مع "أنتَ": اقرأ',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 5 : الإملاء (3 questions)

-- Q15 : التاء المربوطة والمفتوحة
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_orthographe_id, 15,
    'أي كلمة مكتوبة بشكل صحيح؟
Quel mot est correctement écrit ?',
    'multiple_choice',
    '["مدرست", "مدرسه", "مدرسة", "مدرسا"]',
    'مدرسة',
    'الكلمة الصحيحة هي "مدرسة" بالتاء المربوطة',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q16 : الهمزة
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_orthographe_id, 16,
    'اختر الكتابة الصحيحة:
Choisis l''écriture correcte :',
    'multiple_choice',
    '["سؤال", "سوال", "سئال", "سوءال"]',
    'سؤال',
    'الكتابة الصحيحة هي "سؤال" بالهمزة على الواو',
    'difficile',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q17 : التنوين
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_orthographe_id, 17,
    'أكمل بالتنوين المناسب: "قرأت كتاب___"
Complète avec le tanwin approprié : "قرأت كتاب___" (J''ai lu un livre)',
    'multiple_choice',
    '["ً", "ٌ", "ٍ", "َ"]',
    'ً',
    'كتاباً منصوب لأنه مفعول به، فيأخذ تنوين الفتح',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 6 : التعبير (3 questions)

-- Q18 : بناء جملة
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_expression_id, 18,
    'رتب الكلمات لتكوين جملة صحيحة: "الحديقة / في / الأطفال / يلعبون"
Remets les mots dans l''ordre : "الحديقة / في / الأطفال / يلعبون"',
    'text',
    NULL,
    'يلعبون الأطفال في الحديقة',
    'الترتيب الصحيح: الفعل + الفاعل + المكان. أو: الأطفال يلعبون في الحديقة',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q19 : علامات الترقيم
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_expression_id, 19,
    'ما علامة الترقيم المناسبة: "كم عمرك"
Quelle ponctuation convient : "كم عمرك" (Quel âge as-tu)',
    'multiple_choice',
    '[".", "؟", "!", "،"]',
    '؟',
    'إنه سؤال، فنضع علامة الاستفهام',
    'facile',
    60,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q20 : تعبير بسيط
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_expression_id, 20,
    'اكتب جملة تستخدم فيها كلمتي "الشمس" و "تشرق"
Écris une phrase utilisant les mots "الشمس" (le soleil) et "تشرق" (se lever)',
    'text',
    NULL,
    'تشرق الشمس في الصباح',
    'مثال لجملة صحيحة تستخدم الكلمتين مع معنى منطقي',
    'moyen',
    180,
    3.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

END $$;

-- ============================================
-- 4. VÉRIFICATION
-- ============================================

\echo '✅ Test CE6 Arabe importé avec succès!'
\echo '📊 20 questions réparties en 6 objectifs'
\echo '⏱  Durée: 45 minutes'

