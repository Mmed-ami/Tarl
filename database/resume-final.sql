-- Résumé final de la répartition CE6

\echo ''
\echo '========================================='
\echo '   RÉSUMÉ FINAL - ÉLÈVES CE6'
\echo '========================================='
\echo ''

SELECT 
    assigned_class AS "Classe",
    COUNT(*) AS "Nombre d'élèves"
FROM students
WHERE class_level = 'CE6' AND assigned_class IS NOT NULL
GROUP BY assigned_class
ORDER BY assigned_class;

\echo ''
\echo 'Total :'
SELECT COUNT(*) AS "Total élèves CE6" FROM students WHERE class_level = 'CE6';
\echo ''

