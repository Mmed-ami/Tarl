-- =====================================================
-- SCRIPT DE DIAGNOSTIC DE LA STRUCTURE DES BASES DE DONNÉES
-- Plateforme TARL
-- Date: 13 Octobre 2025
-- =====================================================

-- =====================================================
-- PARTIE 1: DIAGNOSTIC DE LA BASE TARL_USERS
-- =====================================================

\echo '========================================='
\echo 'DIAGNOSTIC BASE: tarl_users'
\echo '========================================='
\echo ''

-- Connexion à tarl_users
\c tarl_users

\echo '--- 1. Liste des tables ---'
SELECT 
    schemaname,
    tablename,
    tableowner
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tablename;

\echo ''
\echo '--- 2. Structure de la table users ---'
\d+ users

\echo ''
\echo '--- 3. Structure de la table students ---'
\d+ students

\echo ''
\echo '--- 4. Structure de la table teachers ---'
\d+ teachers

\echo ''
\echo '--- 5. Structure de la table tarl_groups ---'
\d+ tarl_groups

\echo ''
\echo '--- 6. Structure de la table tarl_group_students ---'
\d+ tarl_group_students

\echo ''
\echo '--- 7. Statistiques des données ---'
SELECT 'users' as table_name, COUNT(*) as row_count FROM users
UNION ALL
SELECT 'students', COUNT(*) FROM students
UNION ALL
SELECT 'teachers', COUNT(*) FROM teachers
UNION ALL
SELECT 'admins', COUNT(*) FROM admins
UNION ALL
SELECT 'directors', COUNT(*) FROM directors
UNION ALL
SELECT 'tarl_groups', COUNT(*) FROM tarl_groups
UNION ALL
SELECT 'tarl_group_students', COUNT(*) FROM tarl_group_students
UNION ALL
SELECT 'classes', COUNT(*) FROM classes
ORDER BY table_name;

\echo ''
\echo '--- 8. Distribution des rôles ---'
SELECT role, COUNT(*) as count 
FROM users 
GROUP BY role 
ORDER BY count DESC;

\echo ''
\echo '--- 9. Distribution des niveaux scolaires (étudiants) ---'
SELECT class_level, COUNT(*) as count 
FROM students 
GROUP BY class_level 
ORDER BY class_level;

\echo ''
\echo '--- 10. Groupes TARL par niveau ---'
SELECT 
    subject,
    class_level,
    competence_level,
    COUNT(*) as group_count,
    SUM(current_students) as total_students
FROM tarl_groups
GROUP BY subject, class_level, competence_level
ORDER BY subject, class_level, competence_level;

-- =====================================================
-- PARTIE 2: DIAGNOSTIC DE LA BASE TARL_ASSESSMENTS
-- =====================================================

\echo ''
\echo '========================================='
\echo 'DIAGNOSTIC BASE: tarl_assessments'
\echo '========================================='
\echo ''

-- Connexion à tarl_assessments
\c tarl_assessments

\echo '--- 1. Liste des tables ---'
SELECT 
    schemaname,
    tablename,
    tableowner
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tablename;

\echo ''
\echo '--- 2. Structure de tarl_assessments ---'
\d+ tarl_assessments

\echo ''
\echo '--- 3. Structure de tarl_sessions ---'
\d+ tarl_sessions

\echo ''
\echo '--- 4. Structure de tarl_student_levels ---'
\d+ tarl_student_levels

\echo ''
\echo '--- 5. Statistiques des données ---'
SELECT 'tarl_assessments' as table_name, COUNT(*) as row_count FROM tarl_assessments
UNION ALL
SELECT 'tarl_objectives', COUNT(*) FROM tarl_objectives
UNION ALL
SELECT 'tarl_questions', COUNT(*) FROM tarl_questions
UNION ALL
SELECT 'tarl_sessions', COUNT(*) FROM tarl_sessions
UNION ALL
SELECT 'tarl_results', COUNT(*) FROM tarl_results
UNION ALL
SELECT 'tarl_student_levels', COUNT(*) FROM tarl_student_levels
UNION ALL
SELECT 'placement_tests', COUNT(*) FROM placement_tests
UNION ALL
SELECT 'placement_test_sessions', COUNT(*) FROM placement_test_sessions
ORDER BY table_name;

\echo ''
\echo '--- 6. Tests TARL par niveau et matière ---'
SELECT 
    level,
    subject,
    COUNT(*) as test_count,
    SUM(max_questions) as total_questions
FROM tarl_assessments
GROUP BY level, subject
ORDER BY level, subject;

\echo ''
\echo '--- 7. Sessions de test complétées ---'
SELECT 
    status,
    COUNT(*) as session_count,
    AVG(total_score) as avg_score
FROM tarl_sessions
GROUP BY status;

\echo ''
\echo '--- 8. Niveaux validés par matière ---'
SELECT 
    subject,
    validated_level,
    COUNT(DISTINCT student_id) as student_count
FROM tarl_student_levels
WHERE is_current = true
GROUP BY subject, validated_level
ORDER BY subject, validated_level;

-- =====================================================
-- PARTIE 3: DIAGNOSTIC DE LA BASE TARL_AI
-- =====================================================

\echo ''
\echo '========================================='
\echo 'DIAGNOSTIC BASE: tarl_ai'
\echo '========================================='
\echo ''

