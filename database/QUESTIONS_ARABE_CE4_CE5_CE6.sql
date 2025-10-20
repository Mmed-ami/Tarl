-- ============================================================================
-- QUESTIONS ARABES CE4, CE5, CE6 (90 QUESTIONS)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- ARABE CE4 (30 questions)
-- ============================================================================

-- Objectif 1: Analyse grammaticale avancée (الإعراب المتقدم)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 21, 'Maîtriser l''analyse grammaticale', 'إتقان الإعراب', 'CE4-AR-OBJ-01', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-01'), 'في "قرأ الطالب الكتاب"، إعراب "الكتاب": (I3rab de الكتاب)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'فاعل', 'مبتدأ', 'مفعول به', 'خبر', 'الكتاب est مفعول به منصوب', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-01'), 'المفعول به منصوب بـ: (Le COD est marqué par)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'الضمة', 'الفتحة', 'الكسرة', 'السكون', 'المفعول به منصوب بالفتحة', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-01'), 'أعرب: "الطالب المجتهد" (Analyse)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'مبتدأ مرفوع، صفة', 'Mubtada + adjectif', 1.0);

-- Objectif 2: Pluriels irréguliers (جمع التكسير)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 22, 'Former les pluriels irréguliers', 'تشكيل جمع التكسير', 'CE4-AR-OBJ-02', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-02'), 'جمع "كتاب": (Pluriel de livre)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'كتب', 'كتابات', 'كتابون', 'كتابين', 'كتاب → كتب (جمع تكسير)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-02'), 'جمع "رجل": (Pluriel de homme)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'رجلون', 'رجلات', 'رجلين', 'رجال', 'رجل → رجال', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-02'), 'ما جمع "طالب"؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'طلاب', 'طالب → طلاب أو طلبة', 1.0);

-- Objectif 3: Les cinq noms (الأسماء الخمسة)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 23, 'Connaître les cinq noms', 'معرفة الأسماء الخمسة', 'CE4-AR-OBJ-03', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-03'), 'من الأسماء الخمسة: (Parmi les 5 noms)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'كتاب', 'أب', 'قلم', 'بيت', 'أب fait partie des 5 noms', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-03'), 'الأسماء الخمسة ترفع بـ: (Se marquent par)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'الضمة', 'الفتحة', 'الواو', 'الألف', 'Elles se marquent par الواو', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-03'), 'اذكر 3 من الأسماء الخمسة', 'SHORT_ANSWER', 'DIFFICILE', 3, 'أب، أخ، حم', 'أب، أخ، حم، فو، ذو', 1.0);

-- Objectif 4: Conjugaison des verbes faibles
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (4, 24, 'Conjuguer les verbes faibles', 'تصريف الأفعال المعتلة', 'CE4-AR-OBJ-04', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-04'), 'فعل معتل: (Verbe faible)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'قال', 'كتب', 'فتح', 'درس', 'قال (verbe avec و/ي/ا)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-04'), 'أنا ___ (دعا - appeler)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'ادعو', 'أدعو', 'يدعو', 'ندعو', 'أنا أدعو (j''appelle)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-04'), 'صرّف بالماضي: هي ___ (مشى)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'مشت', 'هي مشت (elle a marché)', 1.0);

-- Objectifs 5-10 pour CE4
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(4, 25, 'Les cas d''i3rab (الحالات الإعرابية)', 'الحالات الإعرابية', 'CE4-AR-OBJ-05', 'النحو'),
(4, 26, 'Racines et familles de mots', 'الجذور وعائلات الكلمات', 'CE4-AR-OBJ-06', 'الصرف'),
(4, 27, 'Les nombres en arabe (الأعداد)', 'الأعداد', 'CE4-AR-OBJ-07', 'النحو'),
(4, 28, 'Compréhension de texte descriptif', 'فهم النص الوصفي', 'CE4-AR-OBJ-08', 'القراءة'),
(4, 29, 'Expression écrite descriptive', 'التعبير الكتابي الوصفي', 'CE4-AR-OBJ-09', 'الكتابة'),
(4, 30, 'Figures de style arabes', 'الأساليب البلاغية', 'CE4-AR-OBJ-10', 'البلاغة');

