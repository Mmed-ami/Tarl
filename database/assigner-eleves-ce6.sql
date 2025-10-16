-- =====================================================
-- ASSIGNER LES ÉLÈVES CE6 AUX CLASSES 6AEP
-- =====================================================

\echo ''
\echo '========================================='
\echo '   ASSIGNATION DES ÉLÈVES CE6'
\echo '========================================='
\echo ''

-- 1. Vérifier les classes disponibles
\echo '📋 Classes CE6 disponibles :'
SELECT 
    id,
    class_name AS "Classe",
    group_number AS "Groupe",
    max_students AS "Capacité",
    current_students AS "Actuellement"
FROM classes
WHERE level = 'CE6'
ORDER BY group_number;

\echo ''
\echo '🔄 Assignation des élèves en cours...'
\echo ''

-- 2. Répartir les élèves équitablement (round-robin)
-- 171 élèves / 4 classes = ~43 élèves par classe

WITH numbered_students AS (
    SELECT 
        id,
        first_name,
        last_name,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE6'
    AND id NOT IN (
        SELECT student_id 
        FROM class_students cs
        JOIN classes c ON cs.class_id = c.id
        WHERE c.level = 'CE6' AND cs.status = 'ENROLLED'
    )
),
ce6_classes AS (
    SELECT 
        id AS class_id,
        group_number,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE6' AND status = 'ACTIVE'
    ORDER BY group_number
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce6_classes WHERE class_rn = ((ns.rn - 1) % 4) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns;

\echo '✅ Assignation terminée !'
\echo ''

-- 3. Afficher la répartition finale
\echo '========================================='
\echo '   RÉPARTITION FINALE'
\echo '========================================='
\echo ''

SELECT 
    c.class_name AS "Classe",
    c.group_number AS "Groupe",
    COUNT(cs.student_id) AS "Nombre élèves",
    c.max_students AS "Capacité max",
    ROUND(COUNT(cs.student_id) * 100.0 / c.max_students, 1) || '%' AS "Taux"
FROM classes c
LEFT JOIN class_students cs ON c.id = cs.class_id AND cs.status = 'ENROLLED'
WHERE c.level = 'CE6'
GROUP BY c.id, c.class_name, c.group_number, c.max_students
ORDER BY c.group_number;

\echo ''
\echo '========================================='
\echo ''

-- 4. Résumé global
\echo '📊 RÉSUMÉ GLOBAL :'
SELECT 
    (SELECT COUNT(*) FROM students WHERE class_level = 'CE6') AS "Total élèves CE6",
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
     )) AS "Non assignés";

\echo ''
\echo '========================================='
\echo '✅ ASSIGNATION RÉUSSIE !'
\echo '========================================='
\echo ''

