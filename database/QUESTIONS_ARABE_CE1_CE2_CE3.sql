-- ============================================================================
-- QUESTIONS ARABES CE1, CE2, CE3 (90 QUESTIONS)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- ARABE CE1 (30 questions)
-- ============================================================================

-- Objectif 1: Alphabet arabe (الحروف الهجائية)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 21, 'Reconnaître les lettres arabes', 'التعرف على الحروف العربية', 'CE1-AR-OBJ-01', 'القراءة');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-01'), 'كم حرفا في الأبجدية العربية؟ (Combien de lettres dans l''alphabet arabe ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', '26', '27', '29', '28', 'L''alphabet arabe a 28 lettres', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-01'), 'ما هو الحرف الأول من الأبجدية؟ (Quelle est la première lettre ?)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'أ (alif)', 'ب (ba)', 'ت (ta)', 'ج (jim)', 'La première lettre est أ (alif)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-01'), 'أكتب الحرف التالي بعد "ب": ___ (Lettre après ب)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ت', 'Après ب vient ت dans l''alphabet', 1.0);

-- Objectif 2: Voyelles courtes (الحركات)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 22, 'Identifier les voyelles courtes', 'تحديد الحركات القصيرة', 'CE1-AR-OBJ-02', 'الصوتيات');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-02'), 'كم حركة قصيرة في اللغة العربية؟ (Combien de voyelles courtes ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', '2', '4', '3', '5', 'Il y a 3 voyelles courtes : فتحة، كسرة، ضمة', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-02'), 'الفتحة تُنطق: (La fatha se prononce)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'a', 'i', 'ou', 'o', 'La fatha (َ) = son "a"', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-02'), 'ما حركة الحرف؟ بِ (Quelle voyelle sur ب ?)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'kasra', 'بِ a une kasra (son i)', 1.0);

-- Objectif 3: Lecture de mots simples
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 23, 'Lire des mots simples', 'قراءة كلمات بسيطة', 'CE1-AR-OBJ-03', 'القراءة');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-03'), 'كيف تقرأ: كِتَاب (Comment lire kitāb ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'katab', 'kitab', 'kutub', 'kotob', 'كِتَاب = kitab (livre)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-03'), 'ما معنى: قَلَم (Que signifie qalam ?)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'livre', 'porte', 'stylo', 'table', 'قَلَم = stylo', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-03'), 'اقرأ الكلمة: بَيْت (Lis le mot)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'bayt', 'بَيْت = bayt (maison)', 1.0);

-- Objectif 4: Écriture de lettres isolées
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 24, 'Écrire les lettres arabes', 'كتابة الحروف العربية', 'CE1-AR-OBJ-04', 'الكتابة');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-04'), 'أي حرف يشبه "ح"؟ (Quelle lettre ressemble à ح ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'د', 'ر', 'خ', 'ص', 'خ ressemble à ح avec un point', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-04'), 'كم نقطة في حرف "ث"؟ (Combien de points sur ث ?)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', '1', '2', '3', '4', 'ث a 3 points au-dessus', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-04'), 'اكتب الحرف: م (Écris la lettre mim)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'م', 'م se trace ainsi', 1.0);

-- Objectif 5: Pronoms personnels (الضمائر)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 25, 'Connaître les pronoms', 'معرفة الضمائر', 'CE1-AR-OBJ-05', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-05'), 'أنا تعني: (أنا signifie)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'je', 'tu', 'il', 'nous', 'أنا = je', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-05'), 'هو تعني: (هو signifie)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'je', 'tu', 'il', 'elle', 'هو = il', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-05'), 'ما ضمير الجمع؟ نحن أو أنا (Quel est le pluriel ?)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'نحن', 'نحن = nous (pluriel)', 1.0);

-- Objectif 6: Masculin et féminin (المذكر والمؤنث)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 26, 'Distinguer masculin et féminin', 'التمييز بين المذكر والمؤنث', 'CE1-AR-OBJ-06', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-06'), 'كلمة "ولد" (garçon) هي: (Le mot walad est)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'مذكر', 'مؤنث', 'جمع', 'لا شيء', 'ولد est masculin', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-06'), 'علامة التأنيث الشائعة هي: (Le marqueur du féminin est)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'ال', 'ة', 'ي', 'و', 'La ة (ta marbuta) marque le féminin', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-06'), 'حول للمؤنث: طالب → ___ (Au féminin)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'طالبة', 'طالب → طالبة (étudiant → étudiante)', 1.0);

