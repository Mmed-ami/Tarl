-- ============================================================================
-- IMPORT DES QUESTIONS CE6 - VERSION V2
-- Adapté à la nouvelle structure TARL_ASSESSMENTS V2
-- ============================================================================
-- Tables utilisées : placement_tests, objectives, questions
-- Logique : 10 objectifs × 3 questions (facile, moyenne, difficile) = 30 questions
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  IMPORT DES QUESTIONS CE6 - NOUVELLE STRUCTURE V2           ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 1 : CRÉER LES TESTS CE6 (SI PAS DÉJÀ CRÉÉS)
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '📝 ÉTAPE 1/4 : Création des tests CE6...';
END $$;

-- Test Mathématiques CE6
INSERT INTO placement_tests (level, subject, test_name, description, duration_minutes, passing_score, is_active)
VALUES (
    'CE6',
    'maths',
    'Test de Positionnement CE6 - Mathématiques',
    'Évaluation complète des compétences mathématiques niveau CE6. 10 objectifs d''apprentissage, 30 questions adaptées au programme marocain.',
    45,
    70.0,
    true
) ON CONFLICT (level, subject) DO UPDATE SET
    test_name = EXCLUDED.test_name,
    description = EXCLUDED.description,
    duration_minutes = EXCLUDED.duration_minutes,
    passing_score = EXCLUDED.passing_score;

-- Test Arabe CE6
INSERT INTO placement_tests (level, subject, test_name, description, duration_minutes, passing_score, is_active)
VALUES (
    'CE6',
    'arabe',
    'Test de Positionnement CE6 - اللغة العربية',
    'تقييم شامل لمهارات اللغة العربية للمستوى السادس - Évaluation complète des compétences en langue arabe niveau CE6.',
    45,
    70.0,
    true
) ON CONFLICT (level, subject) DO UPDATE SET
    test_name = EXCLUDED.test_name,
    description = EXCLUDED.description;

-- Test Français CE6
INSERT INTO placement_tests (level, subject, test_name, description, duration_minutes, passing_score, is_active)
VALUES (
    'CE6',
    'francais',
    'Test de Positionnement CE6 - Français',
    'Évaluation complète des compétences en langue française niveau CE6. 10 objectifs d''apprentissage, 30 questions.',
    45,
    70.0,
    true
) ON CONFLICT (level, subject) DO UPDATE SET
    test_name = EXCLUDED.test_name,
    description = EXCLUDED.description;

DO $$
DECLARE
    tests_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO tests_count FROM placement_tests WHERE level = 'CE6';
    RAISE NOTICE '✅ % tests CE6 créés/mis à jour', tests_count;
END $$;

-- ============================================================================
-- ÉTAPE 2 : CRÉER LES 10 OBJECTIFS PAR TEST (30 objectifs total)
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '📚 ÉTAPE 2/4 : Création des objectifs d''apprentissage...';
END $$;

-- ============================================================================
-- MATHÉMATIQUES CE6 - 10 OBJECTIFS
-- ============================================================================

DO $$
DECLARE
    test_id_maths BIGINT;
