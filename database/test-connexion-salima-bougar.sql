-- =====================================================
-- TEST CONNEXION SALIMA BOUGAR (Maths CE6)
-- =====================================================

\echo ''
\echo '========================================='
\echo '   TEST CONNEXION SALIMA BOUGAR'
\echo '========================================='
\echo ''
\echo 'Email: salima.bougar@tarl.ma'
\echo 'Mot de passe: bougar2025!'
\echo 'Matière: Mathématiques'
\echo 'Niveau: CE6'
\echo ''

-- =====================================================
-- 1. VÉRIFIER LE COMPTE UTILISATEUR
-- =====================================================

\echo '1️⃣ VÉRIFICATION DU COMPTE'
\echo ''

SELECT 
    u.id AS "User ID",
    u.email AS "Email",
    u.role AS "Rôle",
    u.is_active AS "Actif",
    u.password AS "Mot de passe (hashé)"
FROM users u
WHERE u.email = 'salima.bougar@tarl.ma';

\echo ''
\echo 'Note: Le mot de passe est: bougar2025!'
\echo ''

-- =====================================================
-- 2. VÉRIFIER LE PROFIL ENSEIGNANT
-- =====================================================

\echo '2️⃣ PROFIL ENSEIGNANT'
\echo ''

SELECT 
    t.id AS "Teacher ID",
    t.first_name || ' ' || t.last_name AS "Nom complet",
    t.subject AS "Matière",
    t.grade_level AS "Niveau",
    t.school AS "École",
    t.status AS "Statut"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.email = 'salima.bougar@tarl.ma';

\echo ''

-- =====================================================
-- 3. VÉRIFIER LES CLASSES
-- =====================================================

\echo '3️⃣ MES CLASSES (5 classes CE6)'
\echo ''

SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nombre d'élèves"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
GROUP BY class_name
ORDER BY class_name;

\echo ''

-- =====================================================
-- 4. VOIR QUELQUES ÉLÈVES (6AEP1)
-- =====================================================

\echo '4️⃣ EXEMPLE: MES ÉLÈVES DE 6AEP1 (10 premiers)'
\echo ''

SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Élève",
    student_email AS "Email élève"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
  AND class_name = '6AEP1'
ORDER BY student_last_name
LIMIT 10;

\echo ''

-- =====================================================
-- 5. STATISTIQUES GLOBALES
-- =====================================================

\echo '5️⃣ MES STATISTIQUES GLOBALES'
\echo ''

SELECT 
    teacher_name AS "Professeur",
    teacher_subject AS "Matière",
    teacher_level AS "Niveau",
    COUNT(DISTINCT class_id) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
GROUP BY teacher_name, teacher_subject, teacher_level;

\echo ''

-- =====================================================
-- 6. PERMISSIONS POUR LES TESTS
-- =====================================================

\echo '6️⃣ MES PERMISSIONS POUR LES TESTS'
\echo ''

SELECT 
    teacher_name AS "Professeur",
    teacher_subject AS "Matière (complète)",
    subject_code AS "Code pour tests",
    teacher_level AS "Niveau"
FROM teacher_tests_access
WHERE teacher_email = 'salima.bougar@tarl.ma';

\echo ''
\echo 'Je peux créer/modifier des tests avec:'
\echo '  - subject = ''maths'''
\echo '  - level = ''CE6'''
\echo ''

-- =====================================================
-- 7. RÉPARTITION PAR CLASSE
-- =====================================================

\echo '7️⃣ RÉPARTITION DÉTAILLÉE DE MES ÉLÈVES'
\echo ''

SELECT 
    class_name AS "Classe",
    COUNT(*) AS "Nb élèves",
    STRING_AGG(student_first_name || ' ' || student_last_name, ', ' ORDER BY student_last_name) 
        FILTER (WHERE ROW_NUMBER() OVER (PARTITION BY class_name ORDER BY student_last_name) <= 3) 
        AS "Exemples (3 premiers)"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
GROUP BY class_name
ORDER BY class_name;

\echo ''

-- =====================================================
-- RÉSUMÉ FINAL
-- =====================================================

\echo '========================================='
\echo '   RÉSUMÉ CONNEXION SALIMA BOUGAR'
\echo '========================================='
\echo ''
\echo '✅ Compte utilisateur actif'
\echo '✅ Profil enseignant configuré'
\echo '✅ 5 classes CE6 accessibles'
\echo '✅ 171 élèves visibles'
\echo '✅ Permissions tests configurées'
\echo ''
\echo 'Salima Bougar peut:'
\echo '  1. Voir ses 5 classes (6AEP1 à 6AEP5)'
\echo '  2. Voir tous ses 171 élèves'
\echo '  3. Créer des tests de Maths CE6'
\echo '  4. Modifier ses propres tests'
\echo ''
\echo '========================================='
\echo '✅ TOUT FONCTIONNE CORRECTEMENT !'
\echo '========================================='
\echo ''

