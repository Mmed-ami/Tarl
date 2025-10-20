-- ============================================================================
-- INITIALISATION DES PARCOURS D'APPRENTISSAGE POUR CE6
-- 3 parcours différenciés par matière (maths, arabe, français)
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '📚 INITIALISATION DES PARCOURS D''APPRENTISSAGE CE6...';
END $$;

-- ============================================================================
-- PARCOURS MATHÉMATIQUES CE6
-- ============================================================================

-- Parcours 1 : Renforcement des bases
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'maths',
    1,
    'Renforcement des bases mathématiques',
    'Parcours destiné aux élèves nécessitant une consolidation des compétences fondamentales en mathématiques. Accent sur la manipulation concrète et la compréhension des concepts de base.',
    ARRAY[
        'Révision de la numération jusqu''à 1000',
        'Maîtrise des opérations simples (addition, soustraction)',
        'Introduction aux multiplications élémentaires',
        'Compréhension des formes géométriques de base',
        'Résolution de problèmes simples du quotidien'
    ],
    ARRAY[
        'Exercices de manipulation (jetons, abaques)',
        'Jeux mathématiques interactifs',
        'Problèmes concrets liés à la vie quotidienne',
        'Ateliers de calcul mental progressif',
        'Vidéos pédagogiques de révision'
    ],
    8
);

-- Parcours 2 : Consolidation intermédiaire
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'maths',
    2,
    'Consolidation des compétences mathématiques',
    'Parcours pour les élèves ayant un niveau intermédiaire. Équilibre entre révision et approfondissement des notions du programme CE6.',
    ARRAY[
        'Maîtrise de la numération jusqu''à 10 000',
        'Opérations avec retenue (addition, soustraction)',
        'Tables de multiplication complètes',
        'Introduction aux fractions simples',
        'Résolution de problèmes à plusieurs étapes',
        'Géométrie : périmètre et aire'
    ],
    ARRAY[
        'Exercices différenciés par niveau de difficulté',
        'Projets mathématiques concrets',
        'Défis mathématiques hebdomadaires',
        'Travail en binômes sur les problèmes',
        'Applications numériques éducatives'
    ],
    6
);

-- Parcours 3 : Maîtrise et enrichissement
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'maths',
    3,
    'Maîtrise et enrichissement mathématique',
    'Parcours pour les élèves avancés visant l''excellence et l''approfondissement. Développement de la pensée mathématique et résolution de problèmes complexes.',
    ARRAY[
        'Maîtrise complète des quatre opérations',
        'Fractions : comparaison, addition, soustraction',
        'Nombres décimaux et pourcentages',
        'Problèmes complexes multi-étapes',
        'Géométrie avancée : volumes et transformations',
        'Introduction à l''algèbre simple'
    ],
    ARRAY[
        'Défis mathématiques avancés',
        'Projets de recherche mathématique',
        'Olympiades mathématiques',
        'Mentorat des élèves en difficulté',
        'Activités d''enrichissement et de découverte'
    ],
    4
);

DO $$
BEGIN
    RAISE NOTICE '✅ 3 parcours mathématiques CE6 créés';
END $$;

-- ============================================================================
-- PARCOURS ARABE CE6
-- ============================================================================

-- Parcours 1 : Renforcement des bases
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'arabe',
    1,
    'تعزيز الأساسيات - Renforcement des bases en arabe',
    'Parcours de consolidation des compétences fondamentales en langue arabe : lecture, écriture et compréhension de base.',
    ARRAY[
        'Maîtrise de l''alphabet arabe et ses formes',
        'Lecture fluide des voyelles courtes et longues',
        'Écriture correcte des lettres et mots simples',
        'Compréhension de textes courts et simples',
        'Vocabulaire de base du quotidien'
    ],
    ARRAY[
        'Exercices de calligraphie arabe',
        'Lecture guidée de textes adaptés',
        'Jeux de vocabulaire interactifs',
        'Dictées progressives',
        'Récitation et mémorisation de textes courts'
    ],
    8
);

-- Parcours 2 : Consolidation intermédiaire
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'arabe',
    2,
    'التوطيد المتوسط - Consolidation intermédiaire en arabe',
    'Parcours d''approfondissement des compétences en langue arabe avec introduction à la grammaire et à l''expression écrite.',
    ARRAY[
        'Lecture fluide et expressive',
        'Compréhension de textes variés',
        'Grammaire de base (nom, verbe, phrase nominale)',
        'Expression écrite guidée',
        'Vocabulaire thématique enrichi',
        'Conjugaison des verbes courants'
    ],
    ARRAY[
        'Ateliers de lecture à voix haute',
        'Production de textes courts',
        'Exercices de grammaire contextualisés',
        'Débats et discussions en arabe',
        'Projets d''écriture créative'
    ],
    6
);

