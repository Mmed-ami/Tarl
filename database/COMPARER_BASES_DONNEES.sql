-- ============================================================================
-- Script SQL de comparaison détaillée entre LOCAL et DOCKER
-- Base de données: tarl_assessments
-- ============================================================================

-- À exécuter sur chaque base de données séparément pour comparer les résultats

\c tarl_assessments;

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📊 ANALYSE DE LA BASE DE DONNÉES tarl_assessments'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

-- ============================================================================
-- 1. LISTE DES TABLES
-- ============================================================================
\echo ''
\echo '1️⃣  LISTE DES TABLES'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    table_name,
    (SELECT COUNT(*) 
     FROM information_schema.columns 
     WHERE table_schema = 'public' AND table_name = t.table_name) as nb_colonnes
FROM information_schema.tables t
WHERE table_schema = 'public' 
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- ============================================================================
-- 2. NOMBRE D'ENREGISTREMENTS PAR TABLE
-- ============================================================================
\echo ''
\echo '2️⃣  NOMBRE D''ENREGISTREMENTS PAR TABLE'
\echo '────────────────────────────────────────────────────────────'

DO $$
DECLARE
    r RECORD;
    count_result INTEGER;
BEGIN
    FOR r IN 
        SELECT table_name 
        FROM information_schema.tables 
        WHERE table_schema = 'public' 
          AND table_type = 'BASE TABLE'
        ORDER BY table_name
    LOOP
        EXECUTE format('SELECT COUNT(*) FROM %I', r.table_name) INTO count_result;
        RAISE NOTICE '  • % : % enregistrements', RPAD(r.table_name, 35), count_result;
    END LOOP;
END $$;

-- ============================================================================
-- 3. DÉTAILS DES TESTS DE POSITIONNEMENT (placement_tests)
-- ============================================================================
\echo ''
\echo '3️⃣  DÉTAILS DES TESTS DE POSITIONNEMENT'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    id,
    level,
    subject,
    test_name,
    is_active,
    duration_minutes,
    passing_score,
    created_at
FROM placement_tests
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject;

-- ============================================================================
-- 4. STATISTIQUES DES OBJECTIFS PAR TEST
-- ============================================================================
\echo ''
\echo '4️⃣  STATISTIQUES DES OBJECTIFS PAR TEST'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    pt.level,
    pt.subject,
    pt.test_name,
    COUNT(o.id) as nb_objectifs
FROM placement_tests pt
LEFT JOIN objectives o ON pt.id = o.placement_test_id
GROUP BY pt.id, pt.level, pt.subject, pt.test_name
ORDER BY 
    CASE pt.level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    pt.subject;

-- ============================================================================
-- 5. STATISTIQUES DES QUESTIONS PAR TEST
-- ============================================================================
\echo ''
\echo '5️⃣  STATISTIQUES DES QUESTIONS PAR TEST'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    pt.level,
    pt.subject,
    COUNT(q.id) as total_questions,
    COUNT(CASE WHEN q.difficulty_level = 'FACILE' THEN 1 END) as nb_faciles,
    COUNT(CASE WHEN q.difficulty_level = 'MOYENNE' THEN 1 END) as nb_moyennes,
    COUNT(CASE WHEN q.difficulty_level = 'DIFFICILE' THEN 1 END) as nb_difficiles,
    COUNT(CASE WHEN q.is_active = TRUE THEN 1 END) as nb_actives
FROM placement_tests pt
LEFT JOIN objectives o ON pt.id = o.placement_test_id
LEFT JOIN questions q ON o.id = q.objective_id
GROUP BY pt.id, pt.level, pt.subject
ORDER BY 
    CASE pt.level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    pt.subject;

-- ============================================================================
-- 6. STATISTIQUES DES SESSIONS DE TEST
-- ============================================================================
\echo ''
\echo '6️⃣  STATISTIQUES DES SESSIONS DE TEST'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    subject,
    level,
    COUNT(*) as nb_sessions,
    COUNT(CASE WHEN session_status = 'completed' THEN 1 END) as nb_completees,
    COUNT(CASE WHEN session_status = 'in_progress' THEN 1 END) as nb_en_cours,
    COUNT(CASE WHEN session_status = 'abandoned' THEN 1 END) as nb_abandonnees,
    COUNT(DISTINCT student_id) as nb_etudiants_uniques
FROM test_sessions
GROUP BY subject, level
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject;

