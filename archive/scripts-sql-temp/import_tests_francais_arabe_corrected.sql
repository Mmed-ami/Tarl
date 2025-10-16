-- ============================================
-- IMPORTATION CORRIGÉE DES TESTS DE POSITIONNEMENT
-- FRANÇAIS ET ARABE - CE1, CE2, CE6
-- ============================================

\c tarl_assessments;

-- Supprimer les tests existants s'ils existent
DELETE FROM placement_tests WHERE subject IN ('francais', 'arabe');

-- ==================== FRANÇAIS CE1 ====================
INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('francais', 'CE1', 'CE1 - المستوى الأول', 'Test de positionnement en Français pour le niveau CE1', 25, 16, 70.00, 4, true, NOW(), NOW());

DO $$
DECLARE
    test_id_fr INTEGER;
    obj_id INTEGER;
BEGIN
    SELECT id INTO test_id_fr FROM placement_tests WHERE subject = 'francais' AND level = 'CE1';

    -- Objectif 1
    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Lecture et décodage', 'Lire et décoder des mots simples', 1, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Lis le mot: CHAT\nOptions: chat, shat, ca', 'chat', 'Le mot CHAT se prononce [chat].', 'multiple_choice', 1, NOW(), NOW()),
    (obj_id, test_id_fr, E'Quel mot pour une MAISON?\nOptions: maison, meson, mayson', 'maison', 'Le mot maison: M-A-I-S-O-N.', 'multiple_choice', 2, NOW(), NOW()),
    (obj_id, test_id_fr, E'Le chat mange. Que fait le chat?\nOptions: dort, mange, court', 'mange', 'Le verbe est "mange".', 'multiple_choice', 3, NOW(), NOW()),
    (obj_id, test_id_fr, E'Je .... à l''école.\nOptions: va, vais, aller', 'vais', 'Avec je: vais', 'multiple_choice', 4, NOW(), NOW());

    -- Objectif 2
    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Compréhension', 'Comprendre des phrases simples', 2, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Marie a un chat noir. Couleur?\nOptions: blanc, noir, gris', 'noir', 'Le texte dit noir.', 'multiple_choice', 5, NOW(), NOW()),
    (obj_id, test_id_fr, E'Papa lit un livre. Que fait Papa?\nOptions: écrit, lit, dessine', 'lit', 'Papa lit.', 'multiple_choice', 6, NOW(), NOW()),
    (obj_id, test_id_fr, E'Les enfants jouent dehors. Où?\nOptions: dedans, dehors', 'dehors', 'Dehors.', 'multiple_choice', 7, NOW(), NOW()),
    (obj_id, test_id_fr, E'Fatima dessine une fleur. Quoi?\nOptions: arbre, fleur, maison', 'une fleur', 'Une fleur.', 'multiple_choice', 8, NOW(), NOW());

    -- Objectif 3
    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Orthographe', 'Écrire correctement', 3, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Mot pour LIVRE?\nOptions: livr, livre, livres', 'livre', 'L-I-V-R-E', 'multiple_choice', 9, NOW(), NOW()),
    (obj_id, test_id_fr, E'un chien, deux ...?\nOptions: chien, chiens', 'chiens', 'Pluriel: chiens', 'multiple_choice', 10, NOW(), NOW()),
    (obj_id, test_id_fr, E'Orthographe?\nOptions: écol, école, ekole', 'école'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Je .... un ballon.\nOptions: a, ai, as', 'ai', 'J''ai', 'multiple_choice', 12, NOW(), NOW());

    -- Objectif 4
    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Grammaire', 'Nom et verbe', 4, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Le chien court. Verbe?\nOptions: chien, court, le', 'court', 'Le verbe: court', 'multiple_choice', 13, NOW(), NOW()),
    (obj_id, test_id_fr, E'une fille, deux ...?\nOptions: fille, filles', 'filles', 'Pluriel: filles', 'multiple_choice', 14, NOW(), NOW()),
    (obj_id, test_id_fr, E'Quel mot est un nom?\nOptions: mange, table, grand', 'table'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Les enfants .... (jouer)\nOptions: joue, jouent', 'jouent'', 'multiple_choice', , NOW(), NOW());

