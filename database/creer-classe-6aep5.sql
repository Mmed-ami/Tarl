-- =====================================================
-- CRÉER UNE 5ÈME CLASSE CE6 ET REDISTRIBUER
-- =====================================================

\echo ''
\echo '========================================='
\echo '   CRÉATION DE LA CLASSE 6AEP5'
\echo '========================================='
\echo ''

-- 1. Modifier la contrainte pour permettre le groupe 5
\echo '🔧 Modification de la contrainte pour permettre 5 groupes...'

ALTER TABLE classes DROP CONSTRAINT IF EXISTS classes_group_number_check;
ALTER TABLE classes ADD CONSTRAINT classes_group_number_check 
    CHECK (group_number IN (1, 2, 3, 4, 5));

\echo '✅ Contrainte modifiée !'
\echo ''

-- 2. Supprimer les assignations actuelles pour redistribuer
\echo '🗑️  Suppression des assignations actuelles...'

DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE6');

\echo '✅ Assignations supprimées !'
\echo ''

-- 3. Créer la 5ème classe
\echo '➕ Création de la classe 6AEP5...'

INSERT INTO classes (class_name, level, group_number, max_students, current_students, school, academic_year, status)
VALUES ('6AEP5', 'CE6', 5, 35, 0, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) DO NOTHING;

\echo '✅ Classe 6AEP5 créée !'
\echo ''

-- 4. Mettre à jour la capacité des classes CE6 à 35 élèves
\echo '📊 Mise à jour de la capacité des classes...'

UPDATE classes 
SET max_students = 35 
WHERE level = 'CE6';

\echo '✅ Capacités mises à jour !'
\echo ''

-- 5. Afficher les 5 classes disponibles
\echo '📋 CLASSES CE6 DISPONIBLES :'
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
\echo '========================================='
\echo '   REDISTRIBUTION DES ÉLÈVES'
\echo '========================================='
\echo ''

-- 6. Redistribuer les 171 élèves sur 5 classes (round-robin)
\echo '🔄 Redistribution sur 5 classes...'

WITH numbered_students AS (
    SELECT 
        id,
        first_name,
        last_name,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE6'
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
    (SELECT class_id FROM ce6_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns;

\echo '✅ Redistribution terminée !'
\echo ''

-- 7. Afficher la nouvelle répartition
\echo '========================================='
\echo '   NOUVELLE RÉPARTITION - 5 CLASSES'
\echo '========================================='
\echo ''

SELECT 
    c.class_name AS "Classe",
    c.group_number AS "Groupe",
    COUNT(cs.student_id) AS "Nb élèves",
    c.max_students AS "Capacité",
    ROUND(COUNT(cs.student_id) * 100.0 / c.max_students, 1) || '%' AS "Taux"
FROM classes c
LEFT JOIN class_students cs ON c.id = cs.class_id AND cs.status = 'ENROLLED'
WHERE c.level = 'CE6'
GROUP BY c.id, c.class_name, c.group_number, c.max_students
ORDER BY c.group_number;

\echo ''
\echo '========================================='
\echo ''

-- 8. Résumé global
\echo '📊 RÉSUMÉ GLOBAL :'
SELECT 
    (SELECT COUNT(*) FROM students WHERE class_level = 'CE6') AS "Total élèves",
    (SELECT COUNT(*) FROM classes WHERE level = 'CE6') AS "Nombre classes",
    (SELECT COUNT(DISTINCT cs.student_id) 
     FROM class_students cs 
     JOIN classes c ON cs.class_id = c.id 
     WHERE c.level = 'CE6' AND cs.status = 'ENROLLED') AS "Élèves assignés",
    ROUND((SELECT COUNT(*) FROM students WHERE class_level = 'CE6')::DECIMAL / 
          (SELECT COUNT(*) FROM classes WHERE level = 'CE6'), 1) AS "Moyenne/classe";

\echo ''
\echo '========================================='
\echo '✅ 5ÈME CLASSE CRÉÉE ET ÉLÈVES REDISTRIBUÉS !'
\echo '========================================='
\echo ''

