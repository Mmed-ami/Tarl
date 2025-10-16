-- =====================================================
-- 🎓 INSERTION COMPLÈTE DES DONNÉES TARL
-- =====================================================
-- Date: 2025-10-12
-- Description: Création des tests, objectifs et questions
--              pour CE1 à CE5 (CE6 déjà créé)
-- =====================================================

-- =====================================================
-- PARTIE 1 : OBJECTIFS PÉDAGOGIQUES (CE1 à CE5)
-- =====================================================

-- ========== CE5 - Mathématiques ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE5', 'Mathématiques', 1, 'Maîtriser les multiplications et divisions de nombres décimaux'),
('CE5', 'Mathématiques', 2, 'Résoudre des problèmes de proportionnalité simples'),
('CE5', 'Mathématiques', 3, 'Comparer et ordonner des fractions'),
('CE5', 'Mathématiques', 4, 'Calculer le périmètre et l''aire de figures simples'),
('CE5', 'Mathématiques', 5, 'Construire et lire des tableaux et graphiques'),
('CE5', 'Mathématiques', 6, 'Convertir des unités de mesure courantes'),
('CE5', 'Mathématiques', 7, 'Identifier et tracer des angles droits, aigus et obtus'),
('CE5', 'Mathématiques', 8, 'Résoudre des problèmes à plusieurs étapes'),
('CE5', 'Mathématiques', 9, 'Utiliser les parenthèses dans les calculs'),
('CE5', 'Mathématiques', 10, 'Calculer des pourcentages simples');

-- ========== CE5 - Français ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE5', 'Français', 1, 'Identifier les groupes dans la phrase'),
('CE5', 'Français', 2, 'Conjuguer les verbes au futur simple'),
('CE5', 'Français', 3, 'Lire et comprendre un texte informatif'),
('CE5', 'Français', 4, 'Distinguer phrase simple et phrase complexe'),
('CE5', 'Français', 5, 'Accorder le participe passé avec être'),
('CE5', 'Français', 6, 'Utiliser les synonymes et antonymes'),
('CE5', 'Français', 7, 'Enrichir son vocabulaire thématique'),
('CE5', 'Français', 8, 'Rédiger un texte narratif structuré'),
('CE5', 'Français', 9, 'Reconnaître les compléments d''objet'),
('CE5', 'Français', 10, 'Lire avec expression et intonation');

-- ========== CE5 - Arabe ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar) VALUES
('CE5', 'Arabe', 1, 'Lire avec fluidité et expression', 'القراءة بطلاقة وتعبير'),
('CE5', 'Arabe', 2, 'Comprendre les textes narratifs', 'فهم النصوص السردية'),
('CE5', 'Arabe', 3, 'Appliquer les règles de grammaire', 'تطبيق قواعد النحو'),
('CE5', 'Arabe', 4, 'Analyser la structure des phrases', 'تحليل تركيب الجمل'),
('CE5', 'Arabe', 5, 'Conjuguer les verbes correctement', 'تصريف الأفعال بشكل صحيح'),
('CE5', 'Arabe', 6, 'Utiliser le vocabulaire enrichi', 'استخدام المفردات المتنوعة'),
('CE5', 'Arabe', 7, 'Rédiger un texte cohérent', 'كتابة نص متماسك'),
('CE5', 'Arabe', 8, 'Analyser et interpréter les textes', 'تحليل وتفسير النصوص'),
('CE5', 'Arabe', 9, 'Maîtriser les règles d''orthographe', 'إتقان قواعد الإملاء'),
('CE5', 'Arabe', 10, 'Comprendre et analyser la poésie', 'فهم وتحليل الشعر');