END $$;

-- ==================== FRANÇAIS CE2 ====================
INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('francais', 'CE2', 'CE2 - المستوى الثاني', 'Test de positionnement en Français pour le niveau CE2', 30, 16, 70.00, 4, true, NOW(), NOW());

DO $$
DECLARE
    test_id_fr INTEGER;
    obj_id INTEGER;
BEGIN
    SELECT id INTO test_id_fr FROM placement_tests WHERE subject = 'francais' AND level = 'CE2';

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Lecture', 'Lecture fluide', 1, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Ahmed aime le football. Qui?\nOptions: Ali, Ahmed, Hassan', 'Ahmed'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Rime avec maison?\nOptions: garçon, chanson, livre', 'chanson', 'Maison-chanson', 'multiple_choice', 2, NOW(), NOW()),
    (obj_id, test_id_fr, E'Synonyme de content?\nOptions: triste, heureux, fatigué', 'heureux', 'Content=heureux', 'multiple_choice', 3, NOW(), NOW()),
    (obj_id, test_id_fr, E'Contraire de grand?\nOptions: petit, gros, long', 'petit', 'Grand≠petit', 'multiple_choice', 4, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Compréhension', 'Comprendre des textes', 2, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Lina va à la bibliothèque les mercredis. Quand?\nOptions: lundi, mercredi, vendredi', 'mercredi'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Elle lit des histoires de princesses. Quoi?\nOptions: BD, princesses, magazines', 'des histoires de princesses'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'C''est le printemps! Quelle saison?\nOptions: été, hiver, printemps', 'printemps'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Karim range dans sa chambre. Où?\nOptions: salon, chambre, dehors', 'dans la chambre'', 'multiple_choice', , NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Conjugaison', 'Conjuguer au présent', 3, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Il (manger) une pomme.\nOptions: mange, manges, mangent', 'mange'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Ils chantent. Correct?\nOptions: ils chante, ils chantent', 'ils chantent'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Nous (avoir) un chat.\nOptions: avons, avez, ont', 'avons'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Phrase correcte?\nOptions: Les enfants joue, Les enfants jouent', 'Les enfants jouent'', 'multiple_choice', , NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Grammaire', 'Sujet, verbe, adjectif', 4, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Le chat noir dort. Sujet?\nOptions: chat, noir, dort', 'chat'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Adjectif?\nOptions: maison, belle, courir', 'belle'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'.... fleurs sont rouges.\nOptions: Le, La, Les', 'Les'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Maria dessine un arbre. Verbe?\nOptions: Maria, dessine, arbre', 'dessine'', 'multiple_choice', , NOW(), NOW());

END $$;

-- ==================== FRANÇAIS CE6 ====================
INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES ('francais', 'CE6', 'CE6 - المستوى السادس', 'Test de positionnement en Français pour le niveau CE6', 35, 20, 70.00, 5, true, NOW(), NOW());

DO $$
DECLARE
    test_id_fr INTEGER;
    obj_id INTEGER;
