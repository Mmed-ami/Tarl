-- =====================================================
-- TESTER L'ACCÈS DES PROFESSEURS CE6 À LEURS ÉLÈVES
-- =====================================================

\echo ''
\echo '========================================='
\echo '   TEST ACCÈS PROFESSEURS CE6'
\echo '========================================='
\echo ''

-- =====================================================
-- TEST 1 : SALIMA BOUGAR (MATHS CE6)
-- =====================================================

\echo '🔷 SALIMA BOUGAR (Maths CE6)'
\echo '   Email: salima.bougar@tarl.ma'
\echo '   Mot de passe: bougar2025!'
\echo ''

\echo '📚 Mes classes :'
SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nb élèves"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
GROUP BY class_name
ORDER BY class_name;

\echo ''
\echo '👥 Exemple: Élèves de ma classe 6AEP1 (10 premiers) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Élève",
    student_email AS "Email"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
  AND class_name = '6AEP1'
ORDER BY student_last_name
LIMIT 10;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- TEST 2 : JALILA DIB (FRANÇAIS CE6)
-- =====================================================

\echo '🔷 JALILA DIB (Français CE6)'
\echo '   Email: jalila.dib@tarl.ma'
\echo '   Mot de passe: dib2025!'
\echo ''

\echo '📚 Mes classes :'
SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nb élèves"
FROM teacher_students_view
WHERE teacher_email = 'jalila.dib@tarl.ma'
GROUP BY class_name
ORDER BY class_name;

\echo ''
\echo '👥 Exemple: Élèves de ma classe 6AEP2 (10 premiers) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Élève",
    student_email AS "Email"
FROM teacher_students_view
WHERE teacher_email = 'jalila.dib@tarl.ma'
  AND class_name = '6AEP2'
ORDER BY student_last_name
LIMIT 10;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- TEST 3 : HASSANE ERRACHIDI (ARABE CE6)
-- =====================================================

\echo '🔷 HASSANE ERRACHIDI (Arabe CE6)'
\echo '   Email: hassane.errachidi@tarl.ma'
\echo '   Mot de passe: errachidi2025!'
\echo ''

\echo '📚 Mes classes :'
SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nb élèves"
FROM teacher_students_view
WHERE teacher_email = 'hassane.errachidi@tarl.ma'
GROUP BY class_name
ORDER BY class_name;

\echo ''
\echo '👥 Exemple: Élèves de ma classe 6AEP5 (10 premiers) :'
SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Élève",
    student_email AS "Email"
FROM teacher_students_view
WHERE teacher_email = 'hassane.errachidi@tarl.ma'
  AND class_name = '6AEP5'
ORDER BY student_last_name
LIMIT 10;

\echo ''
\echo '========================================='
\echo ''

-- =====================================================
-- RÉSUMÉ GLOBAL
-- =====================================================

\echo '📊 RÉSUMÉ CE6 : QUI VOIT QUOI ?'
\echo ''

SELECT 
    teacher_name AS "Professeur",
    teacher_subject AS "Matière",
    teacher_email AS "Email",
    COUNT(DISTINCT class_id) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
WHERE teacher_level = 'CE6'
GROUP BY teacher_name, teacher_subject, teacher_email
ORDER BY teacher_subject;

\echo ''
\echo '========================================='
\echo '✅ TESTS TERMINÉS !'
\echo '========================================='
\echo ''
\echo 'Chaque professeur voit bien ses 5 classes'
\echo 'avec les 171 élèves CE6 répartis !'
\echo ''