-- ========== CE4 - Mathématiques ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE4', 'Mathématiques', 1, 'Effectuer les quatre opérations avec des nombres entiers'),
('CE4', 'Mathématiques', 2, 'Comprendre et utiliser les fractions simples'),
('CE4', 'Mathématiques', 3, 'Résoudre des problèmes de mesure'),
('CE4', 'Mathématiques', 4, 'Calculer le périmètre de figures géométriques'),
('CE4', 'Mathématiques', 5, 'Lire et interpréter des données simples'),
('CE4', 'Mathématiques', 6, 'Connaître les tables de multiplication'),
('CE4', 'Mathématiques', 7, 'Reconnaître les figures géométriques'),
('CE4', 'Mathématiques', 8, 'Résoudre des problèmes de division'),
('CE4', 'Mathématiques', 9, 'Ordonner les nombres décimaux'),
('CE4', 'Mathématiques', 10, 'Utiliser les unités de mesure');

-- ========== CE4 - Français ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE4', 'Français', 1, 'Analyser la structure de la phrase'),
('CE4', 'Français', 2, 'Conjuguer au présent, passé et futur'),
('CE4', 'Français', 3, 'Comprendre des textes variés'),
('CE4', 'Français', 4, 'Reconnaître les différents types de phrases'),
('CE4', 'Français', 5, 'Maîtriser les accords dans le groupe nominal'),
('CE4', 'Français', 6, 'Distinguer les homophones courants'),
('CE4', 'Français', 7, 'Développer son vocabulaire actif'),
('CE4', 'Français', 8, 'Produire des écrits structurés'),
('CE4', 'Français', 9, 'Identifier les fonctions grammaticales'),
('CE4', 'Français', 10, 'Lire de manière fluide et expressive');

-- ========== CE4 - Arabe ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar) VALUES
('CE4', 'Arabe', 1, 'Lire des textes avec compréhension', 'قراءة النصوص مع الفهم'),
('CE4', 'Arabe', 2, 'Identifier les idées principales', 'تحديد الأفكار الرئيسية'),
('CE4', 'Arabe', 3, 'Appliquer les règles grammaticales de base', 'تطبيق القواعد النحوية الأساسية'),
('CE4', 'Arabe', 4, 'Différencier les types de phrases', 'التمييز بين أنواع الجمل'),
('CE4', 'Arabe', 5, 'Conjuguer les verbes usuels', 'تصريف الأفعال الشائعة'),
('CE4', 'Arabe', 6, 'Enrichir le vocabulaire de base', 'إثراء المفردات الأساسية'),
('CE4', 'Arabe', 7, 'Écrire des phrases complètes', 'كتابة جمل كاملة'),
('CE4', 'Arabe', 8, 'Comprendre les consignes écrites', 'فهم التعليمات المكتوبة'),
('CE4', 'Arabe', 9, 'Utiliser la ponctuation de base', 'استخدام علامات الترقيم الأساسية'),
('CE4', 'Arabe', 10, 'Lire la poésie simple', 'قراءة الشعر البسيط');

-- ========== CE3 - Mathématiques ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE3', 'Mathématiques', 1, 'Maîtriser l''addition et la soustraction'),
('CE3', 'Mathématiques', 2, 'Comprendre la multiplication'),
('CE3', 'Mathématiques', 3, 'Résoudre des problèmes simples'),
('CE3', 'Mathématiques', 4, 'Reconnaître les formes géométriques'),
('CE3', 'Mathématiques', 5, 'Mesurer des longueurs'),
('CE3', 'Mathématiques', 6, 'Lire l''heure'),
('CE3', 'Mathématiques', 7, 'Comparer les nombres jusqu''à 1000'),
('CE3', 'Mathématiques', 8, 'Calculer mentalement'),
('CE3', 'Mathématiques', 9, 'Utiliser la monnaie'),
('CE3', 'Mathématiques', 10, 'Tracer des figures simples');