BEGIN
    SELECT id INTO test_id_fr FROM placement_tests WHERE subject = 'francais' AND level = 'CE6';

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Lecture et analyse', 'Analyser des textes', 1, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Les habitants cultivent le blé. Quoi?\nOptions: maïs, blé, riz', 'le blé'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Fête après la récolte. Quand?\nOptions: avant, pendant, après', 'après la récolte'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Depuis des générations?\nOptions: peu, longtemps, hier', 'depuis longtemps'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Thème du texte?\nOptions: village, cuisine, voyages', 'la vie au village'', 'multiple_choice', , NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Compréhension', 'Idées principales', 2, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'L''eau est essentielle. Idée?\nOptions: eau importante, plantes meurent', 'L''eau est importante'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Sans eau?\nOptions: OK, plantes meurent, froid', 'les plantes meurent'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Que faire?\nOptions: boire moins, protéger eau, plus d''eau', 'protéger l''eau'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Synonyme essentielle?\nOptions: inutile, nécessaire, rare', 'nécessaire'', 'multiple_choice', , NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Conjugaison', 'Temps composés', 3, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Hier, je (manger) pizza.\nOptions: mange, mangeais, ai mangé', 'ai mangé'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Demain, nous (partir).\nOptions: partons, partirons, partis', 'partirons'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Présent?\nOptions: viendra, vient, venu', 'Il vient'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Imparfait: je (jouer).\nOptions: joue, jouais, joué', 'jouais'', 'multiple_choice', , NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Grammaire avancée', 'COD, accords', 4, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Marie lit un livre. COD?\nOptions: Marie, lit, livre', 'un livre'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Des fleurs (beau).\nOptions: beau, beaux, belles', 'belles'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Complément lieu: jouent dans le jardin.\nOptions: enfants, jouent, jardin', 'dans le jardin'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Phrase correcte?\nOptions: filles contents, filles contentes', 'Les filles sont contentes'', 'multiple_choice', , NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_fr, 'Expression écrite', 'Phrases complexes', 5, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_fr, E'Il pleut .... je prends parapluie.\nOptions: mais, donc, car', 'donc'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Phrase correcte?\nOptions: Manger j''aime, J''aime chocolat, Chocolat j''aime', 'J''aime manger du chocolat'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Synonyme content: Je suis .....\nOptions: triste, heureux, fatigué', 'heureux'', 'multiple_choice', , NOW(), NOW()),
    (obj_id, test_id_fr, E'Négation: Il fait beau.\nOptions: Il ne fait pas beau, pas beau', 'Il ne fait pas beau', 'Ne...pas', 'multiple_choice', 20, NOW(), NOW());

END $$;

-- ==================== ARABE CE1, CE2, CE6 ====================
INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, passing_threshold, objectives_count, is_active, created_at, updated_at)
VALUES 
('arabe', 'CE1', 'CE1 - المستوى الأول', 'اختبار تحديد المستوى في اللغة العربية للمستوى الأول', 25, 16, 70.00, 4, true, NOW(), NOW()),
('arabe', 'CE2', 'CE2 - المستوى الثاني', 'اختبار تحديد المستوى في اللغة العربية للمستوى الثاني', 30, 16, 70.00, 4, true, NOW(), NOW()),
('arabe', 'CE6', 'CE6 - المستوى السادس', 'اختبار تحديد المستوى في اللغة العربية للمستوى السادس', 35, 20, 70.00, 5, true, NOW(), NOW());

DO $$
DECLARE
    test_id_ar INTEGER;
    obj_id INTEGER;