-- Connexion à tarl_ai
\c tarl_ai

\echo '--- 1. Liste des tables ---'
SELECT 
    schemaname,
    tablename,
    tableowner
FROM pg_tables 
WHERE schemaname = 'public'
ORDER BY tablename;

\echo ''
\echo '--- 2. Structure de learning_paths ---'
\d+ learning_paths

\echo ''
\echo '--- 3. Structure de path_steps ---'
\d+ path_steps

\echo ''
\echo '--- 4. Statistiques des données ---'
SELECT 'learning_paths' as table_name, COUNT(*) as row_count FROM learning_paths
UNION ALL
SELECT 'path_steps', COUNT(*) FROM path_steps;

\echo ''
\echo '--- 5. Parcours par statut ---'
SELECT 
    status,
    COUNT(*) as path_count,
    AVG(progress_percentage) as avg_progress
FROM learning_paths
GROUP BY status;

\echo ''
\echo '--- 6. Étapes par type ---'
SELECT 
    step_type,
    status,
    COUNT(*) as step_count
FROM path_steps
GROUP BY step_type, status
ORDER BY step_type, status;

-- =====================================================
-- PARTIE 4: VÉRIFICATION DES INCOHÉRENCES
-- =====================================================

\echo ''
\echo '========================================='
\echo 'VÉRIFICATION DES INCOHÉRENCES'
\echo '========================================='
\echo ''

-- Retour à tarl_users
\c tarl_users

\echo '--- 1. Utilisateurs sans profil correspondant ---'
SELECT 
    u.id,
    u.email,
    u.role,
    CASE 
        WHEN u.role = 'STUDENT' AND s.id IS NULL THEN 'MANQUE STUDENT PROFILE'
        WHEN u.role = 'TEACHER' AND t.id IS NULL THEN 'MANQUE TEACHER PROFILE'
        WHEN u.role = 'ADMIN' AND a.id IS NULL THEN 'MANQUE ADMIN PROFILE'
        WHEN u.role = 'DIRECTOR' AND d.id IS NULL THEN 'MANQUE DIRECTOR PROFILE'
        ELSE 'OK'
    END as status
FROM users u
LEFT JOIN students s ON u.id = s.user_id
LEFT JOIN teachers t ON u.id = t.user_id
LEFT JOIN admins a ON u.id = a.user_id
LEFT JOIN directors d ON u.id = d.user_id
WHERE 
    (u.role = 'STUDENT' AND s.id IS NULL) OR
    (u.role = 'TEACHER' AND t.id IS NULL) OR
    (u.role = 'ADMIN' AND a.id IS NULL) OR
    (u.role = 'DIRECTOR' AND d.id IS NULL);

\echo ''
\echo '--- 2. Groupes TARL sans enseignant ---'
SELECT 
    tg.id,
    tg.group_name,
    tg.subject,
    tg.teacher_id
FROM tarl_groups tg
LEFT JOIN teachers t ON tg.teacher_id = t.id
WHERE t.id IS NULL;

\echo ''
\echo '--- 3. Étudiants dans groupes TARL sans session de test ---'
\c tarl_assessments
SELECT 
    tsl.student_id,
    tsl.subject,
    tsl.validated_level,
    COUNT(ts.session_id) as session_count
FROM tarl_student_levels tsl
LEFT JOIN tarl_sessions ts ON tsl.student_id = ts.student_id AND tsl.subject = ts.subject
WHERE tsl.is_current = true
GROUP BY tsl.student_id, tsl.subject, tsl.validated_level
HAVING COUNT(ts.session_id) = 0;

-- =====================================================
-- PARTIE 5: RÉSUMÉ ET RECOMMANDATIONS
-- =====================================================

\echo ''
\echo '========================================='
\echo 'RÉSUMÉ DU DIAGNOSTIC'
\echo '========================================='
\echo ''

\c tarl_users

\echo '--- Totaux globaux ---'
SELECT 
    (SELECT COUNT(*) FROM users) as total_users,
    (SELECT COUNT(*) FROM students) as total_students,
    (SELECT COUNT(*) FROM teachers) as total_teachers,
    (SELECT COUNT(*) FROM admins) as total_admins,
    (SELECT COUNT(*) FROM directors) as total_directors,
    (SELECT COUNT(*) FROM tarl_groups) as total_groups,
    (SELECT COUNT(*) FROM tarl_group_students) as total_group_assignments;

\c tarl_assessments

SELECT 
    (SELECT COUNT(*) FROM tarl_assessments) as total_assessments,
    (SELECT COUNT(*) FROM tarl_questions) as total_questions,
    (SELECT COUNT(*) FROM tarl_sessions) as total_sessions,
    (SELECT COUNT(*) FROM tarl_student_levels WHERE is_current = true) as total_current_levels;

\c tarl_ai

SELECT 
    (SELECT COUNT(*) FROM learning_paths) as total_learning_paths,
    (SELECT COUNT(*) FROM path_steps) as total_path_steps;

\echo ''
\echo '========================================='
\echo 'DIAGNOSTIC TERMINÉ'
\echo '========================================='
\echo ''
\echo 'Pour exécuter ce script:'
\echo 'psql -U postgres -f diagnostic_structure_db.sql'
\echo ''