-- ========== CE3 - Français ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE3', 'Français', 1, 'Identifier le verbe et son sujet'),
('CE3', 'Français', 2, 'Conjuguer au présent de l''indicatif'),
('CE3', 'Français', 3, 'Lire et comprendre un texte court'),
('CE3', 'Français', 4, 'Construire des phrases simples'),
('CE3', 'Français', 5, 'Accorder le verbe avec son sujet'),
('CE3', 'Français', 6, 'Différencier les sons proches'),
('CE3', 'Français', 7, 'Apprendre du vocabulaire nouveau'),
('CE3', 'Français', 8, 'Écrire une phrase correcte'),
('CE3', 'Français', 9, 'Reconnaître les noms et les déterminants'),
('CE3', 'Français', 10, 'Lire à voix haute correctement');

-- ========== CE3 - Arabe ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar) VALUES
('CE3', 'Arabe', 1, 'Lire des phrases simples', 'قراءة جمل بسيطة'),
('CE3', 'Arabe', 2, 'Comprendre des textes courts', 'فهم نصوص قصيرة'),
('CE3', 'Arabe', 3, 'Connaître les bases de la grammaire', 'معرفة أساسيات النحو'),
('CE3', 'Arabe', 4, 'Identifier les types de mots', 'تحديد أنواع الكلمات'),
('CE3', 'Arabe', 5, 'Conjuguer les verbes de base', 'تصريف الأفعال الأساسية'),
('CE3', 'Arabe', 6, 'Apprendre du vocabulaire courant', 'تعلم المفردات الشائعة'),
('CE3', 'Arabe', 7, 'Écrire des phrases simples', 'كتابة جمل بسيطة'),
('CE3', 'Arabe', 8, 'Répondre à des questions simples', 'الإجابة على أسئلة بسيطة'),
('CE3', 'Arabe', 9, 'Reconnaître les signes de ponctuation', 'التعرف على علامات الترقيم'),
('CE3', 'Arabe', 10, 'Mémoriser des textes courts', 'حفظ نصوص قصيرة');

-- ========== CE2 - Mathématiques ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE2', 'Mathématiques', 1, 'Compter jusqu''à 100'),
('CE2', 'Mathématiques', 2, 'Additionner deux nombres à deux chiffres'),
('CE2', 'Mathématiques', 3, 'Soustraire sans retenue'),
('CE2', 'Mathématiques', 4, 'Reconnaître les formes de base'),
('CE2', 'Mathématiques', 5, 'Comparer des nombres'),
('CE2', 'Mathématiques', 6, 'Résoudre des problèmes d''addition'),
('CE2', 'Mathématiques', 7, 'Mesurer avec une règle'),
('CE2', 'Mathématiques', 8, 'Ranger les nombres dans l''ordre'),
('CE2', 'Mathématiques', 9, 'Comprendre la notion de dizaine'),
('CE2', 'Mathématiques', 10, 'Identifier pairs et impairs');

-- ========== CE2 - Français ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE2', 'Français', 1, 'Lire des mots simples'),
('CE2', 'Français', 2, 'Identifier les voyelles et consonnes'),
('CE2', 'Français', 3, 'Comprendre une phrase simple'),
('CE2', 'Français', 4, 'Former des phrases courtes'),
('CE2', 'Français', 5, 'Reconnaître le singulier et le pluriel'),
('CE2', 'Français', 6, 'Écrire des mots courants'),
('CE2', 'Français', 7, 'Connaître l''alphabet'),
('CE2', 'Français', 8, 'Copier sans erreur'),
('CE2', 'Français', 9, 'Distinguer nom et verbe'),
('CE2', 'Français', 10, 'Lire avec les syllabes');