-- Parcours 3 : Maîtrise et enrichissement
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'arabe',
    3,
    'الإتقان والإثراء - Maîtrise et enrichissement en arabe',
    'Parcours d''excellence pour les élèves avancés : maîtrise linguistique, analyse littéraire et expression raffinée.',
    ARRAY[
        'Analyse de textes littéraires',
        'Grammaire avancée et syntaxe',
        'Expression écrite riche et structurée',
        'Rhétorique et argumentation',
        'Culture et littérature arabes',
        'Production de textes variés (récit, description, argumentation)'
    ],
    ARRAY[
        'Lecture d''œuvres littéraires adaptées',
        'Concours de poésie et d''éloquence',
        'Rédaction de textes créatifs',
        'Débats argumentatifs',
        'Projets culturels et littéraires'
    ],
    4
);

DO $$
BEGIN
    RAISE NOTICE '✅ 3 parcours arabe CE6 créés';
END $$;

-- ============================================================================
-- PARCOURS FRANÇAIS CE6
-- ============================================================================

-- Parcours 1 : Renforcement des bases
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'francais',
    1,
    'Renforcement des bases en français',
    'Parcours de consolidation des compétences fondamentales en langue française : lecture, écriture et orthographe de base.',
    ARRAY[
        'Maîtrise de l''alphabet et des sons',
        'Lecture fluide de mots et phrases simples',
        'Écriture correcte des mots courants',
        'Orthographe de base (accords simples)',
        'Compréhension de textes courts',
        'Vocabulaire du quotidien'
    ],
    ARRAY[
        'Exercices de phonétique',
        'Lecture guidée progressive',
        'Dictées de mots et phrases simples',
        'Jeux de vocabulaire',
        'Production de phrases simples'
    ],
    8
);

-- Parcours 2 : Consolidation intermédiaire
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'francais',
    2,
    'Consolidation des compétences en français',
    'Parcours d''approfondissement avec introduction à la grammaire et à l''expression écrite structurée.',
    ARRAY[
        'Lecture fluide et expressive',
        'Compréhension fine de textes variés',
        'Grammaire : classes de mots, accords',
        'Conjugaison des temps usuels',
        'Expression écrite cohérente',
        'Vocabulaire thématique enrichi'
    ],
    ARRAY[
        'Ateliers de lecture à voix haute',
        'Production de textes guidés',
        'Exercices de grammaire et conjugaison',
        'Dictées préparées',
        'Projets d''écriture créative'
    ],
    6
);

-- Parcours 3 : Maîtrise et enrichissement
INSERT INTO learning_paths (level, subject, path_number, path_name, path_description, objectives, recommended_activities, expected_duration_weeks)
VALUES (
    'CE6',
    'francais',
    3,
    'Maîtrise et enrichissement en français',
    'Parcours d''excellence visant la maîtrise linguistique complète et l''expression raffinée.',
    ARRAY[
        'Analyse littéraire de textes',
        'Grammaire avancée et syntaxe',
        'Conjugaison complète (tous temps)',
        'Expression écrite riche et variée',
        'Argumentation et rhétorique',
        'Culture littéraire française et francophone'
    ],
    ARRAY[
        'Lecture d''œuvres littéraires',
        'Concours d''écriture et d''éloquence',
        'Rédaction de textes complexes',
        'Débats et exposés',
        'Projets culturels et artistiques'
    ],
    4
);

DO $$
BEGIN
    RAISE NOTICE '✅ 3 parcours français CE6 créés';
END $$;

-- ============================================================================
-- VÉRIFICATION
-- ============================================================================

DO $$
DECLARE
    total_paths INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_paths FROM learning_paths WHERE level = 'CE6';
    
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ INITIALISATION TERMINÉE AVEC SUCCÈS !';
    RAISE NOTICE '';
    RAISE NOTICE '📊 TOTAL : % parcours d''apprentissage créés pour CE6', total_paths;
    RAISE NOTICE '';
    RAISE NOTICE '📚 RÉPARTITION PAR MATIÈRE :';
    RAISE NOTICE '   • Mathématiques : 3 parcours';
    RAISE NOTICE '   • Arabe : 3 parcours';
    RAISE NOTICE '   • Français : 3 parcours';
    RAISE NOTICE '';
    RAISE NOTICE '🎯 PARCOURS DIFFÉRENCIÉS :';
    RAISE NOTICE '   1️⃣  Renforcement des bases (8 semaines)';
    RAISE NOTICE '   2️⃣  Consolidation intermédiaire (6 semaines)';
    RAISE NOTICE '   3️⃣  Maîtrise et enrichissement (4 semaines)';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