BEGIN
    -- Récupérer l'ID du test Maths CE6
    SELECT id INTO test_id_maths FROM placement_tests WHERE level = 'CE6' AND subject = 'maths';
    
    IF test_id_maths IS NULL THEN
        RAISE EXCEPTION 'Test Maths CE6 non trouvé';
    END IF;
    
    -- Supprimer les anciens objectifs si présents
    DELETE FROM objectives WHERE placement_test_id = test_id_maths;
    
    -- Créer les 10 objectifs
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain) VALUES
    (test_id_maths, 1, 'Numération et grands nombres', 'الأعداد الكبيرة', 'Lire, écrire et comparer les nombres jusqu''à 999 999', 'CE6-MATH-OBJ-01', 'Numération'),
    (test_id_maths, 2, 'Addition et soustraction', 'الجمع والطرح', 'Effectuer des additions et soustractions avec retenue', 'CE6-MATH-OBJ-02', 'Calcul'),
    (test_id_maths, 3, 'Multiplication', 'الضرب', 'Maîtriser les tables de multiplication et multiplications complexes', 'CE6-MATH-OBJ-03', 'Calcul'),
    (test_id_maths, 4, 'Division', 'القسمة', 'Effectuer des divisions avec et sans reste', 'CE6-MATH-OBJ-04', 'Calcul'),
    (test_id_maths, 5, 'Fractions', 'الكسور', 'Comprendre et manipuler les fractions simples', 'CE6-MATH-OBJ-05', 'Numération'),
    (test_id_maths, 6, 'Nombres décimaux', 'الأعداد العشرية', 'Lire, écrire et comparer les nombres décimaux', 'CE6-MATH-OBJ-06', 'Numération'),
    (test_id_maths, 7, 'Mesures', 'القياسات', 'Convertir et calculer avec les unités de mesure', 'CE6-MATH-OBJ-07', 'Grandeurs et mesures'),
    (test_id_maths, 8, 'Géométrie', 'الهندسة', 'Identifier et décrire les figures géométriques', 'CE6-MATH-OBJ-08', 'Géométrie'),
    (test_id_maths, 9, 'Périmètre et aire', 'المحيط والمساحة', 'Calculer le périmètre et l''aire de figures simples', 'CE6-MATH-OBJ-09', 'Géométrie'),
    (test_id_maths, 10, 'Résolution de problèmes', 'حل المسائل', 'Résoudre des problèmes à plusieurs étapes', 'CE6-MATH-OBJ-10', 'Problèmes');
    
    RAISE NOTICE '✅ 10 objectifs Mathématiques CE6 créés';
END $$;

-- ============================================================================
-- ARABE CE6 - 10 OBJECTIFS
-- ============================================================================

DO $$
DECLARE
    test_id_arabe BIGINT;
BEGIN
    SELECT id INTO test_id_arabe FROM placement_tests WHERE level = 'CE6' AND subject = 'arabe';
    
    IF test_id_arabe IS NULL THEN
        RAISE EXCEPTION 'Test Arabe CE6 non trouvé';
    END IF;
    
    DELETE FROM objectives WHERE placement_test_id = test_id_arabe;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain) VALUES
    (test_id_arabe, 1, 'Lecture fluide', 'القراءة الطلقة', 'Lire un texte arabe avec fluidité et expression', 'CE6-ARAB-OBJ-01', 'Lecture'),
    (test_id_arabe, 2, 'Compréhension de texte', 'فهم النص', 'Comprendre et analyser un texte littéraire', 'CE6-ARAB-OBJ-02', 'Compréhension'),
    (test_id_arabe, 3, 'Grammaire - الإعراب', 'الإعراب', 'Analyse grammaticale des phrases', 'CE6-ARAB-OBJ-03', 'Grammaire'),
    (test_id_arabe, 4, 'Conjugaison - الأفعال', 'تصريف الأفعال', 'Conjuguer les verbes arabes aux différents temps', 'CE6-ARAB-OBJ-04', 'Conjugaison'),
    (test_id_arabe, 5, 'Vocabulaire', 'المفردات', 'Enrichir le vocabulaire et comprendre le sens contextuel', 'CE6-ARAB-OBJ-05', 'Vocabulaire'),
    (test_id_arabe, 6, 'Orthographe - الإملاء', 'الإملاء والهمزة', 'Maîtriser les règles d''orthographe et la Hamza', 'CE6-ARAB-OBJ-06', 'Orthographe'),
    (test_id_arabe, 7, 'Expression écrite', 'التعبير الكتابي', 'Rédiger des textes structurés en arabe', 'CE6-ARAB-OBJ-07', 'Expression'),
    (test_id_arabe, 8, 'Poésie et rhétorique', 'الشعر والبلاغة', 'Comprendre et analyser la poésie arabe', 'CE6-ARAB-OBJ-08', 'Littérature'),
    (test_id_arabe, 9, 'Textes religieux', 'النصوص الدينية', 'Comprendre les textes du Coran et Hadith', 'CE6-ARAB-OBJ-09', 'Culture'),
    (test_id_arabe, 10, 'Culture arabe', 'الثقافة العربية', 'Connaître la culture et l''histoire arabes', 'CE6-ARAB-OBJ-10', 'Culture');
    
    RAISE NOTICE '✅ 10 objectifs Arabe CE6 créés';