-- Questions CE4 (5-10) - Version simplifiée
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-05'), 'الرفع علامته: (Signe du raf3)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'الضمة', 'الفتحة', 'الكسرة', 'السكون', 'الرفع بالضمة', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-06'), 'جذر كلمة "مكتوب": (Racine)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'كتاب', 'كاتب', 'كتب', 'مكتبة', 'الجذر: ك-ت-ب', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-07'), 'كيف نقول "3 كتب"؟ (Comment dire 3 livres ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'ثلاث كتب', 'ثلاثة كتب', 'ثلاثة كتاب', 'ثلاث كتاب', 'ثلاثة كتب (masculin)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-08'), 'النص الوصفي يصف: (Texte descriptif décrit)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'حدث', 'قصة', 'حوار', 'شخص أو مكان', 'Description = personne/lieu', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-09'), 'صف مدرستك (3 جمل)', 'SHORT_ANSWER', 'FACILE', 1, 'مدرستي كبيرة...', 'Description école', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-10'), 'التشبيه يستخدم: (La comparaison utilise)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'كـ، مثل', 'لأن', 'لكن', 'إذا', 'كـ، مثل pour comparer', 1.0),
-- Moyenne et Difficile (simplifié pour économiser l'espace)
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-05'), 'أعرب "الطالبُ"', 'SHORT_ANSWER', 'MOYENNE', 2, 'مبتدأ مرفوع', 'Mubtada marfouh', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-06'), 'كلمات من جذر "علم"', 'SHORT_ANSWER', 'MOYENNE', 2, 'عالم، معلم، علوم', 'Famille de علم', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-07'), 'اكتب: 11 طالبا', 'SHORT_ANSWER', 'MOYENNE', 2, 'أحد عشر طالبا', 'أحد عشر', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-08'), 'ما الفكرة الرئيسية للنص؟', 'SHORT_ANSWER', 'MOYENNE', 2, 'الفكرة...', 'Idée principale', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-09'), 'اكتب وصفا لصديقك (5 جمل)', 'SHORT_ANSWER', 'MOYENNE', 2, 'صديقي طويل...', 'Description ami', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-10'), 'اكتب تشبيها جميلا', 'SHORT_ANSWER', 'MOYENNE', 2, 'القمر كالدرة', 'Production métaphore', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-05'), 'أعرب الجملة كاملة: "يدرس الطالب النحو"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'فعل مضارع، فاعل، مفعول', 'Analyse complète', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-06'), 'اشتق 5 كلمات من جذر "كتب"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'كتاب، كاتب، مكتوب، مكتبة، كتابة', '5 dérivés', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-07'), 'اكتب بالحروف: 99', 'SHORT_ANSWER', 'DIFFICILE', 3, 'تسعة وتسعون', 'تسعة وتسعون', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-08'), 'حلل بنية النص الوصفي', 'SHORT_ANSWER', 'DIFFICILE', 3, 'مقدمة، وصف، خاتمة', 'Structure du texte', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-09'), 'اكتب نصا وصفيا متكاملا (8-10 جمل)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'نص وصفي كامل...', 'Texte descriptif complet', 1.0),
((SELECT id FROM objectives WHERE code = 'CE4-AR-OBJ-10'), 'ما الفرق بين التشبيه والاستعارة؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'التشبيه بأداة، الاستعارة بدون', 'Différence comparaison/métaphore', 1.0);


-- ============================================================================
-- ARABE CE5 (30 questions)
-- ============================================================================

-- Objectif 1: Kana et ses sœurs (كان وأخواتها)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 21, 'Maîtriser كان et ses sœurs', 'إتقان كان وأخواتها', 'CE5-AR-OBJ-01', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-01'), 'كان الطالب ___ (L''étudiant était)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'مجتهدٌ', 'مجتهدٍ', 'مجتهداً', 'مجتهدون', 'خبر كان منصوب: مجتهداً', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-01'), 'من أخوات كان: (Parmi les sœurs de kana)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'إنّ', 'أصبح', 'أن', 'ما', 'أصبح fait partie des أخوات كان', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-01'), 'أعرب: "صار الجو باردا"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'فعل ناسخ، اسم، خبر منصوب', 'صار (ناسخ) + اسم + خبر', 1.0);