-- Objectif 7: Singulier et pluriel (المفرد والجمع)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 27, 'Former le pluriel', 'تشكيل الجمع', 'CE1-AR-OBJ-07', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-07'), 'جمع "كتاب" هو: (Le pluriel de livre)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'كتابان', 'كتابة', 'كتب', 'كتابين', 'كتاب → كتب (livres)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-07'), 'جمع المؤنث السالم ينتهي ب: (Le pluriel féminin se termine par)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'ون', 'ات', 'ين', 'ة', 'Le pluriel féminin régulier : ات', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-07'), 'حول للجمع: طالب → ___ (Au pluriel)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'طلاب', 'طالب → طلاب (étudiants)', 1.0);

-- Objectif 8: Articles définis (أدوات التعريف)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 28, 'Utiliser l''article défini', 'استخدام أداة التعريف', 'CE1-AR-OBJ-08', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-08'), 'أداة التعريف في العربية هي: (L''article défini est)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'ال', 'ما', 'من', 'في', 'ال est l''article défini', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-08'), 'أضف أداة التعريف: ___ بيت (Ajoute l''article)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'ال', 'في', 'من', 'على', 'البيت (la maison)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-08'), 'حول للمعرفة: قلم → ___ (Défini)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'القلم', 'القلم (le stylo)', 1.0);

-- Objectif 9: Verbes simples au présent (الأفعال البسيطة)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 29, 'Conjuguer des verbes simples', 'تصريف أفعال بسيطة', 'CE1-AR-OBJ-09', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-09'), 'أنا ___ (je mange : أكل)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'تأكل', 'آكل', 'يأكل', 'نأكل', 'أنا آكل (je mange)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-09'), 'هو ___ (il écrit : كتب)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'أكتب', 'تكتب', 'يكتب', 'نكتب', 'هو يكتب (il écrit)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-09'), 'صرّف: نحن ___ (لعب - jouer)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'نلعب', 'نحن نلعب (nous jouons)', 1.0);

-- Objectif 10: Lecture de phrases simples
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (1, 30, 'Lire des phrases simples', 'قراءة جمل بسيطة', 'CE1-AR-OBJ-10', 'القراءة');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-10'), 'اقرأ: "القط نائم" من ينام؟ (Qui dort ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'القط', 'الولد', 'الكلب', 'الطائر', 'القط (le chat) dort', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-10'), 'في جملة "أحمد يلعب بالكرة"، ماذا يفعل أحمد؟ (Que fait Ahmed ?)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'يأكل', 'يلعب', 'ينام', 'يجري', 'Ahmed joue (يلعب)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE1-AR-OBJ-10'), 'اقرأ وأجب: "الشمس مشرقة" ماذا تفعل الشمس؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'تشرق', 'الشمس مشرقة (le soleil brille)', 1.0);


-- ============================================================================
-- ARABE CE2 (30 questions)
-- ============================================================================

-- Objectif 1: Conjugaison au présent (المضارع)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 21, 'Conjuguer au présent', 'التصريف في المضارع', 'CE2-AR-OBJ-01', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-01'), 'هي ___ (تذهب - elle va)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'أذهب', 'يذهب', 'تذهب', 'نذهب', 'هي تذهب (elle va)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-01'), 'أنتم ___ (تلعبون - vous jouez)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'ألعب', 'يلعب', 'نلعب', 'تلعبون', 'أنتم تلعبون (vous jouez)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-01'), 'صرّف: هم ___ (كتب - ils écrivent)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'يكتبون', 'هم يكتبون (ils écrivent)', 1.0);

-- Objectif 2: Conjugaison au passé (الماضي)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 22, 'Conjuguer au passé', 'التصريف في الماضي', 'CE2-AR-OBJ-02', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-02'), 'أنا ___ الدرس (j''ai étudié : درس)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'أدرس', 'درست', 'يدرس', 'ندرس', 'أنا درست (j''ai étudié)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-02'), 'هم ___ إلى المدرسة (ils sont allés : ذهب)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'ذهبت', 'ذهب', 'ذهبوا', 'يذهبون', 'هم ذهبوا (ils sont allés)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-02'), 'صرّف بالماضي: نحن ___ (أكل - manger)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'أكلنا', 'نحن أكلنا (nous avons mangé)', 1.0);

