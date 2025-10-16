-- =====================================================
-- MIGRATION COMPLÈTE - TOUS LES NIVEAUX (CE1 à CE5)
-- Répartir les élèves dans les classes
-- =====================================================

\echo ''
\echo '========================================='
\echo '   MIGRATION TOUS LES NIVEAUX'
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 1: VÉRIFICATION DES ÉLÈVES
-- =====================================================

\echo '📊 Vérification du nombre d''élèves par niveau :'
SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Nombre d''élèves"
FROM students
GROUP BY class_level
ORDER BY class_level;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 2: CRÉER UNE 5ÈME CLASSE POUR CE1-CE4
-- (Ils ont 177 élèves, donc besoin de 5 classes)
-- =====================================================

\echo '📝 Création de la 5ème classe pour CE1-CE4...'

-- CE1
INSERT INTO classes (class_name, level, group_number, max_students, school, academic_year, status)
VALUES ('1AEP5', 'CE1', 5, 36, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) DO NOTHING;

-- CE2
INSERT INTO classes (class_name, level, group_number, max_students, school, academic_year, status)
VALUES ('2AEP5', 'CE2', 5, 36, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) DO NOTHING;

-- CE3
INSERT INTO classes (class_name, level, group_number, max_students, school, academic_year, status)
VALUES ('3AEP5', 'CE3', 5, 36, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) DO NOTHING;

-- CE4
INSERT INTO classes (class_name, level, group_number, max_students, school, academic_year, status)
VALUES ('4AEP5', 'CE4', 5, 36, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) DO NOTHING;

-- CE5 : Créer aussi une 5ème classe (171 élèves)
INSERT INTO classes (class_name, level, group_number, max_students, school, academic_year, status)
VALUES ('5AEP5', 'CE5', 5, 35, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) DO NOTHING;

\echo '✅ 5èmes classes créées !'
\echo ''

-- =====================================================
-- ÉTAPE 3: RÉPARTIR LES ÉLÈVES CE1
-- =====================================================

\echo '📘 CE1 - Répartition de 177 élèves sur 5 classes...'

-- Supprimer les anciennes assignations CE1
DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE1');

-- Répartir les élèves CE1
WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE1'
),
ce1_classes AS (
    SELECT 
        id AS class_id,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE1' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce1_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns
ON CONFLICT (class_id, student_id) DO NOTHING;

-- Mettre à jour assigned_class
UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE1';

\echo '✅ CE1 terminé !'
\echo ''

-- =====================================================
-- ÉTAPE 4: RÉPARTIR LES ÉLÈVES CE2
-- =====================================================

\echo '📗 CE2 - Répartition de 177 élèves sur 5 classes...'

DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE2');

WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE2'
),
ce2_classes AS (
    SELECT 
        id AS class_id,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE2' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce2_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns
ON CONFLICT (class_id, student_id) DO NOTHING;

UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE2';

\echo '✅ CE2 terminé !'
\echo ''

-- =====================================================
-- ÉTAPE 5: RÉPARTIR LES ÉLÈVES CE3
-- =====================================================

\echo '📙 CE3 - Répartition de 177 élèves sur 5 classes...'

DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE3');

WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE3'
),
ce3_classes AS (
    SELECT 
        id AS class_id,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE3' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce3_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns
ON CONFLICT (class_id, student_id) DO NOTHING;

UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE3';

\echo '✅ CE3 terminé !'
\echo ''

-- =====================================================
-- ÉTAPE 6: RÉPARTIR LES ÉLÈVES CE4
-- =====================================================

\echo '📕 CE4 - Répartition de 177 élèves sur 5 classes...'

DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE4');

WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE4'
),
ce4_classes AS (
    SELECT 
        id AS class_id,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE4' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce4_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns
ON CONFLICT (class_id, student_id) DO NOTHING;

UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE4';

\echo '✅ CE4 terminé !'
\echo ''

-- =====================================================
-- ÉTAPE 7: RÉPARTIR LES ÉLÈVES CE5
-- =====================================================

\echo '📔 CE5 - Répartition de 171 élèves sur 5 classes...'

DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE5');

WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE5'
),
ce5_classes AS (
    SELECT 
        id AS class_id,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE5' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce5_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns
ON CONFLICT (class_id, student_id) DO NOTHING;

UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE5';

\echo '✅ CE5 terminé !'
\echo ''

-- =====================================================
-- ÉTAPE 8: METTRE À JOUR LES COMPTEURS
-- =====================================================

\echo '📊 Mise à jour des compteurs de classes...'

UPDATE classes c
SET current_students = (
    SELECT COUNT(*)
    FROM class_students cs
    WHERE cs.class_id = c.id AND cs.status = 'ENROLLED'
)
WHERE c.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5');

\echo '✅ Compteurs mis à jour !'
\echo ''

-- =====================================================
-- RÉSULTAT FINAL
-- =====================================================

\echo '========================================='
\echo '   RÉSULTAT FINAL PAR NIVEAU'
\echo '========================================='
\echo ''

SELECT 
    c.level AS "Niveau",
    c.class_name AS "Classe",
    c.current_students AS "Nb élèves"
FROM classes c
WHERE c.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5')
ORDER BY c.level, c.group_number;

\echo ''
\echo '========================================='
\echo ''

\echo '📊 STATISTIQUES GLOBALES :'
SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN assigned_class IS NOT NULL THEN 1 END) AS "Élèves assignés"
FROM students
WHERE class_level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5')
GROUP BY class_level
ORDER BY class_level;

\echo ''
\echo '========================================='
\echo '✅ MIGRATION TERMINÉE AVEC SUCCÈS !'
\echo '========================================='
\echo ''