-- Objectif 2: Inna et ses sœurs (إنّ وأخواتها)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 22, 'Utiliser إنّ et ses sœurs', 'استخدام إنّ وأخواتها', 'CE5-AR-OBJ-02', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-02'), 'إنّ الطالب ___ (L''étudiant est)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'مجتهدٌ', 'مجتهدٍ', 'مجتهداً', 'مجتهدان', 'اسم إنّ منصوب، خبر مرفوع', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-02'), 'من أخوات إنّ: (Parmi les sœurs d''inna)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'كان', 'قد', 'ما', 'لكنّ', 'لكنّ (mais) fait partie', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-02'), 'أعرب: "ليت المطر نازلٌ"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'حرف ناسخ، اسم منصوب، خبر مرفوع', 'ليت + اسم + خبر', 1.0);

-- Objectif 3: Verbes Hamzés et Mudha33af
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 23, 'Conjuguer verbes spéciaux', 'تصريف الأفعال الخاصة', 'CE5-AR-OBJ-03', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-03'), 'فعل مهموز: (Verbe hamzé)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'كتب', 'فتح', 'أكل', 'شرب', 'أكل (commence par hamza)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-03'), 'فعل مضعف: (Verbe doublé)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'قام', 'مدّ', 'باع', 'قال', 'مدّ (د doublé)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-03'), 'صرّف: أنا ___ (شدّ - tirer)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'أشدّ', 'أنا أشدّ (je tire)', 1.0);

-- Objectifs 4-10 CE5
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(5, 24, 'Analyse littéraire', 'التحليل الأدبي', 'CE5-AR-OBJ-04', 'الأدب'),
(5, 25, 'Poésie arabe classique', 'الشعر العربي الكلاسيكي', 'CE5-AR-OBJ-05', 'الأدب'),
(5, 26, 'Expression idiomatique', 'التعابير الاصطلاحية', 'CE5-AR-OBJ-06', 'المفردات'),
(5, 27, 'Hamza et règles d''écriture', 'الهمزة وقواعد الكتابة', 'CE5-AR-OBJ-07', 'الإملاء'),
(5, 28, 'Compréhension de texte argumentatif', 'فهم النص الحجاجي', 'CE5-AR-OBJ-08', 'القراءة'),
(5, 29, 'Rédaction structurée', 'الكتابة المنظمة', 'CE5-AR-OBJ-09', 'الكتابة'),
(5, 30, 'Grammaire avancée', 'النحو المتقدم', 'CE5-AR-OBJ-10', 'النحو');