-- Objectif 3: Phrase nominale et verbale
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 23, 'Distinguer phrase nominale et verbale', 'التمييز بين الجملة الاسمية والفعلية', 'CE2-AR-OBJ-03', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-03'), '"محمد طالب" هي جملة: (Mohamed est étudiant)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'اسمية', 'فعلية', 'كلا', 'لا شيء', 'Phrase nominale (commence par nom)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-03'), '"يلعب الولد" هي جملة: (Le garçon joue)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'اسمية', 'فعلية', 'كلا', 'لا شيء', 'Phrase verbale (commence par verbe)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-03'), 'ما نوع الجملة: "الكتاب جديد" (Type de phrase)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'اسمية', 'Phrase nominale', 1.0);

-- Objectif 4: Mubtada et khabar (المبتدأ والخبر)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 24, 'Identifier sujet et prédicat', 'تحديد المبتدأ والخبر', 'CE2-AR-OBJ-04', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-04'), 'في "البيت كبير"، ما هو المبتدأ؟ (Quel est le mubtada ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'البيت', 'كبير', 'الكبير', 'لا شيء', 'البيت est le mubtada (sujet)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-04'), 'في "الطالب مجتهد"، ما هو الخبر؟ (Quel est le khabar ?)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'الطالب', 'مجتهد', 'الجملة', 'لا شيء', 'مجتهد est le khabar (prédicat)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-04'), 'حدد المبتدأ: "السماء صافية"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'السماء', 'السماء est le mubtada', 1.0);

-- Objectif 5: Lecture et compréhension
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (2, 25, 'Comprendre un texte simple', 'فهم نص بسيط', 'CE2-AR-OBJ-05', 'القراءة');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-05'), 'نص: "القط ينام على السرير" أين ينام القط؟ (Où dort le chat ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'على الأرض', 'تحت الطاولة', 'على السرير', 'في الحديقة', 'Le chat dort sur le lit', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-05'), 'نص: "أحمد يحب كرة القدم" ماذا يحب أحمد؟ (Qu''aime Ahmed ?)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'السباحة', 'كرة القدم', 'القراءة', 'الموسيقى', 'Ahmed aime le football', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-05'), 'اقرأ: "فاطمة تقرأ كتابا في غرفتها" أين تقرأ فاطمة؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'في غرفتها', 'Fatima lit dans sa chambre', 1.0);

-- Objectifs 6-10 pour CE2
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(2, 26, 'Vocabulaire thématique', 'المفردات الموضوعية', 'CE2-AR-OBJ-06', 'المفردات'),
(2, 27, 'Formation des mots', 'تشكيل الكلمات', 'CE2-AR-OBJ-07', 'الصرف'),
(2, 28, 'Prépositions (حروف الجر)', 'حروف الجر', 'CE2-AR-OBJ-08', 'النحو'),
(2, 29, 'Ponctuation arabe', 'علامات الترقيم', 'CE2-AR-OBJ-09', 'الإملاء'),
(2, 30, 'Expression écrite simple', 'التعبير الكتابي البسيط', 'CE2-AR-OBJ-10', 'الكتابة');