-- ============================================================================
-- 7. STATISTIQUES DES RÉSULTATS
-- ============================================================================
\echo ''
\echo '7️⃣  STATISTIQUES DES RÉSULTATS PAR NIVEAU/MATIÈRE'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    level,
    subject,
    COUNT(*) as nb_resultats,
    ROUND(AVG(score_global)::numeric, 2) as score_moyen,
    ROUND(MIN(score_global)::numeric, 2) as score_min,
    ROUND(MAX(score_global)::numeric, 2) as score_max,
    COUNT(DISTINCT student_id) as nb_etudiants
FROM test_results
GROUP BY level, subject
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject;

-- ============================================================================
-- 8. STATISTIQUES DES PARCOURS D'APPRENTISSAGE
-- ============================================================================
\echo ''
\echo '8️⃣  STATISTIQUES DES PARCOURS D''APPRENTISSAGE'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    level,
    subject,
    path_number,
    path_name,
    is_active,
    expected_duration_weeks
FROM learning_paths
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject,
    path_number;

-- ============================================================================
-- 9. AFFECTATIONS DES ÉTUDIANTS AUX PARCOURS
-- ============================================================================
\echo ''
\echo '9️⃣  AFFECTATIONS DES ÉTUDIANTS AUX PARCOURS'
\echo '────────────────────────────────────────────────────────────'

SELECT 
    subject,
    level,
    path_number,
    COUNT(*) as nb_affectations,
    COUNT(CASE WHEN is_current = TRUE THEN 1 END) as nb_affectations_actuelles
FROM student_path_assignments
GROUP BY subject, level, path_number
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject,
    path_number;

-- ============================================================================
-- 10. VÉRIFICATION DE L'ANCIENNE TABLE assessments_tarl
-- ============================================================================
\echo ''
\echo '🔟  VÉRIFICATION DE L''ANCIENNE TABLE assessments_tarl'
\echo '────────────────────────────────────────────────────────────'

DO $$
BEGIN
    IF EXISTS (
        SELECT 1 
        FROM information_schema.tables 
        WHERE table_schema = 'public' 
          AND table_name = 'assessments_tarl'
    ) THEN
        RAISE NOTICE '⚠️  La table assessments_tarl existe encore dans cette base';
        RAISE NOTICE '   Il est recommandé de la supprimer après migration vers V2';
    ELSE
        RAISE NOTICE '✅ La table assessments_tarl n''existe pas (migration V2 effectuée)';
    END IF;
END $$;

-- ============================================================================
-- 11. RÉSUMÉ GLOBAL
-- ============================================================================
\echo ''
\echo '1️⃣1️⃣  RÉSUMÉ GLOBAL'
\echo '────────────────────────────────────────────────────────────'

DO $$
DECLARE
    nb_tests INTEGER;
    nb_objectifs INTEGER;
    nb_questions INTEGER;
    nb_sessions INTEGER;
    nb_resultats INTEGER;
    nb_parcours INTEGER;
    nb_affectations INTEGER;
BEGIN
    SELECT COUNT(*) INTO nb_tests FROM placement_tests;
    SELECT COUNT(*) INTO nb_objectifs FROM objectives;
    SELECT COUNT(*) INTO nb_questions FROM questions;
    SELECT COUNT(*) INTO nb_sessions FROM test_sessions;
    SELECT COUNT(*) INTO nb_resultats FROM test_results;
    SELECT COUNT(*) INTO nb_parcours FROM learning_paths;
    SELECT COUNT(*) INTO nb_affectations FROM student_path_assignments;
    
    RAISE NOTICE '';
    RAISE NOTICE '📊 RÉSUMÉ GLOBAL DE LA BASE tarl_assessments :';
    RAISE NOTICE '  • Tests de positionnement : %', nb_tests;
    RAISE NOTICE '  • Objectifs d''apprentissage : %', nb_objectifs;
    RAISE NOTICE '  • Questions : %', nb_questions;
    RAISE NOTICE '  • Sessions de test : %', nb_sessions;
    RAISE NOTICE '  • Résultats de test : %', nb_resultats;
    RAISE NOTICE '  • Parcours d''apprentissage : %', nb_parcours;
    RAISE NOTICE '  • Affectations aux parcours : %', nb_affectations;
    RAISE NOTICE '';
END $$;

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '✅ Analyse terminée !'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'

