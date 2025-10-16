-- =====================================================
-- TOTAL RAPIDE DES ÉLÈVES CE6
-- =====================================================

\echo ''
\echo '========================================='
\echo '   ÉLÈVES INSCRITS EN CE6'
\echo '========================================='
\echo ''

-- Total général
\echo '📊 TOTAL DES ÉLÈVES CE6 :'
SELECT 
    '✅ ' || COUNT(*) || ' élèves inscrits' AS "Résultat"
FROM students
WHERE class_level = 'CE6';

\echo ''
\echo '📈 RÉPARTITION PAR STATUT :'
SELECT 
    status AS "Statut",
    COUNT(*) AS "Nombre"
FROM students
WHERE class_level = 'CE6'
GROUP BY status
ORDER BY COUNT(*) DESC;

\echo ''
\echo '👥 RÉPARTITION PAR GENRE (estimation) :'
SELECT 
    CASE 
        WHEN LOWER(first_name) LIKE '%a' OR LOWER(first_name) LIKE '%e' THEN '👧 Féminin'
        ELSE '👦 Masculin'
    END AS "Genre",
    COUNT(*) AS "Nombre",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students WHERE class_level = 'CE6'), 1) || '%' AS "Pourcentage"
FROM students
WHERE class_level = 'CE6'
GROUP BY CASE 
    WHEN LOWER(first_name) LIKE '%a' OR LOWER(first_name) LIKE '%e' THEN '👧 Féminin'
    ELSE '👦 Masculin'
END
ORDER BY COUNT(*) DESC;

\echo ''
\echo '========================================='
\echo '✅ Rapport généré avec succès !'
\echo '========================================='
\echo ''