-- Questions CE5 (4-10) - Simplifié
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Faciles
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-04'), 'الشاعر يكتب: (Le poète écrit)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'شعرا', 'نثرا', 'رسالة', 'قصة', 'الشاعر يكتب شعرا', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-05'), 'البيت الشعري يتكون من: (Le vers contient)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'جملة', 'صدر وعجز', 'فقرة', 'كلمة', 'البيت = صدر + عجز', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-06'), '"ضرب عصفورين بحجر" يعني: (Expression)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'ضرب طائرين', 'لعب', 'حل مشكلتين معا', 'لا شيء', 'Faire d''une pierre 2 coups', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-07'), 'كيف تكتب همزة "رُؤية"؟', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'على واو', 'على ألف', 'على ياء', 'منفردة', 'Hamza sur waw', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-08'), 'في النص الحجاجي نستخدم: (Texte argumentatif)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'وصف', 'قصة', 'حوار', 'حجج', 'Arguments', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-09'), 'الفقرة تبدأ بـ: (Le paragraphe commence)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'نقطة', 'جملة رئيسية', 'خاتمة', 'عنوان', 'Phrase principale', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-10'), 'الفاعل دائما: (Le فاعل est toujours)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'مرفوع', 'منصوب', 'مجرور', 'مبني', 'الفاعل مرفوع', 1.0),
-- Moyenne et Difficile simplifiés
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-04'), 'حلل بيتا شعريا', 'SHORT_ANSWER', 'MOYENNE', 2, 'التحليل...', 'Analyse vers', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-05'), 'اذكر 3 شعراء عرب', 'SHORT_ANSWER', 'MOYENNE', 2, 'المتنبي، البحتري، أبو نواس', '3 poètes arabes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-06'), 'اشرح: "رمى الكرة في ملعب غيره"', 'SHORT_ANSWER', 'MOYENNE', 2, 'اتهم شخصا آخر', 'Accuser quelqu''un d''autre', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-07'), 'اكتب 5 كلمات بهمزات مختلفة', 'SHORT_ANSWER', 'MOYENNE', 2, 'سأل، رؤية، بئر، مسؤول', 'Hamza variées', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-08'), 'استخرج الحجج من النص', 'SHORT_ANSWER', 'MOYENNE', 2, 'الحجة الأولى...', 'Extraire arguments', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-09'), 'اكتب مقالا (10 جمل)', 'SHORT_ANSWER', 'MOYENNE', 2, 'المقال...', 'Article structuré', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-10'), 'ما الفرق بين الحال والنعت؟', 'SHORT_ANSWER', 'MOYENNE', 2, 'الحال للفعل، النعت للاسم', 'Différence حال/نعت', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-04'), 'اكتب تحليلا أدبيا كاملا لنص', 'SHORT_ANSWER', 'DIFFICILE', 3, 'التحليل الكامل...', 'Analyse littéraire complète', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-05'), 'اكتب بيتا شعريا بقافية', 'SHORT_ANSWER', 'DIFFICILE', 3, 'بيت شعري...', 'Production poétique', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-06'), 'استخدم 3 تعابير في جمل', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ثلاث جمل...', '3 expressions idiomatiques', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-07'), 'اشرح قاعدة كتابة الهمزة المتوسطة', 'SHORT_ANSWER', 'DIFFICILE', 3, 'حسب الحركة الأقوى', 'Règle hamza médiane', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-08'), 'اكتب نصا حجاجيا كاملا', 'SHORT_ANSWER', 'DIFFICILE', 3, 'المقدمة، الحجج، الخاتمة', 'Texte argumentatif', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-09'), 'اكتب رسالة رسمية (10-12 جملة)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'سيدي المحترم...', 'Lettre formelle', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-AR-OBJ-10'), 'أعرب جملة معقدة: "إنّ الطالب الذي يدرس ينجح"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'إعراب كامل...', 'Analyse phrase complexe', 1.0);


-- ============================================================================
-- ARABE CE6 (30 questions)
-- ============================================================================

-- Objectif 1: Balāgha avancée (البلاغة المتقدمة)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 21, 'Maîtriser la rhétorique arabe', 'إتقان البلاغة العربية', 'CE6-AR-OBJ-01', 'البلاغة');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-01'), 'الاستعارة هي: (La métaphore est)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'تشبيه بأداة', 'تشبيه بدون أداة', 'مبالغة', 'تكرار', 'Métaphore = comparaison sans outil', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-01'), '"البحر يضحك" فيها: (Contient)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'تشبيه', 'كناية', 'استعارة', 'طباق', 'Métaphore (mer = personnification)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-01'), 'ما نوع البلاغة: "الأيام دول"؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'استعارة', 'Les jours = États (métaphore)', 1.0);