-- Questions simplifiées CE2 (6-10)
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-06'), 'كلمة من مجال المدرسة: (Mot du champ lexical école)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'شجرة', 'كتاب', 'سيارة', 'بحر', 'كتاب (livre) → école', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-07'), 'الجذر من كلمة "كاتب"؟ (Racine de écrivain)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'كتب', 'كتاب', 'مكتوب', 'كتابة', 'كتب est la racine (k-t-b)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-08'), 'حرف الجر في "ذهبت إلى المدرسة"؟ (Préposition)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'ذهبت', 'المدرسة', 'إلى', 'لا يوجد', 'إلى est la préposition', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-09'), 'علامة نهاية السؤال: (Signe de fin de question)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', '.', '؟', '،', '!', '؟ pour les questions', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-10'), 'اكتب جملة عن المدرسة (Écris sur l''école)', 'SHORT_ANSWER', 'FACILE', 1, 'المدرسة كبيرة', 'Production libre', 1.0),
-- Moyenne
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-06'), 'كلمتان من مجال الأسرة (2 mots : famille)', 'SHORT_ANSWER', 'MOYENNE', 2, 'أب، أم', 'Exemples : père, mère...', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-07'), 'كلمات من جذر "علم" (Mots de la racine ع-ل-م)', 'SHORT_ANSWER', 'MOYENNE', 2, 'عالم، معلم، علوم', 'Famille de mots', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-08'), 'أكمل: ذهبت ___ البيت (في/إلى)', 'SHORT_ANSWER', 'MOYENNE', 2, 'إلى', 'إلى البيت (à la maison)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-09'), 'ضع الفاصلة: "أكلت تفاحة _ برتقالة"', 'SHORT_ANSWER', 'MOYENNE', 2, 'و', 'أكلت تفاحة وبرتقالة', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-10'), 'صف حيوانك المفضل (جملتان)', 'SHORT_ANSWER', 'MOYENNE', 2, 'القط حيواني المفضل. هو لطيف.', 'Description en 2 phrases', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-06'), 'أعط 3 كلمات عن الطبيعة', 'SHORT_ANSWER', 'DIFFICILE', 3, 'شجرة، نهر، جبل', '3 mots sur nature', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-07'), 'اشتق اسم الفاعل من "كتب"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'كاتب', 'كاتب (écrivain)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-08'), 'استخدم 3 حروف جر في جمل', 'SHORT_ANSWER', 'DIFFICILE', 3, 'في، على، من', 'في البيت، على الطاولة، من المدرسة', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-09'), 'صحح: "ما اسمك. أنا محمد؟"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ما اسمك؟ أنا محمد.', 'Correction de ponctuation', 1.0),
((SELECT id FROM objectives WHERE code = 'CE2-AR-OBJ-10'), 'اكتب فقرة عن يومك (4-5 جمل)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'استيقظت صباحا...', 'Production de 4-5 phrases', 1.0);


-- ============================================================================
-- ARABE CE3 (30 questions)
-- ============================================================================

-- Objectif 1: Conjugaison au futur (المستقبل)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 21, 'Conjuguer au futur', 'التصريف في المستقبل', 'CE3-AR-OBJ-01', 'الصرف');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-01'), 'غدا ___ إلى المدرسة (demain j''irai : ذهب)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'ذهبت', 'أذهب', 'ذهب', 'سأذهب', 'سأذهب (j''irai)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-01'), 'أنتم ___ الكتاب (vous lirez : قرأ)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'قرأتم', 'تقرأون', 'ستقرأون', 'يقرأون', 'ستقرأون (vous lirez)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-01'), 'صرّف بالمستقبل: هي ___ (كتب)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ستكتب', 'هي ستكتب (elle écrira)', 1.0);

-- Objectif 2: Analyse grammaticale (الإعراب)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 22, 'Initiation à l''analyse grammaticale', 'مقدمة في الإعراب', 'CE3-AR-OBJ-02', 'النحو');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-02'), 'في "يلعب الولد"، "الولد" هو: (الولد est)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'فعل', 'فاعل', 'مفعول', 'خبر', 'الولد est le فاعل (sujet)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-02'), 'في "أكل أحمد التفاحة"، "التفاحة" هو: (التفاحة est)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'فاعل', 'فعل', 'مفعول به', 'خبر', 'التفاحة est مفعول به (COD)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-02'), 'حدد الفاعل: "كتبت الطالبة الدرس"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'الطالبة', 'الطالبة est le فاعل', 1.0);

-- Objectif 3: Hamza et ses positions
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (3, 23, 'Écrire la hamza correctement', 'كتابة الهمزة بشكل صحيح', 'CE3-AR-OBJ-03', 'الإملاء');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-03'), 'أين تكتب الهمزة في "سأل"؟ (Position hamza)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'على ألف', 'على واو', 'على ياء', 'على السطر', 'Hamza sur alif', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-03'), 'كيف تكتب همزة "سُئل"؟ (Hamza dans su''ila)', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'A', 'على واو', 'على ألف', 'على ياء', 'منفردة', 'Hamza sur waw (après damma)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-03'), 'اكتب بالهمزة الصحيحة: را_س', 'SHORT_ANSWER', 'DIFFICILE', 3, 'رأس', 'رأس (hamza sur alif)', 1.0);

-- Objectif 4-10 CE3
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(3, 24, 'Types de mots (اسم، فعل، حرف)', 'أنواع الكلمات', 'CE3-AR-OBJ-04', 'النحو'),
(3, 25, 'La négation (النفي)', 'النفي', 'CE3-AR-OBJ-05', 'النحو'),
(3, 26, 'L''interrogation (الاستفهام)', 'الاستفهام', 'CE3-AR-OBJ-06', 'النحو'),
(3, 27, 'Ta marbouta et ha finale', 'التاء المربوطة والهاء', 'CE3-AR-OBJ-07', 'الإملاء'),
(3, 28, 'Synonymes et antonymes', 'المترادفات والأضداد', 'CE3-AR-OBJ-08', 'المفردات'),
(3, 29, 'Compréhension de récit', 'فهم القصة', 'CE3-AR-OBJ-09', 'القراءة'),
(3, 30, 'Rédaction de paragraphe', 'كتابة فقرة', 'CE3-AR-OBJ-10', 'الكتابة');