-- ========== CE2 - Arabe ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar) VALUES
('CE2', 'Arabe', 1, 'Lire les lettres et les mots', 'قراءة الحروف والكلمات'),
('CE2', 'Arabe', 2, 'Comprendre des mots simples', 'فهم كلمات بسيطة'),
('CE2', 'Arabe', 3, 'Connaître les lettres', 'معرفة الحروف'),
('CE2', 'Arabe', 4, 'Former des mots', 'تكوين الكلمات'),
('CE2', 'Arabe', 5, 'Lire des phrases très simples', 'قراءة جمل بسيطة جداً'),
('CE2', 'Arabe', 6, 'Apprendre des mots de base', 'تعلم كلمات أساسية'),
('CE2', 'Arabe', 7, 'Écrire des lettres', 'كتابة الحروف'),
('CE2', 'Arabe', 8, 'Copier des mots', 'نسخ الكلمات'),
('CE2', 'Arabe', 9, 'Reconnaître les voyelles courtes', 'التعرف على الحركات القصيرة'),
('CE2', 'Arabe', 10, 'Mémoriser des mots courants', 'حفظ كلمات شائعة');

-- ========== CE1 - Mathématiques ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE1', 'Mathématiques', 1, 'Compter de 1 à 50'),
('CE1', 'Mathématiques', 2, 'Additionner deux petits nombres'),
('CE1', 'Mathématiques', 3, 'Reconnaître les chiffres'),
('CE1', 'Mathématiques', 4, 'Identifier cercle, carré, triangle'),
('CE1', 'Mathématiques', 5, 'Comparer grand et petit'),
('CE1', 'Mathématiques', 6, 'Résoudre un problème simple'),
('CE1', 'Mathématiques', 7, 'Ordonner 3 nombres'),
('CE1', 'Mathématiques', 8, 'Compter les objets'),
('CE1', 'Mathématiques', 9, 'Écrire les nombres de 1 à 20'),
('CE1', 'Mathématiques', 10, 'Comprendre plus et moins');

-- ========== CE1 - Français ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE1', 'Français', 1, 'Reconnaître les lettres de l''alphabet'),
('CE1', 'Français', 2, 'Lire des syllabes simples'),
('CE1', 'Français', 3, 'Comprendre des mots de base'),
('CE1', 'Français', 4, 'Former des mots avec des syllabes'),
('CE1', 'Français', 5, 'Écrire son prénom'),
('CE1', 'Français', 6, 'Reconnaître les voyelles'),
('CE1', 'Français', 7, 'Lire des mots très simples'),
('CE1', 'Français', 8, 'Copier une phrase'),
('CE1', 'Français', 9, 'Identifier les sons'),
('CE1', 'Français', 10, 'Comprendre une consigne orale');

-- ========== CE1 - Arabe ==========
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar) VALUES
('CE1', 'Arabe', 1, 'Reconnaître les lettres arabes', 'التعرف على الحروف العربية'),
('CE1', 'Arabe', 2, 'Lire les voyelles', 'قراءة الحركات'),
('CE1', 'Arabe', 3, 'Former des syllabes', 'تكوين المقاطع'),
('CE1', 'Arabe', 4, 'Lire des mots de deux lettres', 'قراءة كلمات من حرفين'),
('CE1', 'Arabe', 5, 'Écrire des lettres simples', 'كتابة حروف بسيطة'),
('CE1', 'Arabe', 6, 'Apprendre des mots de base', 'تعلم كلمات أساسية'),
('CE1', 'Arabe', 7, 'Reconnaître son prénom en arabe', 'التعرف على الاسم بالعربية'),
('CE1', 'Arabe', 8, 'Copier des lettres', 'نسخ الحروف'),
('CE1', 'Arabe', 9, 'Identifier les sons', 'تحديد الأصوات'),
('CE1', 'Arabe', 10, 'Comprendre des mots oraux', 'فهم كلمات شفوية');

-- =====================================================
-- PARTIE 2 : TESTS TARL (CE1 à CE5)
-- =====================================================

