-- ============================================================================
-- QUESTIONS FRANÇAISES CE5 et CE6 (60 QUESTIONS)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- FRANÇAIS CE5 (30 questions)
-- ============================================================================

-- Objectif 1: Temps composés (plus-que-parfait)
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 11, 'Maîtriser le plus-que-parfait', 'إتقان الماضي التام', 'CE5-FR-OBJ-01', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-01'), 'J''___ (manger) avant ton arrivée', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'ai mangé', 'mangeais', 'avais mangé', 'mangerais', 'J''avais mangé (plus-que-parfait)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-01'), 'Ils ___ déjà (partir) quand je suis arrivé', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'sont partis', 'étaient partis', 'partaient', 'partiront', 'Étaient partis (plus-que-parfait)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-01'), 'Conjugue : Elle (finir) son travail avant midi', 'SHORT_ANSWER', 'DIFFICILE', 3, 'avait fini', 'Elle avait fini (plus-que-parfait)', 1.0);

-- Objectif 2: Voix passive
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 12, 'Transformer à la voix passive', 'التحويل إلى المبني للمجهول', 'CE5-FR-OBJ-02', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-02'), '"Le chat mange la souris" à la voix passive :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'Le chat est mangé', 'La souris mange', 'La souris est mangée', 'Le chat a mangé', 'La souris est mangée par le chat', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-02'), 'Quelle phrase est à la voix passive ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'Paul lit un livre', 'Un livre est lu par Paul', 'Paul a lu', 'Paul lisait', 'Voix passive avec "être + participe"', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-02'), 'Transforme : "Le professeur corrige les copies"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Les copies sont corrigées par le professeur', 'Voix passive', 1.0);

-- Objectif 3: Analyse grammaticale complète
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 13, 'Analyser une phrase complète', 'تحليل جملة كاملة', 'CE5-FR-OBJ-03', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-03'), 'Dans "Le petit garçon joue", quel est le sujet ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'petit', 'Le petit garçon', 'joue', 'garçon', 'Le petit garçon est le sujet complet', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-03'), 'Dans "Elle donne un livre à son frère", quel est le COI ?', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'Elle', 'un livre', 'son frère', 'à son frère', 'À son frère est COI (à qui ?)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-03'), 'Trouve le verbe dans : "Les élèves travaillent sérieusement"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'travaillent', 'Travaillent est le verbe', 1.0);

-- Objectif 4: Modes et temps verbaux
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 14, 'Reconnaître modes et temps', 'التعرف على الأنماط والأزمنة', 'CE5-FR-OBJ-04', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-04'), '"Je chante" est conjugué au :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'présent', 'imparfait', 'futur', 'passé composé', 'Présent de l''indicatif', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-04'), '"Qu''il vienne !" est au mode :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'indicatif', 'impératif', 'subjonctif', 'conditionnel', 'Subjonctif présent', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-04'), 'À quel temps : "J''avais fini" ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'plus-que-parfait', 'Plus-que-parfait', 1.0);

