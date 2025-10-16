-- =====================================================
-- ASSIGNER LES PROFESSEURS DE MATHS AUX NIVEAUX
-- =====================================================

\echo ''
\echo '========================================='
\echo '   ASSIGNATION DES PROFS DE MATHS'
\echo '========================================='
\echo ''

-- 1. Mettre à jour le grade_level pour chaque professeur de maths
\echo '📝 Mise à jour des niveaux des professeurs...'

-- Salima Bougar → CE6
UPDATE teachers 
SET grade_level = 'CE6' 
WHERE first_name = 'Salima' AND last_name = 'Bougar';

-- Rabia Belahcen → CE4
UPDATE teachers 
SET grade_level = 'CE4' 
WHERE first_name = 'Rabia' AND last_name = 'Belahcen';

-- Lamia Dreoua → CE1
UPDATE teachers 
SET grade_level = 'CE1' 
WHERE first_name = 'Lamia' AND last_name = 'Dreoua';

-- Jalal Harouch → CE3
UPDATE teachers 
SET grade_level = 'CE3' 
WHERE first_name = 'Jalal' AND last_name = 'Harouch';

-- Rachid Mamoun → CE5
UPDATE teachers 
SET grade_level = 'CE5' 
WHERE first_name = 'Rachid' AND last_name = 'Mamoun';

-- Fatima Zahra Zouine → CE2
UPDATE teachers 
SET grade_level = 'CE2' 
WHERE first_name = 'Fatima Zahra' AND last_name = 'Zouine';

\echo '✅ Niveaux mis à jour !'
\echo ''

-- 2. Afficher les professeurs de maths avec leurs niveaux
\echo '========================================='
\echo '   PROFESSEURS DE MATHS PAR NIVEAU'
\echo '========================================='
\echo ''

SELECT 
    t.id AS "ID",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email",
    t.subject AS "Matière",
    t.grade_level AS "Niveau",
    t.status AS "Statut"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE t.subject = 'Mathématiques'
ORDER BY t.grade_level;

\echo ''
\echo '========================================='
\echo ''

-- 3. Afficher les classes pour chaque professeur de maths
\echo '📚 CLASSES PAR PROFESSEUR DE MATHS :'
\echo ''

SELECT 
    t.first_name || ' ' || t.last_name AS "Professeur",
    t.grade_level AS "Niveau",
    STRING_AGG(c.class_name, ', ' ORDER BY c.class_name) AS "Classes",
    COUNT(c.id) AS "Nb classes",
    SUM(c.current_students) AS "Total élèves"
FROM teachers t
LEFT JOIN classes c ON c.level = t.grade_level
WHERE t.subject = 'Mathématiques'
GROUP BY t.id, t.first_name, t.last_name, t.grade_level
ORDER BY t.grade_level;

\echo ''
\echo '========================================='
\echo ''

-- 4. Focus sur CE6 - Salima Bougar
\echo '🎯 FOCUS CE6 - SALIMA BOUGAR :'
\echo ''

SELECT 
    c.class_name AS "Classe",
    c.group_number AS "Groupe",
    c.current_students AS "Nb élèves",
    'Salima Bougar (Maths)' AS "Professeur"
FROM classes c
WHERE c.level = 'CE6'
ORDER BY c.group_number;

\echo ''
\echo '========================================='
\echo '✅ ASSIGNATION TERMINÉE !'
\echo '========================================='
\echo ''

