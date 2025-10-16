-- =====================================================
-- 🎓 QUESTIONS FRANÇAIS ET ARABE - TOUS LES NIVEAUX
-- =====================================================
-- Date: 2025-10-12
-- Description: 110 questions manquantes
--              - Français CE2 à CE6 (50 questions)
--              - Arabe CE1 à CE6 (60 questions)
-- =====================================================

-- =====================================================
-- CE2 - FRANÇAIS (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 1, 1, 'Lis ce mot: MAISON', 'MULTIPLE_CHOICE', '{"A":"maison", "B":"masin", "C":"moison", "D":"mesion"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 2, 2, 'Quelle est une voyelle?', 'MULTIPLE_CHOICE', '{"A":"B", "B":"T", "C":"E", "D":"R"}'::jsonb, 'C', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 3, 3, 'Que veut dire: "Le chat mange."?', 'MULTIPLE_CHOICE', '{"A":"Le chat dort", "B":"Le chat est en train de manger", "C":"Le chat court", "D":"Le chat joue"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 4, 4, 'Forme une phrase avec: "Je / mange / une pomme"', 'MULTIPLE_CHOICE', '{"A":"Je mange une pomme", "B":"Une pomme je mange", "C":"Mange je pomme une", "D":"Pomme une mange je"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 5, 5, 'Quel est le pluriel de "chat"?', 'MULTIPLE_CHOICE', '{"A":"chat", "B":"chats", "C":"chates", "D":"chattes"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 6, 6, 'Écris correctement: "un livre"', 'MULTIPLE_CHOICE', '{"A":"un livre", "B":"un livr", "C":"un livrre", "D":"un livree"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 7, 7, 'Combien y a-t-il de lettres dans l''alphabet?', 'MULTIPLE_CHOICE', '{"A":"24", "B":"26", "C":"28", "D":"30"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 8, 8, 'Copie sans faute: "ÉCOLE"', 'FILL_BLANK', '{}'::jsonb, 'ÉCOLE', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 9, 9, 'Qu''est-ce qu''un nom?', 'MULTIPLE_CHOICE', '{"A":"Une action", "B":"Un mot qui désigne quelque chose", "C":"Un verbe", "D":"Une couleur"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'), 10, 10, 'Lis cette syllabe: "TA"', 'MULTIPLE_CHOICE', '{"A":"ta", "B":"at", "C":"te", "D":"to"}'::jsonb, 'A', 'easy', 1.00);

-- =====================================================
-- CE3 - FRANÇAIS (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 1, 1, 'Dans "Le chat dort", quel est le verbe?', 'MULTIPLE_CHOICE', '{"A":"Le", "B":"chat", "C":"dort", "D":"Le chat"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 2, 2, 'Conjugue "manger" au présent (je)', 'MULTIPLE_CHOICE', '{"A":"je mange", "B":"je manges", "C":"je mangé", "D":"je mangeais"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 3, 3, 'Lis: "Sara va à l''école tous les jours." Où va Sara?', 'MULTIPLE_CHOICE', '{"A":"Au marché", "B":"À l''école", "C":"À la maison", "D":"Au parc"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 4, 4, 'Quelle phrase est correcte?', 'MULTIPLE_CHOICE', '{"A":"Je aime les pommes", "B":"J''aime les pommes", "C":"Je aim les pommes", "D":"J aime les pommes"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 5, 5, 'Accorde: "Le garçon (courir)"', 'MULTIPLE_CHOICE', '{"A":"Le garçon courir", "B":"Le garçon cours", "C":"Le garçon court", "D":"Le garçon courre"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 6, 6, 'Quel son fait "CH" dans "chat"?', 'MULTIPLE_CHOICE', '{"A":"k", "B":"ch", "C":"s", "D":"sh"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 7, 7, 'Que veut dire "content"?', 'MULTIPLE_CHOICE', '{"A":"Triste", "B":"Heureux", "C":"En colère", "D":"Fatigué"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 8, 8, 'Écris une phrase avec "je" et "jouer"', 'FILL_BLANK', '{}'::jsonb, 'Je joue', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 9, 9, 'Trouve le déterminant: "_____ maison est grande"', 'MULTIPLE_CHOICE', '{"A":"Un", "B":"Le", "C":"La", "D":"Les"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 10, 10, 'Lis à haute voix: "Papa lit le journal"', 'FILL_BLANK', '{}'::jsonb, 'correct', 'medium', 1.00);

-- =====================================================
-- CE4 - FRANÇAIS (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 1, 1, 'Décompose: "Les enfants jouent" - Sujet + Verbe', 'MULTIPLE_CHOICE', '{"A":"Les + enfants jouent", "B":"Les enfants + jouent", "C":"Les + enfants + jouent", "D":"Les enfants jouent"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 2, 2, 'Conjugue "finir" au futur (nous)', 'MULTIPLE_CHOICE', '{"A":"nous finissons", "B":"nous finirons", "C":"nous finissions", "D":"nous avons fini"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 3, 3, 'Lis le texte et réponds: "Le lion est le roi de la jungle. Il est fort et courageux." Qui est le roi?', 'MULTIPLE_CHOICE', '{"A":"L''éléphant", "B":"Le lion", "C":"Le tigre", "D":"L''aigle"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 4, 4, 'Quel type de phrase: "Viens ici!"', 'MULTIPLE_CHOICE', '{"A":"Déclarative", "B":"Interrogative", "C":"Exclamative", "D":"Impérative"}'::jsonb, 'D', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 5, 5, 'Accorde: "Les fille___ sont contente___"', 'MULTIPLE_CHOICE', '{"A":"fille / contente", "B":"filles / contentes", "C":"fille / contentes", "D":"filles / contente"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 6, 6, 'Choisis le bon homophone: "Il ___ (a/à) faim"', 'MULTIPLE_CHOICE', '{"A":"a", "B":"à", "C":"as", "D":"ah"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 7, 7, 'Trouve un synonyme de "grand"', 'MULTIPLE_CHOICE', '{"A":"petit", "B":"large", "C":"énorme", "D":"court"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 8, 8, 'Rédige une phrase sur ton animal préféré', 'FILL_BLANK', '{}'::jsonb, 'variable', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 9, 9, 'Trouve le COD: "Je mange une pomme"', 'MULTIPLE_CHOICE', '{"A":"Je", "B":"mange", "C":"une pomme", "D":"une"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'), 10, 10, 'Lis avec expression: "Quelle belle journée!"', 'FILL_BLANK', '{}'::jsonb, 'correct', 'medium', 1.00);

-- =====================================================
-- CE5 - FRANÇAIS (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 1, 1, 'Identifie les groupes: "Dans le jardin, les enfants jouent joyeusement"', 'MULTIPLE_CHOICE', '{"A":"2 groupes", "B":"3 groupes", "C":"4 groupes", "D":"5 groupes"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 2, 2, 'Conjugue "partir" au futur simple (ils)', 'MULTIPLE_CHOICE', '{"A":"ils partent", "B":"ils partiront", "C":"ils partaient", "D":"ils sont partis"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 3, 3, 'Lis le texte informatif et trouve l''idée principale: "Les abeilles produisent du miel..."', 'MULTIPLE_CHOICE', '{"A":"Les abeilles volent", "B":"Le rôle des abeilles", "C":"Le miel est sucré", "D":"Les fleurs"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 4, 4, 'Identifie la phrase complexe', 'MULTIPLE_CHOICE', '{"A":"Je mange.", "B":"Je mange et je bois.", "C":"Je mange parce que j''ai faim.", "D":"Je mange une pomme."}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 5, 5, 'Accorde le participe passé: "Elle est (partir)"', 'MULTIPLE_CHOICE', '{"A":"parti", "B":"partie", "C":"partis", "D":"parties"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 6, 6, 'Trouve l''antonyme de "monter"', 'MULTIPLE_CHOICE', '{"A":"grimper", "B":"descendre", "C":"escalader", "D":"lever"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 7, 7, 'Trouve le mot de la famille de "terre"', 'MULTIPLE_CHOICE', '{"A":"terrestre", "B":"mer", "C":"ciel", "D":"eau"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 8, 8, 'Rédige un court texte narratif (3 phrases)', 'FILL_BLANK', '{}'::jsonb, 'variable', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 9, 9, 'Trouve le COI: "Je parle à mon ami"', 'MULTIPLE_CHOICE', '{"A":"Je", "B":"parle", "C":"à mon ami", "D":"mon ami"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Français'), 10, 10, 'Lis avec intonation: "Es-tu prêt pour l''école?"', 'FILL_BLANK', '{}'::jsonb, 'correct', 'hard', 1.00);

-- =====================================================
-- CE6 - FRANÇAIS (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 1, 1, 'Dans "Le grand chat noir dort paisiblement", trouve le sujet', 'MULTIPLE_CHOICE', '{"A":"Le grand chat noir", "B":"chat", "C":"dort", "D":"paisiblement"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 2, 2, 'Conjugue "avoir" au passé composé (nous)', 'MULTIPLE_CHOICE', '{"A":"nous avons", "B":"nous avons eu", "C":"nous ayons eu", "D":"nous eûmes"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 3, 3, 'Comprends le texte: "Pierre, épuisé après sa journée, s''endormit rapidement." Pourquoi Pierre s''endort?', 'MULTIPLE_CHOICE', '{"A":"Il s''ennuie", "B":"Il est fatigué", "C":"Il a froid", "D":"Il est malade"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 4, 4, 'Identifie le type: "Quel magnifique paysage!"', 'MULTIPLE_CHOICE', '{"A":"Déclarative", "B":"Interrogative", "C":"Exclamative", "D":"Impérative"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 5, 5, 'Accorde: "Les garçons sont (arriver)"', 'MULTIPLE_CHOICE', '{"A":"arriver", "B":"arrivé", "C":"arrivés", "D":"arrivées"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 6, 6, 'Choisis: "Leur/Leurs maison est belle"', 'MULTIPLE_CHOICE', '{"A":"Leur", "B":"Leurs", "C":"L''heure", "D":"L''heur"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 7, 7, 'Enrichis: "Il marche" avec un adverbe', 'MULTIPLE_CHOICE', '{"A":"Il marche vite", "B":"Il marche une rue", "C":"Il marche et", "D":"Il marche le"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 8, 8, 'Rédige une description d''un lieu (5 phrases)', 'FILL_BLANK', '{}'::jsonb, 'variable', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 9, 9, 'Trouve le complément circonstanciel: "Je vais à l''école demain"', 'MULTIPLE_CHOICE', '{"A":"Je", "B":"à l''école", "C":"demain", "D":"vais"}'::jsonb, 'C', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Français'), 10, 10, 'Lis ce texte avec fluidité: "Le vent soufflait fort..."', 'FILL_BLANK', '{}'::jsonb, 'correct', 'hard', 1.00);

-- =====================================================
-- CE1 - ARABE (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 1, 1, 'تعرف على هذا الحرف: أ', 'MULTIPLE_CHOICE', '{"A":"ألف", "B":"باء", "C":"تاء", "D":"ثاء"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 2, 2, 'اقرأ هذه الحركة: َ (فتحة)', 'MULTIPLE_CHOICE', '{"A":"فتحة", "B":"ضمة", "C":"كسرة", "D":"سكون"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 3, 3, 'كون مقطعاً من: م + َ', 'MULTIPLE_CHOICE', '{"A":"مَ", "B":"مِ", "C":"مُ", "D":"ما"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 4, 4, 'اقرأ هذه الكلمة: بَبَ', 'MULTIPLE_CHOICE', '{"A":"بب", "B":"بَبَ", "C":"بيب", "D":"باب"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 5, 5, 'اكتب حرف الباء: ب', 'FILL_BLANK', '{}'::jsonb, 'ب', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 6, 6, 'ما معنى كلمة "قلم"?', 'MULTIPLE_CHOICE', '{"A":"كتاب", "B":"قلم", "C":"كرسي", "D":"باب"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 7, 7, 'تعرف على اسمك بالعربية', 'FILL_BLANK', '{}'::jsonb, 'variable', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 8, 8, 'انسخ هذه الحروف: س ل م', 'FILL_BLANK', '{}'::jsonb, 'سلم', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 9, 9, 'حدد الصوت الأول في كلمة "مدرسة"', 'MULTIPLE_CHOICE', '{"A":"م", "B":"د", "C":"ر", "D":"س"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Arabe'), 10, 10, 'افهم هذه الكلمة شفوياً: "كتاب"', 'MULTIPLE_CHOICE', '{"A":"شيء نقرأ فيه", "B":"شيء نلعب به", "C":"شيء نأكله", "D":"شيء نلبسه"}'::jsonb, 'A', 'easy', 1.00);

-- =====================================================
-- CE2 - ARABE (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 1, 1, 'اقرأ هذه الكلمة: كِتَاب', 'MULTIPLE_CHOICE', '{"A":"كتاب", "B":"كتب", "C":"كاتب", "D":"مكتب"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 2, 2, 'ما معنى كلمة "قلم"?', 'MULTIPLE_CHOICE', '{"A":"للكتابة", "B":"للأكل", "C":"للنوم", "D":"للعب"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 3, 3, 'كم عدد الحروف العربية?', 'MULTIPLE_CHOICE', '{"A":"26", "B":"28", "C":"30", "D":"32"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 4, 4, 'كوّن كلمة من الحروف: ك + ت + ب', 'MULTIPLE_CHOICE', '{"A":"كتب", "B":"بكت", "C":"تكب", "D":"بتك"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 5, 5, 'اقرأ جملة بسيطة: "الولد يلعب"', 'MULTIPLE_CHOICE', '{"A":"صحيح", "B":"خطأ", "C":"غير واضح", "D":"لا أعرف"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 6, 6, 'تعلم كلمة جديدة: "مدرسة" تعني:', 'MULTIPLE_CHOICE', '{"A":"بيت", "B":"مكان الدراسة", "C":"سوق", "D":"حديقة"}'::jsonb, 'B', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 7, 7, 'اكتب حرف "س" بشكل صحيح', 'FILL_BLANK', '{}'::jsonb, 'س', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 8, 8, 'انسخ كلمة "كتاب"', 'FILL_BLANK', '{}'::jsonb, 'كتاب', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 9, 9, 'تعرف على الحركة القصيرة: َ', 'MULTIPLE_CHOICE', '{"A":"فتحة", "B":"ضمة", "C":"كسرة", "D":"تنوين"}'::jsonb, 'A', 'easy', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Arabe'), 10, 10, 'احفظ هذه الكلمات: قلم، كتاب، مدرسة', 'FILL_BLANK', '{}'::jsonb, 'correct', 'easy', 1.00);

-- =====================================================
-- CE3 - ARABE (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 1, 1, 'اقرأ الجملة: "الطالب يدرس في المدرسة"', 'MULTIPLE_CHOICE', '{"A":"صحيح", "B":"خطأ", "C":"ناقص", "D":"غير واضح"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 2, 2, 'افهم هذا النص القصير: "ذهب أحمد إلى السوق" - أين ذهب أحمد?', 'MULTIPLE_CHOICE', '{"A":"المدرسة", "B":"السوق", "C":"البيت", "D":"الحديقة"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 3, 3, 'ما هو الفعل في هذه الجملة: "يلعب الولد"?', 'MULTIPLE_CHOICE', '{"A":"يلعب", "B":"الولد", "C":"اللعب", "D":"لعب"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 4, 4, 'حدد نوع الكلمة: "كتاب"', 'MULTIPLE_CHOICE', '{"A":"فعل", "B":"اسم", "C":"حرف", "D":"ضمير"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 5, 5, 'صرّف الفعل "كتب" في الماضي (هو)', 'MULTIPLE_CHOICE', '{"A":"يكتب", "B":"كتب", "C":"اكتب", "D":"كاتب"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 6, 6, 'تعلم كلمة جديدة: "سعيد" تعني:', 'MULTIPLE_CHOICE', '{"A":"حزين", "B":"فرحان", "C":"غاضب", "D":"متعب"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 7, 7, 'اكتب جملة بسيطة عن المدرسة', 'FILL_BLANK', '{}'::jsonb, 'variable', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 8, 8, 'أجب على السؤال: "ما اسمك?"', 'FILL_BLANK', '{}'::jsonb, 'variable', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 9, 9, 'تعرف على علامة الترقيم: .', 'MULTIPLE_CHOICE', '{"A":"نقطة", "B":"فاصلة", "C":"علامة تعجب", "D":"علامة استفهام"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Arabe'), 10, 10, 'احفظ هذا النص القصير: "العلم نور"', 'FILL_BLANK', '{}'::jsonb, 'العلم نور', 'medium', 1.00);

-- =====================================================
-- CE4 - ARABE (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 1, 1, 'اقرأ النص مع الفهم: "في الصباح، استيقظ محمد مبكراً..." - متى استيقظ محمد?', 'MULTIPLE_CHOICE', '{"A":"في الصباح", "B":"في المساء", "C":"في الظهر", "D":"في الليل"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 2, 2, 'حدد الفكرة الرئيسية: "الماء ضروري للحياة..."', 'MULTIPLE_CHOICE', '{"A":"الماء نظيف", "B":"أهمية الماء", "C":"الماء بارد", "D":"نشرب الماء"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 3, 3, 'طبق قاعدة النحو: "ال" في كلمة "الكتاب"', 'MULTIPLE_CHOICE', '{"A":"للتعريف", "B":"للتنكير", "C":"للجمع", "D":"للتأنيث"}'::jsonb, 'A', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 4, 4, 'ميّز بين الجملة الفعلية والاسمية: "محمد طالب"', 'MULTIPLE_CHOICE', '{"A":"جملة فعلية", "B":"جملة اسمية", "C":"ليست جملة", "D":"غير واضح"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 5, 5, 'صرّف الفعل "درس" في المضارع (هو)', 'MULTIPLE_CHOICE', '{"A":"درس", "B":"يدرس", "C":"دارس", "D":"مدروس"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 6, 6, 'أثرِ مفرداتك: مرادف "كبير"', 'MULTIPLE_CHOICE', '{"A":"صغير", "B":"ضخم", "C":"قصير", "D":"رفيع"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 7, 7, 'اكتب جملة كاملة عن هوايتك', 'FILL_BLANK', '{}'::jsonb, 'variable', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 8, 8, 'افهم التعليمة: "اكتب اسمك في أعلى الصفحة"', 'MULTIPLE_CHOICE', '{"A":"في الأسفل", "B":"في الأعلى", "C":"في الوسط", "D":"في الجانب"}'::jsonb, 'B', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 9, 9, 'استخدم علامة الترقيم المناسبة: "ما اسمك___"', 'MULTIPLE_CHOICE', '{"A":".", "B":"،", "C":"؟", "D":"!"}'::jsonb, 'C', 'medium', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 10, 10, 'اقرأ هذا البيت الشعري: "العلم يبني بيوتاً لا عماد لها"', 'FILL_BLANK', '{}'::jsonb, 'correct', 'medium', 1.00);

-- =====================================================
-- CE5 - ARABE (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 1, 1, 'اقرأ النص بطلاقة وتعبير: "في يوم من الأيام..."', 'FILL_BLANK', '{}'::jsonb, 'correct', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 2, 2, 'افهم النص السردي وحدد الشخصيات الرئيسية', 'MULTIPLE_CHOICE', '{"A":"البطل", "B":"المكان", "C":"الزمان", "D":"الأحداث"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 3, 3, 'طبق قواعد النحو: إعراب "الكتابُ"', 'MULTIPLE_CHOICE', '{"A":"مبتدأ مرفوع", "B":"فاعل منصوب", "C":"مفعول به", "D":"خبر مرفوع"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 4, 4, 'حلل تركيب الجملة: "ذهب الطالب إلى المدرسة مبكراً"', 'MULTIPLE_CHOICE', '{"A":"فعل + فاعل + جار ومجرور + حال", "B":"فعل فقط", "C":"اسم + فعل", "D":"جملة اسمية"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 5, 5, 'صرّف الفعل "يكتب" في الماضي والمضارع والأمر', 'MULTIPLE_CHOICE', '{"A":"كتب، يكتب، اكتب", "B":"كاتب، مكتوب، كتابة", "C":"يكتب، كتب، كتابة", "D":"كتاب، كتب، مكتبة"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 6, 6, 'استخدم مفردات متنوعة: اختر كلمة أكثر دقة من "جميل"', 'MULTIPLE_CHOICE', '{"A":"حسن", "B":"رائع", "C":"بديع", "D":"كل ما سبق"}'::jsonb, 'D', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 7, 7, 'اكتب نصاً متماسكاً (5 أسطر) عن موضوع معين', 'FILL_BLANK', '{}'::jsonb, 'variable', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 8, 8, 'حلل النص واستخرج الأفكار الرئيسية', 'FILL_BLANK', '{}'::jsonb, 'variable', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 9, 9, 'أتقن قواعد الإملاء: الهمزة المتوسطة في "سُئِلَ"', 'MULTIPLE_CHOICE', '{"A":"على واو", "B":"على ياء", "C":"على ألف", "D":"مفردة"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'), 10, 10, 'افهم وحلل هذا البيت الشعري: "إنما الأمم الأخلاق ما بقيت"', 'MULTIPLE_CHOICE', '{"A":"أهمية الأخلاق", "B":"قوة الأمم", "C":"الحضارة", "D":"التاريخ"}'::jsonb, 'A', 'hard', 1.00);

-- =====================================================
-- CE6 - ARABE (10 questions)
-- =====================================================
INSERT INTO tarl_questions (assessment_id, objective_number, question_number, question_text, question_type, options, correct_answer, difficulty_level, points) VALUES
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 1, 1, 'اقرأ النص بطلاقة وفهم عميق: "تعتبر اللغة العربية من أقدم اللغات..."', 'FILL_BLANK', '{}'::jsonb, 'correct', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 2, 2, 'حدد الفكرة العامة والأفكار الجزئية في النص', 'MULTIPLE_CHOICE', '{"A":"فكرة واحدة فقط", "B":"فكرة عامة + أفكار جزئية", "C":"أفكار متفرقة", "D":"لا توجد أفكار"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 3, 3, 'استعمل قواعد النحو: إعراب جملة "يدرس الطالب الدرسَ"', 'MULTIPLE_CHOICE', '{"A":"فعل + فاعل + مفعول به", "B":"فعل + مبتدأ + خبر", "C":"اسم + فعل + حال", "D":"جملة اسمية"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 4, 4, 'ميّز بين أنواع الجمل: "إنّ العلم نورٌ"', 'MULTIPLE_CHOICE', '{"A":"جملة فعلية", "B":"جملة اسمية منسوخة", "C":"جملة شرطية", "D":"جملة استفهامية"}'::jsonb, 'B', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 5, 5, 'صرّف الفعل "علّم" في الماضي والمضارع والأمر (أنتَ)', 'MULTIPLE_CHOICE', '{"A":"علّمتَ، تعلّم، علّم", "B":"علمتَ، تعلمُ، اعلم", "C":"عَلِمَ، يَعْلَمُ، اعلمْ", "D":"علّم، يعلّم، علّم"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 6, 6, 'أثرِ الرصيد اللغوي: استخدم كلمات من حقل معجمي واحد', 'MULTIPLE_CHOICE', '{"A":"مدرسة، معلم، طالب، كتاب", "B":"بيت، سيارة، شجرة، قلم", "C":"أحمر، كبير، سريع، جميل", "D":"اليوم، غداً، أمس، الآن"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 7, 7, 'اكتب فقرة قصيرة حول موضوع محدد (8 أسطر)', 'FILL_BLANK', '{}'::jsonb, 'variable', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 8, 8, 'استخرج المعلومات من النص: "بلغ عدد السكان..."', 'FILL_BLANK', '{}'::jsonb, 'variable', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 9, 9, 'وظّف علامات الترقيم المناسبة في هذه الفقرة', 'MULTIPLE_CHOICE', '{"A":"نقطة، فاصلة، نقطتان", "B":"نقطة فقط", "C":"فاصلة فقط", "D":"لا حاجة لعلامات"}'::jsonb, 'A', 'hard', 1.00),
((SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Arabe'), 10, 10, 'اقرأ الشعر واستنتج معانيه: "وإذا كانت النفوس كباراً..."', 'MULTIPLE_CHOICE', '{"A":"الطموح والهمة", "B":"الحزن", "C":"الفرح", "D":"الغضب"}'::jsonb, 'A', 'hard', 1.00);

-- =====================================================
-- AFFICHER UN RÉSUMÉ
-- =====================================================
SELECT '✅ Questions Français et Arabe insérées avec succès!' as status;
SELECT '📊 Nombre total de questions ajoutées: ' || COUNT(*) FROM tarl_questions WHERE assessment_id IN (
    SELECT assessment_id FROM tarl_assessments WHERE (level != 'CE1' AND subject = 'Français') OR subject = 'Arabe'
);
SELECT '📚 Total général de questions: ' || COUNT(*) FROM tarl_questions;