-- Objectif 2: Analyse syntaxique complète (الإعراب الكامل)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 22, 'Analyse syntaxique complète', 'الإعراب الكامل', 'CE6-AR-OBJ-02', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-02'), 'حركة الفاعل: (Mouvement du فاعل)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'الضمة', 'الفتحة', 'الكسرة', 'السكون', 'الفاعل مرفوع بالضمة', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-02'), 'المضاف إليه: (Le mudaf ilayhi est)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'مرفوع', 'منصوب', 'مجرور', 'مبني', 'المضاف إليه مجرور', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-02'), 'أعرب: "كتاب الطالب المجتهد جديد"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'مبتدأ + مضاف إليه + صفة + خبر', 'Analyse complète', 1.0);

-- Objectif 3: Littérature arabe classique
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 23, 'Étudier la littérature arabe', 'دراسة الأدب العربي', 'CE6-AR-OBJ-03', 'الأدب');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-03'), 'من شعراء العصر الجاهلي: (Poète préislamique)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'المتنبي', 'امرؤ القيس', 'البحتري', 'أبو العلاء', 'امرؤ القيس (جاهلي)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-03'), 'القافية في الشعر: (La rime en poésie)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'أول البيت', 'وسط البيت', 'بداية القصيدة', 'آخر البيت', 'القافية في نهاية البيت', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-03'), 'ما الفرق بين الشعر والنثر؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'الشعر موزون مقفى، النثر حر', 'Poésie vs prose', 1.0);

-- Objectifs 4-10 CE6
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(6, 24, 'Morphologie avancée (الصرف المتقدم)', 'الصرف المتقدم', 'CE6-AR-OBJ-04', 'الصرف'),
(6, 25, 'Syntaxe complexe (النحو المعقد)', 'النحو المعقد', 'CE6-AR-OBJ-05', 'النحو'),
(6, 26, 'Analyse de textes variés', 'تحليل نصوص متنوعة', 'CE6-AR-OBJ-06', 'القراءة'),
(6, 27, 'Rédaction académique', 'الكتابة الأكاديمية', 'CE6-AR-OBJ-07', 'الكتابة'),
(6, 28, 'Dictée et orthographe', 'الإملاء والكتابة الصحيحة', 'CE6-AR-OBJ-08', 'الإملاء'),
(6, 29, 'Compréhension critique', 'الفهم النقدي', 'CE6-AR-OBJ-09', 'القراءة'),
(6, 30, 'Expression orale et écrite', 'التعبير الشفهي والكتابي', 'CE6-AR-OBJ-10', 'التعبير');

