-- =====================================================
-- VÉRIFICATION RAPIDE - DURÉES RÉELLES DES TESTS
-- =====================================================
-- Ce script affiche un rapport complet de l'état actuel
-- =====================================================

\c tarl_assessments;

\echo ''
\echo '╔═══════════════════════════════════════════════════════╗'
\echo '║   VÉRIFICATION RAPIDE - DURÉES RÉELLES DES TESTS     ║'
\echo '╚═══════════════════════════════════════════════════════╝'
\echo ''

-- =====================================================
-- 1. DURÉES PAR NIVEAU
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '1. DURÉES PAR NIVEAU (Attendues vs Réelles)'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    level AS "Niveau",
    COUNT(DISTINCT subject) AS "Matières",
    MAX(duration_minutes) AS "Durée (min)",
    CASE level
        WHEN 'CE1' THEN 45
        WHEN 'CE2' THEN 50
        WHEN 'CE3' THEN 55
        WHEN 'CE4' THEN 60
        WHEN 'CE5' THEN 65
        WHEN 'CE6' THEN 70
    END AS "Attendue",
    CASE 
        WHEN MAX(duration_minutes) = CASE level
            WHEN 'CE1' THEN 45
            WHEN 'CE2' THEN 50
            WHEN 'CE3' THEN 55
            WHEN 'CE4' THEN 60
            WHEN 'CE5' THEN 65
            WHEN 'CE6' THEN 70
        END THEN '✅ OK'
        ELSE '❌ ERREUR'
    END AS "Statut"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
  AND is_active = true
GROUP BY level
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;

\echo ''

-- =====================================================
-- 2. DÉTAIL PAR MATIÈRE
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '2. DÉTAIL PAR MATIÈRE'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    level AS "Niveau",
    subject AS "Matière",
    duration_minutes AS "Durée (min)",
    ROUND(duration_minutes::DECIMAL / 30, 2) AS "Min/Q",
    CASE 
        WHEN is_active THEN '✅'
        ELSE '❌'
    END AS "Actif"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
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

\echo ''

-- =====================================================
-- 3. STATISTIQUES GLOBALES
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '3. STATISTIQUES GLOBALES'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    COUNT(*) AS "Total tests",
    COUNT(CASE WHEN is_active THEN 1 END) AS "Tests actifs",
    COUNT(DISTINCT level) AS "Niveaux",
    COUNT(DISTINCT subject) AS "Matières",
    MIN(duration_minutes) AS "Durée min",
    MAX(duration_minutes) AS "Durée max",
    ROUND(AVG(duration_minutes), 0) AS "Durée moyenne"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

\echo ''

-- =====================================================
-- 4. VÉRIFICATION DES OBJECTIFS
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '4. OBJECTIFS PAR TEST'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    pt.level AS "Niveau",
    pt.subject AS "Matière",
    COUNT(DISTINCT o.id) AS "Objectifs",
    pt.duration_minutes AS "Durée",
    CASE 
        WHEN COUNT(DISTINCT o.id) = 10 THEN '✅ OK'
        WHEN COUNT(DISTINCT o.id) = 0 THEN '⚠️  Aucun'
        ELSE '⚠️  ' || COUNT(DISTINCT o.id) || '/10'
    END AS "Statut"
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
WHERE pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
  AND pt.is_active = true
GROUP BY pt.level, pt.subject, pt.duration_minutes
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

\echo ''

-- =====================================================
-- 5. VÉRIFICATION DES QUESTIONS
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '5. QUESTIONS PAR TEST'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    pt.level AS "Niveau",
    pt.subject AS "Matière",
    COUNT(q.id) AS "Questions",
    pt.duration_minutes AS "Durée",
    ROUND(pt.duration_minutes::DECIMAL / NULLIF(COUNT(q.id), 0), 2) AS "Min/Q",
    CASE 
        WHEN COUNT(q.id) = 30 THEN '✅ OK'
        WHEN COUNT(q.id) = 0 THEN '⚠️  Aucune'
        ELSE '⚠️  ' || COUNT(q.id) || '/30'
    END AS "Statut"
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id AND q.is_active = true
WHERE pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
  AND pt.is_active = true
GROUP BY pt.level, pt.subject, pt.duration_minutes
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

\echo ''

-- =====================================================
-- 6. COHÉRENCE DES DURÉES
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '6. COHÉRENCE DES DURÉES (Par Niveau)'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    level AS "Niveau",
    MIN(duration_minutes) AS "Min",
    MAX(duration_minutes) AS "Max",
    CASE 
        WHEN MIN(duration_minutes) = MAX(duration_minutes) THEN '✅ Cohérent'
        ELSE '❌ Incohérent'
    END AS "Statut",
    STRING_AGG(DISTINCT duration_minutes::TEXT, ', ') AS "Valeurs"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