END $$;

-- ============================================================================
-- FRANÇAIS CE6 - 10 OBJECTIFS
-- ============================================================================

DO $$
DECLARE
    test_id_francais BIGINT;
BEGIN
    SELECT id INTO test_id_francais FROM placement_tests WHERE level = 'CE6' AND subject = 'francais';
    
    IF test_id_francais IS NULL THEN
        RAISE EXCEPTION 'Test Français CE6 non trouvé';
    END IF;
    
    DELETE FROM objectives WHERE placement_test_id = test_id_francais;
    
    INSERT INTO objectives (placement_test_id, objective_number, title, description, code, competency_domain) VALUES
    (test_id_francais, 1, 'Lecture et compréhension', 'Lire et comprendre un texte littéraire', 'CE6-FRAN-OBJ-01', 'Lecture'),
    (test_id_francais, 2, 'Grammaire - Nature des mots', 'Identifier la nature des mots (nom, verbe, adjectif, etc.)', 'CE6-FRAN-OBJ-02', 'Grammaire'),
    (test_id_francais, 3, 'Grammaire - Fonction des mots', 'Identifier les fonctions (sujet, COD, COI, etc.)', 'CE6-FRAN-OBJ-03', 'Grammaire'),
    (test_id_francais, 4, 'Conjugaison', 'Conjuguer les verbes aux temps usuels', 'CE6-FRAN-OBJ-04', 'Conjugaison'),
    (test_id_francais, 5, 'Orthographe lexicale', 'Écrire correctement les mots courants', 'CE6-FRAN-OBJ-05', 'Orthographe'),
    (test_id_francais, 6, 'Orthographe grammaticale', 'Appliquer les accords (sujet-verbe, nom-adjectif)', 'CE6-FRAN-OBJ-06', 'Orthographe'),
    (test_id_francais, 7, 'Vocabulaire', 'Enrichir le vocabulaire et comprendre le sens', 'CE6-FRAN-OBJ-07', 'Vocabulaire'),
    (test_id_francais, 8, 'Expression écrite', 'Rédiger des textes structurés et cohérents', 'CE6-FRAN-OBJ-08', 'Expression'),
    (test_id_francais, 9, 'Analyse littéraire', 'Analyser et interpréter un texte', 'CE6-FRAN-OBJ-09', 'Littérature'),
    (test_id_francais, 10, 'Poésie et figures de style', 'Identifier les figures de style et analyser la poésie', 'CE6-FRAN-OBJ-10', 'Littérature');
    
    RAISE NOTICE '✅ 10 objectifs Français CE6 créés';
END $$;

DO $$
DECLARE
    total_objectives INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_objectives FROM objectives WHERE placement_test_id IN (
        SELECT id FROM placement_tests WHERE level = 'CE6'
    );
    RAISE NOTICE '';
    RAISE NOTICE '✅ TOTAL : % objectifs créés pour CE6', total_objectives;
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 3 : MESSAGE D'INFORMATION
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '';
    RAISE NOTICE '📊 STRUCTURE CRÉÉE :';
    RAISE NOTICE '   • 3 tests CE6 (maths, arabe, français)';
    RAISE NOTICE '   • 30 objectifs (10 par test)';
    RAISE NOTICE '';
    RAISE NOTICE '⏳ PROCHAINE ÉTAPE :';
    RAISE NOTICE '   Import des 90 questions (30 par test)';
    RAISE NOTICE '';
    RAISE NOTICE '💡 POUR IMPORTER LES QUESTIONS :';
    RAISE NOTICE '   Vous devez me fournir les questions pour chaque objectif';
    RAISE NOTICE '   Format : 3 questions par objectif (facile, moyenne, difficile)';
    RAISE NOTICE '';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

