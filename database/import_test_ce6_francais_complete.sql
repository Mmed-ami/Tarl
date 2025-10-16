-- ============================================
-- IMPORT COMPLET DU TEST CE6 FRANÇAIS
-- Créé par : Système TARL
-- Date : 11 octobre 2025
-- Test de positionnement conforme au programme marocain
-- ============================================

-- Connexion à la base de données
\c tarl_assessments;

-- ============================================
-- 1. CRÉER LE TEST DE POSITIONNEMENT CE6 FRANÇAIS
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
    'français',
    'ce6',
    'CE6 - Sixième Année',
    'Test de positionnement en français pour le niveau CE6 (6ème année primaire). Évalue 6 axes de compétences : Lecture, Compréhension, Grammaire, Conjugaison, Orthographe et Expression. Conforme au programme marocain.',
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
    obj_conjugaison_id INTEGER;
    obj_orthographe_id INTEGER;
    obj_expression_id INTEGER;
BEGIN
    -- Récupérer l'ID du test CE6 Français
    SELECT id INTO test_id_var FROM placement_tests WHERE level = 'ce6' AND subject = 'français';
    
    IF test_id_var IS NULL THEN
        RAISE EXCEPTION 'Erreur: Le test CE6 Français n''a pas été créé correctement';
    END IF;

-- ============================================
-- 2. CRÉER LES 6 OBJECTIFS
-- ============================================

-- OBJECTIF 1 : LECTURE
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
    'Lecture et Déchiffrage',
    'Lire correctement des mots, des phrases et des textes courts. Reconnaître les sons et syllabes.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_lecture_id;

-- OBJECTIF 2 : COMPRÉHENSION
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
    'Compréhension de Texte',
    'Comprendre le sens d''un texte, identifier les idées principales, répondre à des questions sur un texte.',
    4,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_comprehension_id;

-- OBJECTIF 3 : GRAMMAIRE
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
    'Grammaire et Analyse',
    'Identifier les natures de mots (nom, verbe, adjectif). Reconnaître le sujet, le verbe. Accorder les mots.',
    4,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_grammaire_id;

-- OBJECTIF 4 : CONJUGAISON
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
    'Conjugaison',
    'Conjuguer les verbes au présent, futur, passé composé et imparfait. Reconnaître les temps.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_conjugaison_id;

-- OBJECTIF 5 : ORTHOGRAPHE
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
    'Orthographe',
    'Écrire correctement les mots courants. Respecter les accords. Utiliser les homophones.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_orthographe_id;

-- OBJECTIF 6 : EXPRESSION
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
    'Expression Écrite',
    'Construire des phrases correctes. Organiser ses idées. Utiliser la ponctuation.',
    3,
    60.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
) RETURNING id INTO obj_expression_id;

-- ============================================
-- 3. CRÉER LES 20 QUESTIONS
-- ============================================

-- OBJECTIF 1 : LECTURE (3 questions)

-- Q1 : Lecture de mot
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_lecture_id, 1,
    'Lis ce mot à voix haute : "Bibliothèque"
اقرأ هذه الكلمة بصوت عالٍ: "Bibliothèque"',
    'text',
    NULL,
    'Bibliothèque',
    'La lecture correcte nécessite de décomposer le mot en syllabes : Bi-bli-o-thè-que',
    'moyen',
    60,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q2 : Reconnaissance de son
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_lecture_id, 2,
    'Quel mot contient le son "an" ?
أي كلمة تحتوي على صوت "an"؟',
    'multiple_choice',
    '["Lampe", "Manger", "Livre", "Porte"]',
    'Manger',
    'Le mot "Manger" contient le son "an" : M-an-ger',
    'facile',
    60,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q3 : Lecture de phrase
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_lecture_id, 3,
    'Complète cette phrase : "Le chat _____ sur le tapis."
