-- =====================================================
-- VÉRIFICATION DES DURÉES DES TESTS TARL
-- =====================================================
-- Ce script affiche les durées actuelles pour tous les niveaux
-- =====================================================

\c tarl_assessments;

\echo ''
\echo '========================================='
\echo 'VÉRIFICATION DES DURÉES - TESTS TARL'
\echo '========================================='
\echo ''

-- Durées attendues :
\echo 'Durées attendues :'
\echo '  CE1, CE2, CE3, CE4 : 30 minutes'
\echo '  CE5, CE6          : 40 minutes'
\echo ''
\echo '-----------------------------------------'
\echo ''

-- Afficher les durées actuelles
SELECT 
    level AS "Niveau",
    subject AS "Matière",
    duration_minutes AS "Durée actuelle (min)",
    CASE 
        WHEN level IN ('CE1', 'CE2', 'CE3', 'CE4') AND duration_minutes = 30 THEN '✅ Correct'
        WHEN level IN ('CE5', 'CE6') AND duration_minutes = 40 THEN '✅ Correct'
        ELSE '❌ À corriger'
    END AS "Statut"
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
\echo '-----------------------------------------'
\echo ''

-- Statistiques
SELECT 
    COUNT(*) AS "Total tests",
    COUNT(CASE 
        WHEN (level IN ('CE1', 'CE2', 'CE3', 'CE4') AND duration_minutes = 30)
          OR (level IN ('CE5', 'CE6') AND duration_minutes = 40)
        THEN 1 
    END) AS "Tests conformes",
    COUNT(CASE 
        WHEN (level IN ('CE1', 'CE2', 'CE3', 'CE4') AND duration_minutes != 30)
          OR (level IN ('CE5', 'CE6') AND duration_minutes != 40)
        THEN 1 
    END) AS "Tests à corriger"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

\echo ''
\echo '========================================='
\echo 'FIN DE LA VÉRIFICATION'
\echo '========================================='
\echo ''