-- ========== CE5 ==========
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE5',
    'Mathématiques',
    'Test de positionnement CE5 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE5',
    '["Maîtriser les multiplications et divisions de nombres décimaux", "Résoudre des problèmes de proportionnalité simples", "Comparer et ordonner des fractions", "Calculer le périmètre et l''aire de figures simples", "Construire et lire des tableaux et graphiques", "Convertir des unités de mesure courantes", "Identifier et tracer des angles droits, aigus et obtus", "Résoudre des problèmes à plusieurs étapes", "Utiliser les parenthèses dans les calculs", "Calculer des pourcentages simples"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE5',
    'Français',
    'Test de positionnement CE5 - Français',
    'Évaluation des compétences en français de niveau CE5',
    '["Identifier les groupes dans la phrase", "Conjuguer les verbes au futur simple", "Lire et comprendre un texte informatif", "Distinguer phrase simple et phrase complexe", "Accorder le participe passé avec être", "Utiliser les synonymes et antonymes", "Enrichir son vocabulaire thématique", "Rédiger un texte narratif structuré", "Reconnaître les compléments d''objet", "Lire avec expression et intonation"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE5',
    'Arabe',
    'Test de positionnement CE5 - Arabe',
    'تقييم الكفاءات في اللغة العربية للمستوى CE5',
    '["القراءة بطلاقة وتعبير", "فهم النصوص السردية", "تطبيق قواعد النحو", "تحليل تركيب الجمل", "تصريف الأفعال بشكل صحيح", "استخدام المفردات المتنوعة", "كتابة نص متماسك", "تحليل وتفسير النصوص", "إتقان قواعد الإملاء", "فهم وتحليل الشعر"]'::jsonb,
    30,
    10,
    70.00
);

-- ========== CE4 ==========
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE4',
    'Mathématiques',
    'Test de positionnement CE4 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE4',
    '["Effectuer les quatre opérations avec des nombres entiers", "Comprendre et utiliser les fractions simples", "Résoudre des problèmes de mesure", "Calculer le périmètre de figures géométriques", "Lire et interpréter des données simples", "Connaître les tables de multiplication", "Reconnaître les figures géométriques", "Résoudre des problèmes de division", "Ordonner les nombres décimaux", "Utiliser les unités de mesure"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE4',
    'Français',
    'Test de positionnement CE4 - Français',
    'Évaluation des compétences en français de niveau CE4',
    '["Analyser la structure de la phrase", "Conjuguer au présent, passé et futur", "Comprendre des textes variés", "Reconnaître les différents types de phrases", "Maîtriser les accords dans le groupe nominal", "Distinguer les homophones courants", "Développer son vocabulaire actif", "Produire des écrits structurés", "Identifier les fonctions grammaticales", "Lire de manière fluide et expressive"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE4',
    'Arabe',
    'Test de positionnement CE4 - Arabe',
    'تقييم الكفاءات في اللغة العربية للمستوى CE4',
    '["قراءة النصوص مع الفهم", "تحديد الأفكار الرئيسية", "تطبيق القواعد النحوية الأساسية", "التمييز بين أنواع الجمل", "تصريف الأفعال الشائعة", "إثراء المفردات الأساسية", "كتابة جمل كاملة", "فهم التعليمات المكتوبة", "استخدام علامات الترقيم الأساسية", "قراءة الشعر البسيط"]'::jsonb,
    30,
    10,
    70.00
);

-- ========== CE3 ==========
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE3',
    'Mathématiques',
    'Test de positionnement CE3 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE3',
    '["Maîtriser l''addition et la soustraction", "Comprendre la multiplication", "Résoudre des problèmes simples", "Reconnaître les formes géométriques", "Mesurer des longueurs", "Lire l''heure", "Comparer les nombres jusqu''à 1000", "Calculer mentalement", "Utiliser la monnaie", "Tracer des figures simples"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE3',
    'Français',
    'Test de positionnement CE3 - Français',
    'Évaluation des compétences en français de niveau CE3',
    '["Identifier le verbe et son sujet", "Conjuguer au présent de l''indicatif", "Lire et comprendre un texte court", "Construire des phrases simples", "Accorder le verbe avec son sujet", "Différencier les sons proches", "Apprendre du vocabulaire nouveau", "Écrire une phrase correcte", "Reconnaître les noms et les déterminants", "Lire à voix haute correctement"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE3',
    'Arabe',
    'Test de positionnement CE3 - Arabe',
    'تقييم الكفاءات في اللغة العربية للمستوى CE3',
    '["قراءة جمل بسيطة", "فهم نصوص قصيرة", "معرفة أساسيات النحو", "تحديد أنواع الكلمات", "تصريف الأفعال الأساسية", "تعلم المفردات الشائعة", "كتابة جمل بسيطة", "الإجابة على أسئلة بسيطة", "التعرف على علامات الترقيم", "حفظ نصوص قصيرة"]'::jsonb,
    30,
    10,
    70.00
);