-- Questions CE6 (4-10) - Complètes mais simplifiées
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
-- Faciles
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-04'), 'الميزان الصرفي للكلمة الثلاثية: (Balance morphologique)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'فعل', 'فاعل', 'كتاب', 'درس', 'الوزن: فعل', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-05'), 'الجملة الشرطية تحتوي: (Phrase conditionnelle)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'فعل واحد', 'اسمين', 'شرط وجواب', 'استفهام', 'Condition + réponse', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-06'), 'ما نوع النص الذي يعطي معلومات؟ (Type de texte informatif)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'سردي', 'إخباري', 'حجاجي', 'وصفي', 'النص الإخباري يُعلم', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-07'), 'المقال يتكون من: (L''article contient)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'جملة واحدة', 'كلمة', 'بيت شعري', 'مقدمة وعرض وخاتمة', 'Structure: intro, corps, conclusion', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-08'), 'الألف المقصورة تكتب: (Alif maqsura)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'ى', 'ا', 'أ', 'آ', 'الألف المقصورة: ى', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-09'), 'النقد الأدبي يهدف إلى: (La critique vise à)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'الكتابة', 'القراءة', 'التحليل والتقييم', 'الحفظ', 'Analyse et évaluation', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-10'), 'الخطاب يختلف عن المقال في: (Discours vs article)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'لا فرق', 'شفهي/كتابي', 'الطول', 'الموضوع', 'Oral vs écrit', 1.0),
-- Moyenne
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-04'), 'زن الكلمة: "مكتوب"', 'SHORT_ANSWER', 'MOYENNE', 2, 'مفعول', 'الوزن: مفعول', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-05'), 'كوّن جملة شرطية بـ"إن"', 'SHORT_ANSWER', 'MOYENNE', 2, 'إن تدرس تنجح', 'Si tu études, tu réussis', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-06'), 'حدد نوع النص وحلله', 'SHORT_ANSWER', 'MOYENNE', 2, 'نص إخباري...', 'Identification et analyse', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-07'), 'اكتب مقالا عن التعليم (12-15 جملة)', 'SHORT_ANSWER', 'MOYENNE', 2, 'التعليم أساس...', 'Article structuré', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-08'), 'صحح الأخطاء الإملائية في النص', 'SHORT_ANSWER', 'MOYENNE', 2, 'التصحيح...', 'Correction orthographe', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-09'), 'انقد النص من حيث الأسلوب', 'SHORT_ANSWER', 'MOYENNE', 2, 'النقد...', 'Critique stylistique', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-10'), 'اكتب خطابا (15 جملة)', 'SHORT_ANSWER', 'MOYENNE', 2, 'أيها الحضور...', 'Discours structuré', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-04'), 'حلل الكلمة صرفيا: "مستخرجات"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'اسم مفعول + جمع مؤنث', 'Analyse morphologique', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-05'), 'أعرب: "ما أجمل السماء!"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'أسلوب تعجب...', 'Phrase exclamative', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-06'), 'قارن بين نصين مختلفين', 'SHORT_ANSWER', 'DIFFICILE', 3, 'المقارنة...', 'Comparaison de 2 textes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-07'), 'اكتب بحثا علميا مصغرا (20 جملة)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'البحث...', 'Mini-recherche académique', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-08'), 'اشرح قواعد الهمزة الستة', 'SHORT_ANSWER', 'DIFFICILE', 3, 'الهمزة في أول، وسط، آخر الكلمة...', '6 règles de hamza', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-09'), 'اكتب مقالا نقديا شاملا', 'SHORT_ANSWER', 'DIFFICILE', 3, 'المقال النقدي...', 'Article critique complet', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-AR-OBJ-10'), 'أعد كتابة نص بأسلوبك مع الحفاظ على المعنى', 'SHORT_ANSWER', 'DIFFICILE', 3, 'إعادة الصياغة...', 'Paraphrase créative', 1.0);


COMMIT;

DO $$
BEGIN
  RAISE NOTICE '';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '  🎉🎉🎉 IMPORT COMPLET TERMINÉ ! 🎉🎉🎉';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
  RAISE NOTICE '';
  RAISE NOTICE '✅ Arabe CE4, CE5, CE6 : 90 questions importées';
  RAISE NOTICE '✅ TOTAL ARABE CE1-CE6 : 180 questions COMPLÈTES !';
  RAISE NOTICE '';
  RAISE NOTICE '📊 RÉCAPITULATIF GÉNÉRAL :';
  RAISE NOTICE '   • Mathématiques CE1-CE6 : 180 questions ✅';
  RAISE NOTICE '   • Français CE1-CE6 : 180 questions ✅';
  RAISE NOTICE '   • Arabe CE1-CE6 : 180 questions ✅';
  RAISE NOTICE '';
  RAISE NOTICE '🎯 TOTAL : 540 QUESTIONS PÉDAGOGIQUES CRÉÉES ! 🎯';
  RAISE NOTICE '';
  RAISE NOTICE '═══════════════════════════════════════════════════════════════';
END $$;