BEGIN
    -- ARABE CE1
    SELECT id INTO test_id_ar FROM placement_tests WHERE subject = 'arabe' AND level = 'CE1';

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'القراءة والحروف', 'قراءة الحروف العربية', 1, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'اقرأ: كِتَابٌ\nOptions: kitab, katab', 'kitab', 'كتاب', 'multiple_choice', 1, NOW(), NOW()),
    (obj_id, test_id_ar, E'كلمة لقلم؟\nOptions: قلم, كلم, علم', 'قلم', 'قلم', 'multiple_choice', 2, NOW(), NOW()),
    (obj_id, test_id_ar, E'البيت كبير. كيف؟\nOptions: صغير, كبير', 'كبير', 'كبير', 'multiple_choice', 3, NOW(), NOW()),
    (obj_id, test_id_ar, E'أنا ..... المدرسة\nOptions: أذهب, تذهب', 'أذهب', 'أذهب', 'multiple_choice', 4, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'الفهم', 'فهم جمل بسيطة', 2, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'قطة بيضاء. اللون؟\nOptions: أسود, أبيض', 'أبيض', 'أبيض', 'multiple_choice', 5, NOW(), NOW()),
    (obj_id, test_id_ar, E'الولد يلعب. يفعل؟\nOptions: يأكل, يلعب', 'يلعب', 'يلعب', 'multiple_choice', 6, NOW(), NOW()),
    (obj_id, test_id_ar, E'الطقس جميل. كيف؟\nOptions: بارد, جميل', 'جميل', 'جميل', 'multiple_choice', 7, NOW(), NOW()),
    (obj_id, test_id_ar, E'أحمد يرسم شجرة. ماذا؟\nOptions: بيت, شجرة', 'شجرة', 'شجرة', 'multiple_choice', 8, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'الكتابة', 'كتابة صحيحة', 3, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'كتابة كتاب\nOptions: كتاب, كطاب', 'كتاب', 'كتاب', 'multiple_choice', 9, NOW(), NOW()),
    (obj_id, test_id_ar, E'ولد، ولدان، ...\nOptions: ولدين, أولاد', 'أولاد', 'أولاد', 'multiple_choice', 10, NOW(), NOW()),
    (obj_id, test_id_ar, E'كتابة صحيحة\nOptions: مدرصة, مدرسة', 'مدرسة', 'مدرسة', 'multiple_choice', 11, NOW(), NOW()),
    (obj_id, test_id_ar, E'عندي .... واحد\nOptions: كتاب, كتب', 'كتاب', 'كتاب', 'multiple_choice', 12, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'القواعد', 'اسم وفعل', 4, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'الطفل يلعب. الفعل؟\nOptions: الطفل, يلعب', 'يلعب', 'يلعب', 'multiple_choice', 13, NOW(), NOW()),
    (obj_id, test_id_ar, E'بنت، بنتان، ...\nOptions: بنتين, بنات', 'بنات', 'بنات', 'multiple_choice', 14, NOW(), NOW()),
    (obj_id, test_id_ar, E'اسم؟\nOptions: يأكل, طاولة', 'طاولة', 'طاولة', 'multiple_choice', 15, NOW(), NOW()),
    (obj_id, test_id_ar, E'الأطفال ....(يلعب)\nOptions: يلعب, يلعبون', 'يلعبون', 'يلعبون', 'multiple_choice', 16, NOW(), NOW());

    -- ARABE CE2
    SELECT id INTO test_id_ar FROM placement_tests WHERE subject = 'arabe' AND level = 'CE2';

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'القراءة', 'قراءة بطلاقة', 1, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'محمد يلعب كرة. من؟\nOptions: علي, محمد', 'محمد', 'محمد', 'multiple_choice', 1, NOW(), NOW()),
    (obj_id, test_id_ar, E'مشابه كِتَابٌ؟\nOptions: قلم, طِوَالٌ', 'طِوَالٌ', 'طوال', 'multiple_choice', 2, NOW(), NOW()),
    (obj_id, test_id_ar, E'معنى سعيد?\nOptions: حزين, مسرور', 'مسرور', 'مسرور', 'multiple_choice', 3, NOW(), NOW()),
    (obj_id, test_id_ar, E'عكس كبير?\nOptions: صغير, طويل', 'صغير', 'صغير', 'multiple_choice', 4, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'الفهم', 'فهم نصوص', 2, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'سلمى المكتبة الأربعاء. متى?\nOptions: الإثنين, الأربعاء', 'الأربعاء', 'الأربعاء', 'multiple_choice', 5, NOW(), NOW()),
    (obj_id, test_id_ar, E'تقرأ قصص مصورة. ماذا?\nOptions: كتب, قصص', 'القصص المصورة', 'قصص', 'multiple_choice', 6, NOW(), NOW()),
    (obj_id, test_id_ar, E'إنه الربيع! أي فصل?\nOptions: الصيف, الربيع', 'الربيع', 'الربيع', 'multiple_choice', 7, NOW(), NOW()),
    (obj_id, test_id_ar, E'كريم يرتب في غرفته. أين?\nOptions: الصالون, الغرفة', 'في الغرفة', 'الغرفة', 'multiple_choice', 8, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'التصريف', 'تصريف مضارع', 3, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'هو (أكل) تفاحة.\nOptions: يأكل, تأكل', 'يأكل', 'يأكل', 'multiple_choice', 9, NOW(), NOW()),
    (obj_id, test_id_ar, E'صحيح؟\nOptions: هم يلعبو, هم يلعبون', 'هم يلعبون', 'يلعبون', 'multiple_choice', 10, NOW(), NOW()),
    (obj_id, test_id_ar, E'نحن (لديه) قطة.\nOptions: لدينا, لديكم', 'لدينا', 'لدينا', 'multiple_choice', 11, NOW(), NOW()),
    (obj_id, test_id_ar, E'جملة صحيحة؟\nOptions: الأطفال يلعب, الأطفال يلعبون', 'الأطفال يلعبون', 'يلعبون', 'multiple_choice', 12, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'القواعد', 'فاعل وصفة', 4, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'القط الأسود ينام. الفاعل?\nOptions: القط, الأسود', 'القط', 'القط', 'multiple_choice', 13, NOW(), NOW()),
    (obj_id, test_id_ar, E'صفة؟\nOptions: بيت, جميل', 'جميل', 'جميل', 'multiple_choice', 14, NOW(), NOW()),
    (obj_id, test_id_ar, E'.... زهور حمراء.\nOptions: ال, في', 'ال', 'ال', 'multiple_choice', 15, NOW(), NOW()),
    (obj_id, test_id_ar, E'مريم ترسم. الفعل؟\nOptions: مريم, ترسم', 'ترسم', 'ترسم', 'multiple_choice', 16, NOW(), NOW());

    -- ARABE CE6
    SELECT id INTO test_id_ar FROM placement_tests WHERE subject = 'arabe' AND level = 'CE6';

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'القراءة والتحليل', 'تحليل نصوص', 1, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'يزرعون القمح. ماذا?\nOptions: الذرة, القمح', 'القمح', 'القمح', 'multiple_choice', 1, NOW(), NOW()),
    (obj_id, test_id_ar, E'احتفال بعد الحصاد. متى?\nOptions: قبل, بعد', 'بعد الحصاد', 'بعد', 'multiple_choice', 2, NOW(), NOW()),
    (obj_id, test_id_ar, E'منذ أجيال؟\nOptions: قليل, زمن طويل', 'منذ زمن طويل', 'طويل', 'multiple_choice', 3, NOW(), NOW()),
    (obj_id, test_id_ar, E'الموضوع؟\nOptions: الحياة, الطبخ', 'الحياة في القرية', 'القرية', 'multiple_choice', 4, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'الفهم المعمق', 'أفكار رئيسية', 2, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'الماء ضروري. الفكرة?\nOptions: الماء مهم, النباتات', 'الماء مهم', 'مهم', 'multiple_choice', 5, NOW(), NOW()),
    (obj_id, test_id_ar, E'بدون ماء؟\nOptions: كل شيء OK, تموت النباتات', 'تموت النباتات', 'تموت', 'multiple_choice', 6, NOW(), NOW()),
    (obj_id, test_id_ar, E'ماذا نفعل؟\nOptions: نشرب أقل, نحمي الماء', 'نحمي الماء', 'نحمي', 'multiple_choice', 7, NOW(), NOW()),
    (obj_id, test_id_ar, E'مرادف ضروري؟\nOptions: غير مفيد, لازم', 'لازم', 'لازم', 'multiple_choice', 8, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'التصريف المتقدم', 'أزمنة مختلفة', 3, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'أمس، أنا (أكل).\nOptions: آكل, أكلت', 'أكلت', 'أكلت', 'multiple_choice', 9, NOW(), NOW()),
    (obj_id, test_id_ar, E'غداً، نحن (ذهب).\nOptions: نذهب, سنذهب', 'سنذهب', 'سنذهب', 'multiple_choice', 10, NOW(), NOW()),
    (obj_id, test_id_ar, E'مضارع?\nOptions: سيأتي, يأتي, أتى', 'يأتي', 'يأتي', 'multiple_choice', 11, NOW(), NOW()),
    (obj_id, test_id_ar, E'كنت صغيراً، (لعب).\nOptions: ألعب, كنت ألعب', 'كنت ألعب', 'كنت', 'multiple_choice', 12, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'القواعد المتقدمة', 'مفعول وتوافق', 4, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'مريم تقرأ كتاباً. المفعول?\nOptions: مريم, كتاباً', 'كتاباً', 'كتاباً', 'multiple_choice', 13, NOW(), NOW()),
    (obj_id, test_id_ar, E'زهور (جميل).\nOptions: جميل, جميلات', 'جميلات', 'جميلات', 'multiple_choice', 14, NOW(), NOW()),
    (obj_id, test_id_ar, E'يلعبون في الحديقة. المكان?\nOptions: يلعبون, في الحديقة', 'في الحديقة', 'الحديقة', 'multiple_choice', 15, NOW(), NOW()),
    (obj_id, test_id_ar, E'صحيح؟\nOptions: البنات مسرورون, البنات مسرورات', 'البنات مسرورات', 'مسرورات', 'multiple_choice', 16, NOW(), NOW());

    INSERT INTO placement_test_objectives (test_id, title, description, objective_number, questions_count, passing_threshold, created_at, updated_at)
    VALUES (test_id_ar, 'التعبير', 'جمل معقدة', 5, 4, 70.00, NOW(), NOW())
    RETURNING id INTO obj_id;

    INSERT INTO placement_test_questions (objective_id, test_id, question_text, correct_answer, explanation, question_type, question_number, created_at, updated_at) VALUES
    (obj_id, test_id_ar, E'تمطر .... آخذ مظلتي.\nOptions: لكن, لذلك', 'لذلك', 'لذلك', 'multiple_choice', 17, NOW(), NOW()),
    (obj_id, test_id_ar, E'جملة صحيحة؟\nOptions: أكل أحب, أحب أن آكل', 'أحب أن آكل الشوكولاتة', 'أحب', 'multiple_choice', 18, NOW(), NOW()),
    (obj_id, test_id_ar, E'مرادف سعيد: أنا .....\nOptions: حزين, مسرور', 'مسرور', 'مسرور', 'multiple_choice', 19, NOW(), NOW()),
    (obj_id, test_id_ar, E'نافي: الطقس جميل.\nOptions: الطقس ليس جميلاً, لا جميل', 'الطقس ليس جميلاً', 'ليس', 'multiple_choice', 20, NOW(), NOW());

END $$;

-- ============================================
-- VÉRIFICATION FINALE
-- ============================================

SELECT 
    subject AS "Matière",
    level AS "Niveau",
    objectives_count AS "Objectifs",
    max_questions AS "Questions",
    is_active AS "Actif"
FROM placement_tests
WHERE subject IN ('francais', 'arabe')
ORDER BY subject, level;

SELECT 
    subject AS "Matière",
    COUNT(*) AS "Nombre de tests"
FROM placement_tests
GROUP BY subject
ORDER BY subject;

SELECT 
    (SELECT COUNT(*) FROM placement_tests) AS "Total tests",
    (SELECT COUNT(*) FROM placement_test_objectives) AS "Total objectifs",
    (SELECT COUNT(*) FROM placement_test_questions) AS "Total questions";