GROUP BY level
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;

\echo ''

-- =====================================================
-- 7. TESTS PROBLÉMATIQUES
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '7. TESTS AVEC PROBLÈMES (Si existants)'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

-- Tests avec durée incorrecte
WITH expected_durations AS (
    SELECT 'CE1' as level, 45 as expected_duration
    UNION ALL SELECT 'CE2', 50
    UNION ALL SELECT 'CE3', 55
    UNION ALL SELECT 'CE4', 60
    UNION ALL SELECT 'CE5', 65
    UNION ALL SELECT 'CE6', 70
)
SELECT 
    pt.level AS "Niveau",
    pt.subject AS "Matière",
    pt.duration_minutes AS "Durée actuelle",
    ed.expected_duration AS "Durée attendue",
    '❌ Durée incorrecte' AS "Problème"
FROM placement_tests pt
JOIN expected_durations ed ON pt.level = ed.level
WHERE pt.duration_minutes != ed.expected_duration
  AND pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
UNION ALL
-- Tests inactifs
SELECT 
    level,
    subject,
    duration_minutes,
    NULL,
    '⚠️  Test inactif'
FROM placement_tests
WHERE is_active = false
  AND level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

\echo ''
\echo 'Note : Si aucun résultat, cela signifie qu''aucun problème n''a été détecté !'
\echo ''

-- =====================================================
-- 8. RÉSUMÉ FINAL
-- =====================================================

\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '8. RÉSUMÉ FINAL'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

DO $$
DECLARE
    tests_ok INTEGER;
    tests_total INTEGER;
    tests_problems INTEGER;
BEGIN
    -- Compter les tests avec les bonnes durées
    WITH expected_durations AS (
        SELECT 'CE1' as level, 45 as expected_duration
        UNION ALL SELECT 'CE2', 50
        UNION ALL SELECT 'CE3', 55
        UNION ALL SELECT 'CE4', 60
        UNION ALL SELECT 'CE5', 65
        UNION ALL SELECT 'CE6', 70
    )
    SELECT 
        COUNT(*) FILTER (WHERE pt.duration_minutes = ed.expected_duration AND pt.is_active),
        COUNT(*),
        COUNT(*) FILTER (WHERE pt.duration_minutes != ed.expected_duration OR NOT pt.is_active)
    INTO tests_ok, tests_total, tests_problems
    FROM placement_tests pt
    JOIN expected_durations ed ON pt.level = ed.level
    WHERE pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');
    
    RAISE NOTICE '';
    RAISE NOTICE '┌──────────────────────────────────────────┐';
    RAISE NOTICE '│          RÉSUMÉ DE LA VÉRIFICATION       │';
    RAISE NOTICE '├──────────────────────────────────────────┤';
    RAISE NOTICE '│ Tests configurés correctement : % / %  │', LPAD(tests_ok::TEXT, 2), tests_total;
    
    IF tests_problems = 0 THEN
        RAISE NOTICE '│ Tests avec problèmes : %            │', LPAD(tests_problems::TEXT, 2);
        RAISE NOTICE '│                                          │';
        RAISE NOTICE '│ ✅ TOUTES LES VÉRIFICATIONS RÉUSSIES !   │';
    ELSE
        RAISE NOTICE '│ Tests avec problèmes : %            │', LPAD(tests_problems::TEXT, 2);
        RAISE NOTICE '│                                          │';
        RAISE NOTICE '│ ⚠️  ATTENTION : Problèmes détectés !     │';
        RAISE NOTICE '│    Voir la section 7 ci-dessus           │';
    END IF;
    
    RAISE NOTICE '└──────────────────────────────────────────┘';
    RAISE NOTICE '';
END $$;

\echo ''
\echo '╔═══════════════════════════════════════════════════════╗'
\echo '║        FIN DE LA VÉRIFICATION RAPIDE                 ║'
\echo '╚═══════════════════════════════════════════════════════╝'
\echo ''

-- =====================================================
-- ACTIONS RECOMMANDÉES
-- =====================================================

\echo 'ACTIONS RECOMMANDÉES :'
\echo ''
\echo '✅ Si tout est OK :'
\echo '   → Aucune action nécessaire'
\echo '   → La configuration est correcte'
\echo ''
\echo '❌ Si des problèmes sont détectés :'
\echo '   → Exécuter : psql -U postgres -d tarl_assessments -f UPDATE_DUREES_REELLES_TESTS.sql'
\echo '   → Ou consulter : database/GUIDE_INSTALLATION_DUREES_REELLES.md'
\echo ''