-- Objectif 5: Conjugaison à tous les temps
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (5, 15, 'Conjuguer aux principaux temps', 'التصريف في الأزمنة الرئيسية', 'CE5-FR-OBJ-05', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-05'), 'Conjugue "aller" au futur : Nous ___', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'allons', 'allions', 'sommes allés', 'irons', 'Nous irons (futur)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-05'), 'Conjugue "faire" à l''imparfait : Vous ___', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'faites', 'faisiez', 'ferez', 'avez fait', 'Vous faisiez (imparfait)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-05'), 'Conjugue "voir" au conditionnel : Je ___', 'SHORT_ANSWER', 'DIFFICILE', 3, 'verrais', 'Je verrais (conditionnel)', 1.0);

-- Objectifs 6-10 pour CE5
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(5, 16, 'Analyse littéraire d''un texte', 'التحليل الأدبي لنص', 'CE5-FR-OBJ-06', 'Littérature'),
(5, 17, 'Figures de style avancées', 'الأساليب البلاغية المتقدمة', 'CE5-FR-OBJ-07', 'Littérature'),
(5, 18, 'Enrichir son vocabulaire', 'إثراء المفردات', 'CE5-FR-OBJ-08', 'Vocabulaire'),
(5, 19, 'Orthographe lexicale', 'الإملاء المعجمي', 'CE5-FR-OBJ-09', 'Orthographe'),
(5, 20, 'Rédaction argumentée', 'كتابة حجاجية', 'CE5-FR-OBJ-10', 'Production écrite');

-- Questions CE5 (objectifs 6-10) - Format simplifié
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-06'), 'Le narrateur d''une histoire peut être :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'un personnage', 'invisible', 'les deux', 'aucun', 'Narrateur interne ou externe', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-07'), 'Une personnification consiste à :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'comparer deux choses', 'donner vie à un objet', 'répéter un mot', 'exagérer', 'Donner des caractéristiques humaines', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-08'), 'Un synonyme de "rapide" :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'lent', 'calme', 'vite', 'grand', 'Vite = rapide', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-09'), 'Comment s''écrit le pluriel de "travail" ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'travails', 'travaux', 'travailes', 'travails', 'Travaux (pluriel irrégulier)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-10'), 'Dans un texte argumentatif, on doit :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'donner des arguments', 'raconter une histoire', 'décrire un lieu', 'faire rire', 'Argumenter = donner des raisons', 1.0),
-- Moyenne et difficile pour 6-10
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-06'), 'Identifie le point de vue : "Je marchais dans la rue"', 'SHORT_ANSWER', 'MOYENNE', 2, 'interne', 'Point de vue interne (je)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-07'), 'Trouve la métaphore : "Ses yeux sont des étoiles"', 'SHORT_ANSWER', 'MOYENNE', 2, 'ses yeux sont des étoiles', 'Métaphore complète', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-08'), 'Donne l''antonyme de "monter"', 'SHORT_ANSWER', 'MOYENNE', 2, 'descendre', 'Descendre = contraire de monter', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-09'), 'Écris correctement : acc_eil (u/ue)', 'SHORT_ANSWER', 'MOYENNE', 2, 'accueil', 'Accueil (avec ue)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-10'), 'Donne un argument pour : "Le sport est important"', 'SHORT_ANSWER', 'MOYENNE', 2, 'Le sport garde en bonne santé', 'Exemple d''argument valide', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-06'), 'Analyse : Dans "Il pleuvait ce jour-là", quel est le temps verbal ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'imparfait', 'Pleuvait = imparfait', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-07'), 'Crée une comparaison avec "lune"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'brillante comme la lune', 'Production libre', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-08'), 'Trouve 2 mots de la famille de "terre"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'terrain, terrasse', 'Famille de terre', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-09'), 'Corrige : "Ils ce sont amusé hier"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Ils se sont amusés hier', 'Correction complète', 1.0),
((SELECT id FROM objectives WHERE code = 'CE5-FR-OBJ-10'), 'Écris un paragraphe argumentatif sur : "Pourquoi lire est important ?" (4-5 phrases)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Lire est important car...', 'Production argumentée', 1.0);


-- ============================================================================
-- FRANÇAIS CE6 (30 questions)
-- ============================================================================

-- Objectif 1: Concordance des temps
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 11, 'Respecter la concordance des temps', 'احترام توافق الأزمنة', 'CE6-FR-OBJ-01', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-01'), 'Je savais qu''il ___ (venir)', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'vient', 'venait', 'viendrait', 'est venu', 'Il viendrait (concordance)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-01'), 'Elle a dit qu''elle ___ (partir) demain', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'part', 'partait', 'est partie', 'partirait', 'Elle partirait (concordance)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-01'), 'Complète : Il pensait que nous (réussir)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'réussirions', 'Nous réussirions (conditionnel)', 1.0);

-- Objectif 2: Analyse littéraire avancée
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 12, 'Analyser un texte littéraire', 'تحليل نص أدبي', 'CE6-FR-OBJ-02', 'Littérature');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-02'), 'Un texte poétique se reconnaît à :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'des chapitres', 'des vers et rimes', 'des dialogues', 'des numéros', 'Poésie = vers et rimes', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-02'), 'Une strophe est :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'un vers', 'une rime', 'un groupe de vers', 'un poème', 'Strophe = groupe de vers', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-02'), 'Quel est le thème principal d''un texte sur la nature et la pollution ?', 'SHORT_ANSWER', 'DIFFICILE', 3, 'environnement', 'Thème : environnement/écologie', 1.0);

-- Objectif 3: Subjonctif et impératif
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 13, 'Maîtriser subjonctif et impératif', 'إتقان الصيغة الشرطية والأمر', 'CE6-FR-OBJ-03', 'Conjugaison');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-03'), 'Impératif de "aller" à la 2e personne du singulier :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'vas', 'va', 'allez', 'aille', 'Va ! (impératif)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-03'), 'Il faut que tu ___ (savoir) ta leçon', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'D', 'sais', 'savais', 'sauras', 'saches', 'Que tu saches (subjonctif)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-03'), 'Conjugue à l''impératif pluriel : (finir) vos devoirs', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Finissez', 'Finissez ! (impératif)', 1.0);

-- Objectif 4: Propositions subordonnées
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 14, 'Analyser les subordonnées', 'تحليل الجمل التابعة', 'CE6-FR-OBJ-04', 'Grammaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-04'), 'Dans "Je pense qu''il viendra", la subordonnée est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'Je pense', 'pense', 'qu''il viendra', 'aucune', 'Qu''il viendra est subordonnée', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-04'), 'Une subordonnée relative commence par :', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'B', 'que (conjonction)', 'qui, que, dont, où', 'si', 'quand', 'Pronoms relatifs', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-04'), 'Identifie la subordonnée : "L''enfant qui joue est mon frère"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'qui joue', 'Qui joue est la subordonnée relative', 1.0);

-- Objectif 5: Registres de langue
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain)
VALUES (6, 15, 'Distinguer les registres de langue', 'التمييز بين مستويات اللغة', 'CE6-FR-OBJ-05', 'Vocabulaire');

INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-05'), 'Quel registre : "Salut, ça va ?"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'soutenu', 'familier', 'courant', 'littéraire', 'Familier (informel)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-05'), 'Quel registre : "Bonjour, comment allez-vous ?"', 'MULTIPLE_CHOICE', 'MOYENNE', 2, 'C', 'familier', 'soutenu', 'courant', 'vulgaire', 'Courant (neutre)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-05'), 'Transforme en registre soutenu : "Tu veux quoi ?"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Que désirez-vous ?', 'Forme soutenue', 1.0);

-- Objectifs 6-10 pour CE6
INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, code, competency_domain) VALUES
(6, 16, 'Compréhension de textes complexes', 'فهم نصوص معقدة', 'CE6-FR-OBJ-06', 'Lecture'),
(6, 17, 'Maîtrise de l''orthographe grammaticale', 'إتقان الإملاء النحوي', 'CE6-FR-OBJ-07', 'Orthographe'),
(6, 18, 'Expressions idiomatiques', 'التعابير الاصطلاحية', 'CE6-FR-OBJ-08', 'Vocabulaire'),
(6, 19, 'Rédaction de différents types de textes', 'كتابة أنواع مختلفة من النصوص', 'CE6-FR-OBJ-09', 'Production écrite'),
(6, 20, 'Argumentation structurée', 'الحجاج المنظم', 'CE6-FR-OBJ-10', 'Production écrite');

-- Questions CE6 (objectifs 6-10)
INSERT INTO questions (objective_id, question_text, question_type, difficulty_level, difficulty_order, correct_answer, option_a, option_b, option_c, option_d, explanation, points) VALUES
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-06'), 'Dans un texte informatif, l''auteur cherche à :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'C', 'raconter', 'décrire', 'informer', 'convaincre', 'Texte informatif = donner des infos', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-07'), 'Accorde : "Elle s''est (laver) les mains"', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'lavé', 'lavée', 'lavés', 'lavées', 'Lavé (COD après)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-08'), '"Poser un lapin" signifie :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'B', 'adopter un lapin', 'ne pas venir au rendez-vous', 'jouer avec un lapin', 'cuisiner un lapin', 'Expression idiomatique', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-09'), 'Quel type de texte raconte des événements réels ?', 'MULTIPLE_CHOICE', 'FACILE', 1, 'D', 'fiction', 'poésie', 'conte', 'récit historique', 'Récit historique = réel', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-10'), 'Dans une argumentation, la thèse est :', 'MULTIPLE_CHOICE', 'FACILE', 1, 'A', 'l''idée défendue', 'un exemple', 'une objection', 'la conclusion', 'Thèse = idée principale', 1.0),
-- Moyenne et Difficile
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-06'), 'Quel est l''objectif d''un texte publicitaire ?', 'SHORT_ANSWER', 'MOYENNE', 2, 'vendre', 'Persuader d''acheter', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-07'), 'Accorde : "Les fleurs qu''il a (offrir) sont belles"', 'SHORT_ANSWER', 'MOYENNE', 2, 'offertes', 'Offertes (COD avant)', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-08'), 'Que signifie "avoir le cafard" ?', 'SHORT_ANSWER', 'MOYENNE', 2, 'être triste', 'Être déprimé/triste', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-09'), 'Écris un texte descriptif sur ta ville (5 phrases)', 'SHORT_ANSWER', 'MOYENNE', 2, 'Ma ville est grande...', 'Production descriptive', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-10'), 'Donne 3 arguments pour défendre : "Internet est utile"', 'SHORT_ANSWER', 'MOYENNE', 2, '1.Information 2.Communication 3.Apprentissage', 'Trois arguments valides', 1.0),
-- Difficile
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-06'), 'Analyse le point de vue narratif de ce texte et justifie', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Point de vue externe car...', 'Analyse complète', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-07'), 'Justifie l''accord : "Les lettres qu''elle a reçues"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Reçues car COD avant', 'Explication de l''accord', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-08'), 'Explique l''expression : "Il pleut des cordes"', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Il pleut très fort', 'Expression = pluie intense', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-09'), 'Rédige une lettre formelle de demande (6-8 phrases)', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Madame, Monsieur, Je vous écris pour...', 'Lettre formelle structurée', 1.0),
((SELECT id FROM objectives WHERE code = 'CE6-FR-OBJ-10'), 'Rédige un texte argumentatif avec introduction, arguments et conclusion sur un sujet de ton choix', 'SHORT_ANSWER', 'DIFFICILE', 3, 'Introduction... Arguments... Conclusion', 'Texte structuré complet', 1.0);


COMMIT;

DO $$
BEGIN
  RAISE NOTICE '✅ Import terminé : Français CE5 et CE6 (60 questions)';
  RAISE NOTICE '🎉 TOTAL FRANÇAIS CE1-CE6 : 180 questions COMPLÈTES !';
  RAISE NOTICE '📚 Prochaine étape : Créer les questions d''Arabe';
END $$;