أكمل هذه الجملة: "Le chat _____ sur le tapis."',
    'multiple_choice',
    '["dort", "dormir", "dormi", "dors"]',
    'dort',
    'Le verbe "dormir" se conjugue à la 3ème personne du singulier : "dort"',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 2 : COMPRÉHENSION (4 questions)

-- Q4 : Compréhension de texte
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 4,
    'Texte : "Sara va à l''école tous les matins. Elle aime apprendre le français et les mathématiques."
Question : Que fait Sara tous les matins ?
النص: "سارة تذهب إلى المدرسة كل صباح. إنها تحب تعلم الفرنسية والرياضيات."
السؤال: ماذا تفعل سارة كل صباح؟',
    'multiple_choice',
    '["Elle dort", "Elle va à l''école", "Elle joue", "Elle mange"]',
    'Elle va à l''école',
    'Dans le texte, il est dit "Sara va à l''école tous les matins"',
    'facile',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q5 : Idée principale
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 5,
    'Texte : "Les oiseaux migrent vers le sud en hiver pour trouver de la chaleur et de la nourriture."
Quelle est l''idée principale ?
النص: "تهاجر الطيور جنوبا في الشتاء للعثور على الدفء والطعام."
ما هي الفكرة الرئيسية؟',
    'multiple_choice',
    '["Les oiseaux volent", "Les oiseaux migrent en hiver", "L''hiver est froid", "Le sud est chaud"]',
    'Les oiseaux migrent en hiver',
    'L''idée principale résume tout le texte : pourquoi et quand les oiseaux migrent',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q6 : Vocabulaire en contexte
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 6,
    'Dans la phrase "Le lion rugit dans la savane", que signifie "rugir" ?
في الجملة "Le lion rugit dans la savane"، ماذا تعني "rugir"؟',
    'multiple_choice',
    '["Dormir", "Crier fort", "Manger", "Courir"]',
    'Crier fort',
    'Rugir signifie pousser un cri puissant (spécifique au lion)',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q7 : Inférence
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_comprehension_id, 7,
    'Texte : "Ahmed ouvre son parapluie en sortant de la maison."
Quel temps fait-il probablement ?
النص: "يفتح أحمد مظلته عند الخروج من المنزل."
ما هو الطقس على الأرجح؟',
    'multiple_choice',
    '["Il fait beau", "Il pleut", "Il fait chaud", "Il neige"]',
    'Il pleut',
    'On utilise un parapluie quand il pleut',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 3 : GRAMMAIRE (4 questions)

-- Q8 : Nature des mots
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 8,
    'Dans la phrase "Le petit chien aboie", quel est le nom ?
في الجملة "Le petit chien aboie"، ما هو الاسم؟',
    'multiple_choice',
    '["Le", "petit", "chien", "aboie"]',
    'chien',
    'Le nom désigne un être ou une chose. Ici, c''est "chien"',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q9 : Identifier le verbe
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 9,
    'Quel est le verbe dans : "Les enfants jouent dans le jardin" ?
ما هو الفعل في: "Les enfants jouent dans le jardin"؟',
    'multiple_choice',
    '["enfants", "jouent", "dans", "jardin"]',
    'jouent',
    'Le verbe exprime l''action. Ici, c''est "jouent"',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q10 : Accord
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 10,
    'Complète : "Les fleurs sont ______"
أكمل: "Les fleurs sont ______"',
    'multiple_choice',
    '["belle", "beau", "belles", "beaux"]',
    'belles',
    'L''adjectif s''accorde avec le nom : "fleurs" est féminin pluriel, donc "belles"',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q11 : Sujet du verbe
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_grammaire_id, 11,
    'Quel est le sujet dans : "Marie et Sophie lisent un livre" ?
ما هو الفاعل في: "Marie et Sophie lisent un livre"؟',
    'multiple_choice',
    '["Marie", "Sophie", "Marie et Sophie", "un livre"]',
    'Marie et Sophie',
    'Le sujet fait l''action du verbe. Ici, ce sont "Marie et Sophie" qui lisent',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 4 : CONJUGAISON (3 questions)