-- Questions CE3 (4-10)
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-04'), '"يلعب" هو: (يلعب est)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'اسم', 'فعل', 'حرف', 'لا شيء', 'يلعب est un verbe', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-05'), 'للنفي نستخدم: (Pour la négation)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'لا، لم، لن', 'هل، ما', 'في، على', 'من، إلى', 'لا، لم، لن pour négation', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-06'), 'أداة الاستفهام: ___ اسمك؟ (Outil interrogatif)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'هل', 'لماذا', 'ما', 'كيف', 'ما اسمك؟ (quel est...)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-07'), 'أيهما صحيح: (Lequel est correct ?)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'مدرسة', 'مدرسه', 'مدرسا', 'مدرسي', 'مدرسة (ta marbouta)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-08'), 'مرادف "كبير": (Synonyme de grand)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'صغير', 'قصير', 'نحيف', 'عظيم', 'عظيم = كبير', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-09'), 'نص: "خرج الولد إلى الحديقة ورأى طائرا جميلا" أين ذهب الولد؟', 'SHORT_ANSWER', 'FACILE', 1, 'إلى الحديقة', 'Il est allé au jardin', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-10'), 'اكتب 3 جمل عن عائلتك', 'SHORT_ANSWER', 'FACILE', 1, 'عائلتي كبيرة...', '3 phrases sur famille', 1.0),
-- Moyenne et Difficile simplifiées
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-04'), 'حدد نوع الكلمة: "جميل"', 'SHORT_ANSWER', 'MOYENNE', 2, 'اسم', 'جميل est un nom/adjectif', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-05'), 'انف الجملة: "هو يلعب"', 'SHORT_ANSWER', 'MOYENNE', 2, 'هو لا يلعب', 'Négation avec لا', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-06'), 'كوّن سؤالا من: "محمد في البيت"', 'SHORT_ANSWER', 'MOYENNE', 2, 'هل محمد في البيت؟', 'Question formée', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-07'), 'الفرق بين: مدرسة ومدرسه', 'SHORT_ANSWER', 'MOYENNE', 2, 'مدرسة صحيح، مدرسه خطأ', 'Ta marbouta vs ha', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-08'), 'ضد كلمة "طويل"', 'SHORT_ANSWER', 'MOYENNE', 2, 'قصير', 'قصير ≠ طويل', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-09'), 'ما العنوان المناسب للنص عن الطبيعة؟', 'SHORT_ANSWER', 'MOYENNE', 2, 'الطبيعة الجميلة', 'Titre approprié', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-10'), 'اكتب قصة قصيرة (5 جمل)', 'SHORT_ANSWER', 'MOYENNE', 2, 'كان يا ما كان...', 'Histoire courte', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-04'), 'صنف الكلمات: كتب، القلم، في، جميل', 'SHORT_ANSWER', 'DIFFICILE', 3, 'فعل، اسم، حرف، اسم', 'Classification', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-05'), 'حول للنفي بـ"لم": "يذهب إلى المدرسة"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'لم يذهب إلى المدرسة', 'Négation au passé', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-06'), 'اطرح 3 أسئلة مختلفة', 'SHORT_ANSWER', 'DIFFICILE', 3, 'ما؟ أين؟ متى؟', '3 questions différentes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-07'), 'متى تكتب التاء المربوطة؟', 'SHORT_ANSWER', 'DIFFICILE', 3, 'للمؤنث والجمع', 'Règle de ta marbouta', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-08'), 'أعط 3 أمثلة لمترادفات', 'SHORT_ANSWER', 'DIFFICILE', 3, 'بيت=منزل، كبير=عظيم', '3 paires de synonymes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-09'), 'لخص النص في جملة واحدة', 'SHORT_ANSWER', 'DIFFICILE', 3, 'الملخص...', 'Résumé en 1 phrase', 1.0),
((SELECT id FROM objectives WHERE code = 'CE3-AR-OBJ-10'), 'اكتب رسالة إلى صديق (6-7 جمل)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'عزيزي صديقي...', 'Lettre structurée', 1.0);


COMMIT;

DO $$
BEGIN
  RAISE NOTICE '✅ Import terminé : Arabe CE1, CE2, CE3 (90 questions)';
  RAISE NOTICE '📚 Total Arabe : 90 questions';
  RAISE NOTICE '⏳ Reste : Arabe CE4-CE6 (90 questions)';
END $$;

