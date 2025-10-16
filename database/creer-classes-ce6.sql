-- =====================================================
-- CRÉER LES CLASSES CE6 ET RÉPARTIR LES ÉLÈVES
-- =====================================================

\echo ''
\echo '========================================='
\echo '   CRÉATION DES CLASSES CE6'
\echo '========================================='
\echo ''

-- 1. Créer les classes CE6 (6AEP1 à 6AEP4)
\echo '📝 Création des classes 6AEP...'

INSERT INTO classes (class_name, level, group_number, max_students, current_students, school, academic_year, status)
VALUES 
    ('6AEP1', 'CE6', 1, 45, 0, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP2', 'CE6', 2, 45, 0, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP3', 'CE6', 3, 45, 0, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP4', 'CE6', 4, 45, 0, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (level, group_number, academic_year) DO NOTHING;

\echo '✅ Classes CE6 créées !'
\echo ''

-- 2. Afficher les classes créées
\echo '📋 CLASSES CE6 DISPONIBLES :'
SELECT 
    id,
    class_name AS "Classe",
    group_number AS "Groupe",
    max_students AS "Capacité max",
    status AS "Statut"
FROM classes
WHERE level = 'CE6'
ORDER BY group_number;

\echo ''
\echo '========================================='
\echo '   RÉPARTITION DES ÉLÈVES'
\echo '========================================='
\echo ''

-- 3. Répartir les élèves équitablement dans les classes
-- Algorithme : attribution en round-robin (tour à tour)

\echo '🔄 Répartition automatique des élèves...'

WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE6'
    AND id NOT IN (
        SELECT student_id 
        FROM class_students 
        WHERE status = 'ENROLLED'
    )
),
ce6_classes AS (
    SELECT 
        id AS class_id,
        group_number,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE6' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce6_classes WHERE class_rn = ((ns.rn - 1) % 4) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns;

\echo '✅ Élèves répartis !'
\echo ''

-- 4. Mettre à jour le compteur d'élèves pour chaque classe
UPDATE classes c
SET current_students = (
    SELECT COUNT(*)
    FROM class_students cs
    WHERE cs.class_id = c.id AND cs.status = 'ENROLLED'
)
WHERE c.level = 'CE6';

\echo '✅ Compteurs mis à jour !'
\echo ''

-- 5. Afficher le résultat de la répartition
\echo '========================================='
\echo '   RÉSULTAT DE LA RÉPARTITION'
\echo '========================================='
\echo ''

SELECT 
    c.class_name AS "Classe",
    c.group_number AS "Groupe",
    COUNT(cs.student_id) AS "Nombre élèves",
    c.max_students AS "Capacité max",
    ROUND(COUNT(cs.student_id) * 100.0 / c.max_students, 1) || '%' AS "Taux remplissage"
FROM classes c
LEFT JOIN class_students cs ON c.id = cs.class_id AND cs.status = 'ENROLLED'
WHERE c.level = 'CE6'
GROUP BY c.id, c.class_name, c.group_number, c.max_students
ORDER BY c.group_number;

\echo ''
\echo '========================================='
\echo '✅ RÉPARTITION TERMINÉE AVEC SUCCÈS !'
\echo '========================================='
\echo ''

