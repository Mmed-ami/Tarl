-- =====================================================
-- AFFICHER LES PROFESSEURS CE6
-- =====================================================

\echo ''
\echo '========================================='
\echo '   PROFESSEURS NIVEAU CE6'
\echo '========================================='
\echo ''

-- 1. Professeurs assignés aux classes CE6
\echo '📋 PROFESSEURS ASSIGNÉS AUX CLASSES CE6 :'
SELECT 
    t.id AS "ID Prof",
    t.first_name || ' ' || t.last_name AS "Nom complet",
    u.email AS "Email",
    t.subject AS "Matière",
    c.class_name AS "Classe assignée",
    c.current_students AS "Nb élèves",
    t.status AS "Statut"
FROM teachers t
JOIN users u ON t.user_id = u.id
LEFT JOIN classes c ON c.teacher_id = t.id AND c.level = 'CE6'
WHERE c.id IS NOT NULL
ORDER BY c.class_name;

\echo ''
\echo '========================================='
\echo ''

-- 2. Tous les professeurs disponibles (niveau CE6 ou grade_level CE6)
\echo '📚 TOUS LES PROFESSEURS CE6 DISPONIBLES :'
SELECT 
    t.id AS "ID",
    t.first_name AS "Prénom",
    t.last_name AS "Nom",
    u.email AS "Email",
    t.subject AS "Matière",
    t.grade_level AS "Niveau enseigné",
    t.experience_years AS "Expérience",
    t.status AS "Statut"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE t.grade_level = 'CE6' OR t.grade_level IS NULL
ORDER BY t.last_name, t.first_name;

\echo ''
\echo '========================================='
\echo ''

-- 3. Classes CE6 sans professeur assigné
\echo '⚠️  CLASSES CE6 SANS PROFESSEUR :'
SELECT 
    c.class_name AS "Classe",
    c.group_number AS "Groupe",
    c.current_students AS "Nb élèves",
    c.status AS "Statut"
FROM classes c
WHERE c.level = 'CE6' 
  AND c.status = 'ACTIVE'
  AND (c.teacher_id IS NULL OR c.teacher_id NOT IN (SELECT id FROM teachers))
ORDER BY c.group_number;

\echo ''
\echo '========================================='
\echo ''

-- 4. Statistiques
\echo '📊 STATISTIQUES :'
SELECT 
    'Total professeurs CE6' AS "Type",
    COUNT(*) AS "Nombre"
FROM teachers
WHERE grade_level = 'CE6'

UNION ALL

SELECT 
    'Classes CE6 avec prof' AS "Type",
    COUNT(*) AS "Nombre"
FROM classes
WHERE level = 'CE6' AND teacher_id IS NOT NULL

UNION ALL

SELECT 
    'Classes CE6 sans prof' AS "Type",
    COUNT(*) AS "Nombre"
FROM classes
WHERE level = 'CE6' AND teacher_id IS NULL;

\echo ''
\echo '========================================='
\echo ''

