-- =====================================================
-- ASSIGNER TOUS LES PROFESSEURS AUX NIVEAUX
-- Maths, Français, Arabe
-- =====================================================

\echo ''
\echo '========================================='
\echo '   ASSIGNATION DE TOUS LES PROFESSEURS'
\echo '========================================='
\echo ''

-- =====================================================
-- PROFESSEURS DE FRANÇAIS
-- =====================================================

\echo '📝 Assignation des professeurs de Français...'

-- Hassan Mounir → CE1
UPDATE teachers 
SET grade_level = 'CE1' 
WHERE first_name = 'Hassan' AND last_name = 'Mounir';

-- Karima Benkirane → CE2
UPDATE teachers 
SET grade_level = 'CE2' 
WHERE first_name = 'Karima' AND last_name = 'Benkirane';

-- Imane Mssili → CE3
UPDATE teachers 
SET grade_level = 'CE3' 
WHERE first_name = 'Imane' AND last_name = 'Mssili';

-- Nawal Zakaria → CE4
UPDATE teachers 
SET grade_level = 'CE4' 
WHERE first_name = 'Nawal' AND last_name = 'Zakaria';

-- Azzedine Alaoui → CE5
UPDATE teachers 
SET grade_level = 'CE5' 
WHERE first_name = 'Azzedine' AND last_name = 'Alaoui';

-- Jalila Dib → CE6
UPDATE teachers 
SET grade_level = 'CE6' 
WHERE first_name = 'Jalila' AND last_name = 'Dib';

\echo '✅ Professeurs de Français assignés !'
\echo ''

-- =====================================================
-- PROFESSEURS D'ARABE
-- =====================================================

\echo '📝 Assignation des professeurs d''Arabe...'

-- Khadija Bennani → CE1
UPDATE teachers 
SET grade_level = 'CE1' 
WHERE first_name = 'Khadija' AND last_name = 'Bennani';

-- Omar Cherkaoui → CE2
UPDATE teachers 
SET grade_level = 'CE2' 
WHERE first_name = 'Omar' AND last_name = 'Cherkaoui';

-- Youssef Kadiri → CE3
UPDATE teachers 
SET grade_level = 'CE3' 
WHERE first_name = 'Youssef' AND last_name = 'Kadiri';

-- Abdelilah Rami → CE4
UPDATE teachers 
SET grade_level = 'CE4' 
WHERE first_name = 'Abdelilah' AND last_name = 'Rami';

-- Meryem Tahiri → CE5
UPDATE teachers 
SET grade_level = 'CE5' 
WHERE first_name = 'Meryem' AND last_name = 'Tahiri';

-- Leila Squalli → CE6
UPDATE teachers 
SET grade_level = 'CE6' 
WHERE first_name = 'Leila' AND last_name = 'Squalli';

\echo '✅ Professeurs d''Arabe assignés !'
\echo ''

-- =====================================================
-- AFFICHAGE DES RÉSULTATS
-- =====================================================

\echo '========================================='
\echo '   PROFESSEURS PAR NIVEAU ET MATIÈRE'
\echo '========================================='
\echo ''

SELECT 
    t.grade_level AS "Niveau",
    t.subject AS "Matière",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email",
    COUNT(c.id) AS "Nb classes"
FROM teachers t
JOIN users u ON t.user_id = u.id
LEFT JOIN classes c ON c.level = t.grade_level
WHERE t.grade_level IS NOT NULL
GROUP BY t.id, t.grade_level, t.subject, t.first_name, t.last_name, u.email
ORDER BY t.grade_level, 
    CASE t.subject 
        WHEN 'Mathématiques' THEN 1 
        WHEN 'Français' THEN 2 
        WHEN 'Arabe' THEN 3 
    END;

\echo ''
\echo '========================================='
\echo ''

-- Focus sur CE6
\echo '🎯 FOCUS CE6 - LES 3 PROFESSEURS :'
\echo ''

SELECT 
    t.subject AS "Matière",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email",
    STRING_AGG(c.class_name, ', ' ORDER BY c.class_name) AS "Classes (5)",
    SUM(c.current_students) AS "Total élèves"
FROM teachers t
JOIN users u ON t.user_id = u.id
LEFT JOIN classes c ON c.level = 'CE6'
WHERE t.grade_level = 'CE6'
GROUP BY t.id, t.subject, t.first_name, t.last_name, u.email
ORDER BY 
    CASE t.subject 
        WHEN 'Mathématiques' THEN 1 
        WHEN 'Français' THEN 2 
        WHEN 'Arabe' THEN 3 
    END;

\echo ''
\echo '========================================='
\echo ''

-- Résumé par niveau
\echo '📊 RÉSUMÉ PAR NIVEAU :'
\echo ''

SELECT 
    grade_level AS "Niveau",
    COUNT(DISTINCT t.id) AS "Nb profs",
    STRING_AGG(DISTINCT subject, ', ' ORDER BY subject) AS "Matières"
FROM teachers t
WHERE grade_level IS NOT NULL
GROUP BY grade_level
ORDER BY grade_level;

\echo ''
\echo '========================================='
\echo '✅ TOUS LES PROFESSEURS ASSIGNÉS !'
\echo '========================================='
\echo ''

