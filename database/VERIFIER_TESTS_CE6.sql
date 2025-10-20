-- ============================================
-- VÉRIFICATION RAPIDE DES TESTS CE6
-- ============================================

\c tarl_assessments;

\echo '=========================================='
\echo '📊 VÉRIFICATION DES TESTS CE6'
\echo '=========================================='
\echo ''

-- 1. Tests CE6 disponibles
\echo '1️⃣ Tests CE6 dans la base de données:'
\echo ''
SELECT 
    subject AS "Matière",
    level AS "Niveau",
    max_questions AS "Questions",
    duration_minutes AS "Durée (min)",
    CASE WHEN is_active THEN '✅ Actif' ELSE '❌ Inactif' END AS "Status"
FROM placement_tests 
WHERE level = 'ce6'
ORDER BY subject;

\echo ''
\echo '=========================================='

-- 2. Nombre de questions par matière CE6
\echo '2️⃣ Nombre de questions par matière:'
\echo ''
SELECT 
    t.subject AS "Matière",
    COUNT(q.id) AS "Nombre de questions"
FROM placement_tests t
LEFT JOIN questions q ON q.placement_test_id = t.id
WHERE t.level = 'ce6'
GROUP BY t.subject
ORDER BY t.subject;

\echo ''
\echo '=========================================='

-- 3. Objectifs par matière CE6
\echo '3️⃣ Objectifs par matière:'
\echo ''
SELECT 
    t.subject AS "Matière",
    COUNT(o.id) AS "Nombre objectifs"
FROM placement_tests t
LEFT JOIN objectives o ON o.placement_test_id = t.id
WHERE t.level = 'ce6'
GROUP BY t.subject
ORDER BY t.subject;

\echo ''
\echo '=========================================='

-- 4. Détails des tests CE6
\echo '4️⃣ Détails complets:'
\echo ''
SELECT 
    t.subject AS "Matière",
    COUNT(DISTINCT o.id) AS "Objectifs",
    COUNT(q.id) AS "Questions",
    SUM(q.points) AS "Points totaux"
FROM placement_tests t
LEFT JOIN objectives o ON o.placement_test_id = t.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE t.level = 'ce6'
GROUP BY t.subject
ORDER BY t.subject;

\echo ''
\echo '=========================================='
\echo '✅ Vérification terminée!'
\echo ''
\echo 'RÉSULTATS ATTENDUS:'
\echo '- 3 tests CE6 (maths, français, arabe)'
\echo '- 20 questions par matière (60 total)'
\echo '- 6 objectifs par matière (18 total)'
\echo ''
\echo 'Si certaines données manquent, exécutez:'
\echo 'psql -U postgres -d tarl_assessments -f import_all_ce6_tests.sql'
\echo '=========================================='