-- ========== CE2 ==========
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE2',
    'Mathématiques',
    'Test de positionnement CE2 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE2',
    '["Compter jusqu''à 100", "Additionner deux nombres à deux chiffres", "Soustraire sans retenue", "Reconnaître les formes de base", "Comparer des nombres", "Résoudre des problèmes d''addition", "Mesurer avec une règle", "Ranger les nombres dans l''ordre", "Comprendre la notion de dizaine", "Identifier pairs et impairs"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE2',
    'Français',
    'Test de positionnement CE2 - Français',
    'Évaluation des compétences en français de niveau CE2',
    '["Lire des mots simples", "Identifier les voyelles et consonnes", "Comprendre une phrase simple", "Former des phrases courtes", "Reconnaître le singulier et le pluriel", "Écrire des mots courants", "Connaître l''alphabet", "Copier sans erreur", "Distinguer nom et verbe", "Lire avec les syllabes"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE2',
    'Arabe',
    'Test de positionnement CE2 - Arabe',
    'تقييم الكفاءات في اللغة العربية للمستوى CE2',
    '["قراءة الحروف والكلمات", "فهم كلمات بسيطة", "معرفة الحروف", "تكوين الكلمات", "قراءة جمل بسيطة جداً", "تعلم كلمات أساسية", "كتابة الحروف", "نسخ الكلمات", "التعرف على الحركات القصيرة", "حفظ كلمات شائعة"]'::jsonb,
    30,
    10,
    70.00
);

-- ========== CE1 ==========
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE1',
    'Mathématiques',
    'Test de positionnement CE1 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE1',
    '["Compter de 1 à 50", "Additionner deux petits nombres", "Reconnaître les chiffres", "Identifier cercle, carré, triangle", "Comparer grand et petit", "Résoudre un problème simple", "Ordonner 3 nombres", "Compter les objets", "Écrire les nombres de 1 à 20", "Comprendre plus et moins"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE1',
    'Français',
    'Test de positionnement CE1 - Français',
    'Évaluation des compétences en français de niveau CE1',
    '["Reconnaître les lettres de l''alphabet", "Lire des syllabes simples", "Comprendre des mots de base", "Former des mots avec des syllabes", "Écrire son prénom", "Reconnaître les voyelles", "Lire des mots très simples", "Copier une phrase", "Identifier les sons", "Comprendre une consigne orale"]'::jsonb,
    30,
    10,
    70.00
);

INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE1',
    'Arabe',
    'Test de positionnement CE1 - Arabe',
    'تقييم الكفاءات في اللغة العربية للمستوى CE1',
    '["التعرف على الحروف العربية", "قراءة الحركات", "تكوين المقاطع", "قراءة كلمات من حرفين", "كتابة حروف بسيطة", "تعلم كلمات أساسية", "التعرف على الاسم بالعربية", "نسخ الحروف", "تحديد الأصوات", "فهم كلمات شفوية"]'::jsonb,
    30,
    10,
    70.00
);

-- =====================================================
-- AFFICHER UN RÉSUMÉ
-- =====================================================
SELECT 'Insertion terminée avec succès!' as status;
SELECT '✅ Nombre total de tests: ' || COUNT(*) FROM tarl_assessments;
SELECT '✅ Nombre total d''objectifs: ' || COUNT(*) FROM tarl_objectives;