-- Q12 : Présent
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_conjugaison_id, 12,
    'Conjugue le verbe "avoir" au présent : "Nous _____ un nouveau professeur"
صرف الفعل "avoir" في المضارع: "Nous _____ un nouveau professeur"',
    'multiple_choice',
    '["avons", "avez", "ont", "as"]',
    'avons',
    'Avoir au présent avec "nous" : nous avons',
    'facile',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q13 : Futur
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_conjugaison_id, 13,
    'Conjugue "aller" au futur : "Demain, je _____ au marché"
صرف "aller" في المستقبل: "Demain, je _____ au marché"',
    'multiple_choice',
    '["vais", "irai", "allais", "suis allé"]',
    'irai',
    'Aller au futur avec "je" : j''irai',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q14 : Passé composé
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_conjugaison_id, 14,
    'Complète au passé composé : "Hier, tu _____ (manger) une pomme"
أكمل في الماضي المركب: "Hier, tu _____ (manger) une pomme"',
    'multiple_choice',
    '["manges", "mangeras", "as mangé", "mangeais"]',
    'as mangé',
    'Passé composé = auxiliaire avoir/être au présent + participe passé : tu as mangé',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 5 : ORTHOGRAPHE (3 questions)

-- Q15 : Homophones
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_orthographe_id, 15,
    'Complète : "Il va _____ la plage"
أكمل: "Il va _____ la plage"',
    'multiple_choice',
    '["a", "à", "as", "ah"]',
    'à',
    '"à" avec accent = préposition de lieu. "a" sans accent = verbe avoir',
    'moyen',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q16 : Accord pluriel
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_orthographe_id, 16,
    'Écris au pluriel : "Un animal" → "Des _____"
اكتب في الجمع: "Un animal" → "Des _____"',
    'text',
    NULL,
    'animaux',
    'Le pluriel de "animal" est irrégulier : des animaux (et non animals)',
    'difficile',
    90,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q17 : Accent
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_orthographe_id, 17,
    'Quel mot est correctement écrit ?
أي كلمة مكتوبة بشكل صحيح؟',
    'multiple_choice',
    '["eleève", "eleve", "élève", "éléve"]',
    'élève',
    'Le mot "élève" prend deux accents aigus : é-lè-ve',
    'moyen',
    90,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- OBJECTIF 6 : EXPRESSION (3 questions)

-- Q18 : Construction de phrase
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_expression_id, 18,
    'Remets les mots dans l''ordre : "dans / chante / oiseau / L'' / arbre / l''"
رتب الكلمات: "dans / chante / oiseau / L'' / arbre / l''"',
    'text',
    NULL,
    'L''oiseau chante dans l''arbre',
    'L''ordre correct est : Sujet + Verbe + Complément',
    'moyen',
    120,
    2.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q19 : Ponctuation
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_expression_id, 19,
    'Quelle ponctuation mettre à la fin : "Quel âge as-tu"
ما هي علامة الترقيم التي يجب وضعها في النهاية: "Quel âge as-tu"',
    'multiple_choice',
    '[".", "?", "!", ","]',
    '?',
    'C''est une question, donc on met un point d''interrogation',
    'facile',
    60,
    1.0,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);

-- Q20 : Expression simple
INSERT INTO placement_test_questions (
    test_id, objective_id, question_number, question_text, question_type,
    options, correct_answer, explanation, difficulty_level, time_limit_seconds, points, created_at, updated_at
) VALUES (
    test_id_var, obj_expression_id, 20,
    'Écris une phrase avec les mots : "école" et "amis"
اكتب جملة بالكلمات: "école" و "amis"',
    'text',
    NULL,
    'Je vais à l''école avec mes amis',
    'Exemple de phrase correcte utilisant les deux mots avec un sens logique',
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

\echo '✅ Test CE6 Français importé avec succès!'
\echo '📊 20 questions réparties en 6 objectifs'
\echo '⏱  Durée: 45 minutes'

