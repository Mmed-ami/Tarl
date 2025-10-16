-- =====================================================
-- AFFICHER LES ÉLÈVES PAR CLASSE
-- =====================================================

\echo ''
\echo '========================================='
\echo '   ÉLÈVES CE6 PAR CLASSE'
\echo '========================================='
\echo ''

-- Afficher tous les élèves de chaque classe
\echo '📋 CLASSE 6AEP1 (35 élèves) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY s.last_name, s.first_name) AS "N°",
    s.first_name || ' ' || s.last_name AS "Nom complet",
    u.email AS "Email",
    s.assigned_class AS "Classe"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE s.assigned_class = '6AEP1'
ORDER BY s.last_name, s.first_name;

\echo ''
\echo '========================================='
\echo ''
\echo '📋 CLASSE 6AEP2 (34 élèves) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY s.last_name, s.first_name) AS "N°",
    s.first_name || ' ' || s.last_name AS "Nom complet",
    u.email AS "Email",
    s.assigned_class AS "Classe"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE s.assigned_class = '6AEP2'
ORDER BY s.last_name, s.first_name;

\echo ''
\echo '========================================='
\echo ''
\echo '📋 CLASSE 6AEP3 (34 élèves) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY s.last_name, s.first_name) AS "N°",
    s.first_name || ' ' || s.last_name AS "Nom complet",
    u.email AS "Email",
    s.assigned_class AS "Classe"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE s.assigned_class = '6AEP3'
ORDER BY s.last_name, s.first_name;

\echo ''
\echo '========================================='
\echo ''
\echo '📋 CLASSE 6AEP4 (34 élèves) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY s.last_name, s.first_name) AS "N°",
    s.first_name || ' ' || s.last_name AS "Nom complet",
    u.email AS "Email",
    s.assigned_class AS "Classe"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE s.assigned_class = '6AEP4'
ORDER BY s.last_name, s.first_name;

\echo ''
\echo '========================================='
\echo ''
\echo '📋 CLASSE 6AEP5 (34 élèves) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY s.last_name, s.first_name) AS "N°",
    s.first_name || ' ' || s.last_name AS "Nom complet",
    u.email AS "Email",
    s.assigned_class AS "Classe"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE s.assigned_class = '6AEP5'
ORDER BY s.last_name, s.first_name;

\echo ''
\echo '========================================='
\echo '✅ AFFICHAGE TERMINÉ'
\echo '========================================='
\echo ''

