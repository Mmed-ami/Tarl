-- =====================================================
-- TESTER L'ACCÈS DE TOUS LES PROFESSEURS (CE1 à CE6)
-- =====================================================

\echo ''
\echo '========================================='
\echo '   TEST ACCÈS TOUS LES PROFESSEURS'
\echo '========================================='
\echo ''

-- =====================================================
-- RÉSUMÉ GLOBAL
-- =====================================================

\echo '📊 RÉSUMÉ GLOBAL : TOUS LES PROFESSEURS'
\echo ''

SELECT 
    teacher_level AS "Niveau",
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_id) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
GROUP BY teacher_level, teacher_subject, teacher_name, teacher_email
ORDER BY teacher_level, 
    CASE teacher_subject 
        WHEN 'Mathématiques' THEN 1 
        WHEN 'Français' THEN 2 
        WHEN 'Arabe' THEN 3 
    END;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- CE1 - LES 3 PROFESSEURS
-- =====================================================

\echo '📘 CE1 - LES 3 PROFESSEURS'
\echo ''

SELECT 
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_name) AS "Nb classes"
FROM teacher_students_view
WHERE teacher_level = 'CE1'
GROUP BY teacher_subject, teacher_name, teacher_email
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''

-- =====================================================
-- CE2 - LES 3 PROFESSEURS
-- =====================================================

\echo '📗 CE2 - LES 3 PROFESSEURS'
\echo ''

SELECT 
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_name) AS "Nb classes"
FROM teacher_students_view
WHERE teacher_level = 'CE2'
GROUP BY teacher_subject, teacher_name, teacher_email
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''

-- =====================================================
-- CE3 - LES 3 PROFESSEURS
-- =====================================================

\echo '📙 CE3 - LES 3 PROFESSEURS'
\echo ''

SELECT 
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_name) AS "Nb classes"
FROM teacher_students_view
WHERE teacher_level = 'CE3'
GROUP BY teacher_subject, teacher_name, teacher_email
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''

-- =====================================================
-- CE4 - LES 3 PROFESSEURS
-- =====================================================

\echo '📕 CE4 - LES 3 PROFESSEURS'
\echo ''

SELECT 
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_name) AS "Nb classes"
FROM teacher_students_view
WHERE teacher_level = 'CE4'
GROUP BY teacher_subject, teacher_name, teacher_email
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''

-- =====================================================
-- CE5 - LES 3 PROFESSEURS
-- =====================================================

\echo '📔 CE5 - LES 3 PROFESSEURS'
\echo ''

SELECT 
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_name) AS "Nb classes"
FROM teacher_students_view
WHERE teacher_level = 'CE5'
GROUP BY teacher_subject, teacher_name, teacher_email
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''

-- =====================================================
-- CE6 - LES 3 PROFESSEURS
-- =====================================================

\echo '📓 CE6 - LES 3 PROFESSEURS'
\echo ''

SELECT 
    teacher_subject AS "Matière",
    teacher_name AS "Professeur",
    teacher_email AS "Email",
    COUNT(DISTINCT class_name) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
WHERE teacher_level = 'CE6'
GROUP BY teacher_subject, teacher_name, teacher_email
ORDER BY CASE teacher_subject 
    WHEN 'Mathématiques' THEN 1 
    WHEN 'Français' THEN 2 
    WHEN 'Arabe' THEN 3 
END;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- STATISTIQUES PAR NIVEAU
-- =====================================================

\echo '📊 STATISTIQUES PAR NIVEAU'
\echo ''

SELECT 
    teacher_level AS "Niveau",
    COUNT(DISTINCT teacher_id) AS "Nb profs",
    COUNT(DISTINCT class_id) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
GROUP BY teacher_level
ORDER BY teacher_level;

\echo ''
\echo '========================================='
\echo '✅ TEST COMPLET TERMINÉ !'
\echo '========================================='
\echo ''

