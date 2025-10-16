-- =====================================================
-- VÉRIFIER LES GROUPES/CLASSES CE6
-- =====================================================

\echo ''
\echo '========================================='
\echo '   RÉPARTITION DES ÉLÈVES CE6 EN GROUPES'
\echo '========================================='
\echo ''

-- 1. Vérifier si les classes CE6 existent
\echo '📋 CLASSES CE6 EXISTANTES :'
SELECT 
    id,
    class_name AS "Nom de classe",
    level AS "Niveau",
    group_number AS "Groupe N°",
    current_students AS "Nb élèves actuel",
    max_students AS "Capacité max",
    status AS "Statut"
FROM classes
WHERE level = 'CE6'
ORDER BY group_number;

\echo ''
\echo '📊 NOMBRE DE CLASSES CE6 :'
SELECT 
    COUNT(*) AS "Total classes CE6"
FROM classes
WHERE level = 'CE6';

\echo ''
\echo '👥 ÉLÈVES ASSIGNÉS AUX CLASSES CE6 :'
SELECT 
    c.class_name AS "Classe",
    c.group_number AS "Groupe",
    COUNT(cs.student_id) AS "Nombre élèves assignés",
    c.max_students AS "Capacité max"
FROM classes c
LEFT JOIN class_students cs ON c.id = cs.class_id AND cs.status = 'ENROLLED'
WHERE c.level = 'CE6'
GROUP BY c.id, c.class_name, c.group_number, c.max_students
ORDER BY c.group_number;

\echo ''
\echo '⚠️  ÉLÈVES CE6 NON ASSIGNÉS :'
SELECT 
    COUNT(*) AS "Élèves sans classe"
FROM students s
WHERE s.class_level = 'CE6'
AND s.id NOT IN (
    SELECT cs.student_id 
    FROM class_students cs 
    JOIN classes c ON cs.class_id = c.id 
    WHERE c.level = 'CE6' AND cs.status = 'ENROLLED'
);

\echo ''
\echo '📈 RÉSUMÉ GLOBAL :'
SELECT 
    (SELECT COUNT(*) FROM students WHERE class_level = 'CE6') AS "Total élèves CE6",
    (SELECT COUNT(*) FROM classes WHERE level = 'CE6') AS "Total classes CE6",
    (SELECT COUNT(DISTINCT cs.student_id) 
     FROM class_students cs 
     JOIN classes c ON cs.class_id = c.id 
     WHERE c.level = 'CE6' AND cs.status = 'ENROLLED') AS "Élèves assignés",
    (SELECT COUNT(*) 
     FROM students s 
     WHERE s.class_level = 'CE6'
     AND s.id NOT IN (
         SELECT cs.student_id 
         FROM class_students cs 
         JOIN classes c ON cs.class_id = c.id 
         WHERE c.level = 'CE6' AND cs.status = 'ENROLLED'
     )) AS "Élèves non assignés";

\echo ''
\echo '========================================='

