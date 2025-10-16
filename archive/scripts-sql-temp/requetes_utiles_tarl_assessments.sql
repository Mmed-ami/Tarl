-- ================================================================
-- REQUÊTES UTILES POUR LA BASE DE DONNÉES TARL_ASSESSMENTS
-- ================================================================
-- Date: 12 octobre 2025
-- Base de données: tarl_assessments
-- ================================================================

-- ================================================================
-- 1. EXPLORATION GÉNÉRALE
-- ================================================================

-- Lister toutes les tables
SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
ORDER BY table_name;

-- Obtenir la structure d'une table spécifique
\d+ placement_tests

-- Compter les enregistrements dans toutes les tables principales
SELECT 
    'placement_tests' as table_name, COUNT(*) as count FROM placement_tests
UNION ALL
SELECT 'placement_test_objectives', COUNT(*) FROM placement_test_objectives
UNION ALL
SELECT 'placement_test_questions', COUNT(*) FROM placement_test_questions
UNION ALL
SELECT 'placement_test_sessions', COUNT(*) FROM placement_test_sessions
UNION ALL
SELECT 'placement_test_results', COUNT(*) FROM placement_test_results
UNION ALL
SELECT 'student_placement_levels', COUNT(*) FROM student_placement_levels
UNION ALL
SELECT 'teachers', COUNT(*) FROM teachers
UNION ALL
SELECT 'h5p_test_results', COUNT(*) FROM h5p_test_results
UNION ALL
SELECT 'teacher_h5p_tests', COUNT(*) FROM teacher_h5p_tests;

-- ================================================================
-- 2. TESTS DE PLACEMENT
-- ================================================================

-- Obtenir tous les tests actifs
SELECT 
    id,
    subject,
    level,
    level_display_name,
    max_questions,
    passing_threshold,
    objectives_count,
    is_active
FROM placement_tests
WHERE is_active = true
ORDER BY subject, level;

-- Obtenir les tests avec le nombre de questions réelles
SELECT 
    pt.id,
    pt.subject,
    pt.level,
    pt.level_display_name,
    pt.max_questions as max_questions_configured,
    COUNT(ptq.id) as actual_questions_count,
    pt.objectives_count
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.level_display_name, pt.max_questions, pt.objectives_count
ORDER BY pt.subject, pt.level;

-- Tests par matière avec statistiques
SELECT 
    subject,
    COUNT(*) as nombre_tests,
    SUM(max_questions) as total_questions,
    AVG(passing_threshold) as seuil_moyen,
    SUM(objectives_count) as total_objectifs
FROM placement_tests
WHERE is_active = true
GROUP BY subject
ORDER BY subject;

-- ================================================================
-- 3. OBJECTIFS PÉDAGOGIQUES
-- ================================================================

-- Obtenir tous les objectifs d'un test spécifique
SELECT 
    pto.objective_number,
    pto.title,
    pto.description,
    pto.questions_count,
    pto.passing_threshold,
    COUNT(ptq.id) as actual_questions
FROM placement_test_objectives pto
LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
WHERE pto.test_id = 2  -- Maths Débutant
GROUP BY pto.id, pto.objective_number, pto.title, pto.description, 
         pto.questions_count, pto.passing_threshold
ORDER BY pto.objective_number;

-- Tous les objectifs par matière
SELECT 
    pt.subject,
    pt.level,
    pto.objective_number,
    pto.title,
    pto.questions_count
FROM placement_test_objectives pto
JOIN placement_tests pt ON pto.test_id = pt.id
ORDER BY pt.subject, pt.level, pto.objective_number;

-- ================================================================
-- 4. QUESTIONS
-- ================================================================

-- Obtenir toutes les questions d'un test
SELECT 
    ptq.id,
    ptq.question_number,
    pto.title as objective_title,
    ptq.question_text,
    ptq.question_type,
    ptq.correct_answer,
    ptq.difficulty_level,
    ptq.time_limit_seconds,
    ptq.points
FROM placement_test_questions ptq
JOIN placement_test_objectives pto ON ptq.objective_id = pto.id
WHERE ptq.test_id = 2  -- Maths Débutant
ORDER BY ptq.question_number;

-- Questions avec leurs options (pour les QCM)
SELECT 
    ptq.id,
    ptq.question_number,
    ptq.question_text,
    ptq.options,
    ptq.correct_answer
FROM placement_test_questions ptq
WHERE ptq.test_id = 2 AND ptq.question_type = 'multiple_choice'
ORDER BY ptq.question_number;

-- Statistiques des questions par matière et niveau
SELECT 
    pt.subject,
    pt.level,
    COUNT(ptq.id) as nombre_questions,
    AVG(ptq.time_limit_seconds) as temps_moyen,
    SUM(ptq.points) as points_totaux
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;

-- ================================================================
-- 5. SESSIONS DE TEST
-- ================================================================

-- Toutes les sessions actives
SELECT 
    pts.id,
    pts.student_id,
    pts.subject,
    pts.starting_level,
    pts.current_level,
    pts.tests_completed,
    pts.total_time_spent,
    pts.session_start,
    EXTRACT(EPOCH FROM (NOW() - pts.session_start))/60 as duree_minutes
FROM placement_test_sessions pts
WHERE pts.session_status = 'active'
ORDER BY pts.session_start DESC;

-- Sessions complétées avec résultats
SELECT 
    pts.id,
    pts.student_id,
    pts.subject,
    pts.starting_level,
    pts.final_level,
    pts.tests_completed,
    pts.total_time_spent / 60 as temps_total_minutes,
    pts.session_start,
    pts.session_end,
    EXTRACT(EPOCH FROM (pts.session_end - pts.session_start))/60 as duree_reelle_minutes
FROM placement_test_sessions pts
WHERE pts.session_status = 'completed'
ORDER BY pts.session_end DESC;

-- Statistiques des sessions par matière
SELECT 
    subject,
    session_status,
    COUNT(*) as nombre_sessions,
    AVG(tests_completed) as moy_tests_completes,
    AVG(total_time_spent / 60) as moy_temps_minutes
FROM placement_test_sessions
GROUP BY subject, session_status
ORDER BY subject, session_status;

-- Sessions d'un étudiant spécifique
SELECT 
    pts.id,
    pts.subject,
    pts.starting_level,
    pts.current_level,
    pts.final_level,
    pts.session_status,
    pts.tests_completed,
    pts.session_start
FROM placement_test_sessions pts
WHERE pts.student_id = 1
ORDER BY pts.session_start DESC;

-- ================================================================
-- 6. RÉSULTATS DES TESTS
-- ================================================================

-- Tous les résultats avec détails
SELECT 
    ptr.id,
    ptr.student_id,
    pt.subject,
    pt.level,
    ptr.total_questions,
    ptr.correct_answers,
    ptr.score_percentage,
    ptr.passed,
    ptr.objectives_passed,
    ptr.objectives_failed,
    ptr.time_spent / 60 as temps_minutes,
    ptr.test_date
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
ORDER BY ptr.test_date DESC;

-- Résultats d'une session spécifique
SELECT 
    ptr.id,
    pt.subject,
    pt.level,
    ptr.score_percentage,
    ptr.passed,
    ptr.objectives_passed || '/' || (ptr.objectives_passed + ptr.objectives_failed) as objectifs,
    ptr.time_spent / 60 as temps_minutes
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
WHERE ptr.session_id = 4
ORDER BY ptr.test_date;

-- Statistiques de réussite par matière
SELECT 
    pt.subject,
    COUNT(*) as total_tests,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as tests_reussis,
    ROUND(AVG(ptr.score_percentage), 2) as score_moyen,
    ROUND(AVG(ptr.time_spent / 60), 2) as temps_moyen_minutes
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject
ORDER BY pt.subject;

-- Statistiques de réussite par niveau
SELECT 
    pt.subject,
    pt.level,
    COUNT(*) as total_tests,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as tests_reussis,
    ROUND(AVG(ptr.score_percentage), 2) as score_moyen,
    ROUND(AVG(ptr.objectives_passed), 2) as moy_objectifs_reussis
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;

-- Résultats d'un étudiant spécifique
SELECT 
    ptr.id,
    pt.subject,
    pt.level,
    ptr.score_percentage,
    ptr.passed,
    ptr.test_date
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
WHERE ptr.student_id = 4
ORDER BY ptr.test_date DESC;

-- ================================================================
-- 7. NIVEAUX VALIDÉS DES ÉTUDIANTS
-- ================================================================

-- Niveaux actuels de tous les étudiants
SELECT 
    student_id,
    subject,
    level,
    level_display_name,
    placement_date,
    session_id
FROM student_placement_levels
WHERE is_current = true
ORDER BY student_id, subject;

-- Historique des niveaux d'un étudiant
SELECT 
    spl.subject,
    spl.level,
    spl.level_display_name,
    spl.placement_date,
    spl.is_current
FROM student_placement_levels spl
WHERE spl.student_id = 1
ORDER BY spl.subject, spl.placement_date DESC;

-- Statistiques des niveaux par matière
SELECT 
    subject,
    level,
    COUNT(*) as nombre_etudiants
FROM student_placement_levels
WHERE is_current = true
GROUP BY subject, level
ORDER BY subject, level;

-- ================================================================
-- 8. PARCOURS COMPLET D'UN ÉTUDIANT
-- ================================================================

-- Vue complète du parcours d'un étudiant dans une matière
WITH student_tests AS (
    SELECT 
        ptr.id,
        ptr.student_id,
        pt.subject,
        pt.level,
        ptr.score_percentage,
        ptr.passed,
        ptr.test_date,
        ROW_NUMBER() OVER (PARTITION BY ptr.student_id, pt.subject ORDER BY ptr.test_date) as test_number
    FROM placement_test_results ptr
    JOIN placement_tests pt ON ptr.test_id = pt.id
    WHERE ptr.student_id = 4  -- Remplacer par l'ID de l'étudiant
)
SELECT 
    test_number,
    subject,
    level,
    score_percentage,
    passed,
    test_date
FROM student_tests
ORDER BY test_date;

-- ================================================================
-- 9. ENSEIGNANTS
-- ================================================================

-- Tous les enseignants
SELECT 
    id,
    user_id,
    first_name,
    last_name,
    subject,
    grade_level,
    school,
    created_at
FROM teachers
ORDER BY last_name, first_name;

-- Enseignants par matière
SELECT 
    subject,
    COUNT(*) as nombre_enseignants
FROM teachers
GROUP BY subject
ORDER BY subject;

-- ================================================================
-- 10. TESTS H5P
-- ================================================================

-- Tous les tests H5P créés
SELECT 
    id,
    teacher_id,
    test_id,
    titre,
    matiere,
    niveau,
    nombre_questions,
    duree_minutes,
    is_published,
    is_active,
    total_attempts,
    average_score,
    created_at
FROM teacher_h5p_tests
ORDER BY created_at DESC;

-- Résultats H5P par étudiant
SELECT 
    student_id,
    matiere,
    niveau,
    score,
    max_score,
    percentage,
    tarl_level,
    completed_at
FROM h5p_test_results
ORDER BY completed_at DESC;

-- Statistiques H5P par matière
SELECT 
    matiere,
    niveau,
    COUNT(*) as nombre_resultats,
    AVG(percentage) as score_moyen,
    AVG(duration_seconds / 60) as temps_moyen_minutes
FROM h5p_test_results
GROUP BY matiere, niveau
ORDER BY matiere, niveau;

-- ================================================================
-- 11. RAPPORTS AVANCÉS
-- ================================================================

-- Rapport complet: Tests disponibles avec leur contenu
SELECT 
    pt.id as test_id,
    pt.subject,
    pt.level,
    pt.level_display_name,
    pt.is_active,
    COUNT(DISTINCT pto.id) as nombre_objectifs,
    COUNT(DISTINCT ptq.id) as nombre_questions,
    SUM(ptq.points) as points_totaux,
    pt.passing_threshold
FROM placement_tests pt
LEFT JOIN placement_test_objectives pto ON pt.id = pto.test_id
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.level_display_name, 
         pt.is_active, pt.passing_threshold
ORDER BY pt.subject, pt.level;

-- Rapport: Progression des étudiants
SELECT 
    pts.student_id,
    pts.subject,
    pts.starting_level,
    pts.final_level,
    pts.tests_completed,
    ROUND(AVG(ptr.score_percentage), 2) as score_moyen,
    pts.session_status,
    pts.total_time_spent / 60 as temps_total_minutes
FROM placement_test_sessions pts
LEFT JOIN placement_test_results ptr ON pts.id = ptr.session_id
GROUP BY pts.id, pts.student_id, pts.subject, pts.starting_level, 
         pts.final_level, pts.tests_completed, pts.session_status, pts.total_time_spent
ORDER BY pts.student_id, pts.subject;

-- Rapport: Performance par objectif (pour un test donné)
SELECT 
    pto.objective_number,
    pto.title,
    pto.questions_count,
    COUNT(ptq.id) as nombre_questions_creees,
    ROUND(AVG(ptq.points), 2) as points_moyens,
    ROUND(AVG(ptq.time_limit_seconds), 2) as temps_moyen_secondes
FROM placement_test_objectives pto
LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
WHERE pto.test_id = 2  -- Maths Débutant
GROUP BY pto.id, pto.objective_number, pto.title, pto.questions_count
ORDER BY pto.objective_number;

-- Rapport: Tests les plus difficiles
SELECT 
    pt.subject,
    pt.level,
    COUNT(ptr.id) as nombre_tentatives,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as reussites,
    ROUND(AVG(ptr.score_percentage), 2) as score_moyen,
    ROUND(100.0 * SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) / COUNT(ptr.id), 2) as taux_reussite
FROM placement_tests pt
LEFT JOIN placement_test_results ptr ON pt.id = ptr.test_id
GROUP BY pt.id, pt.subject, pt.level
HAVING COUNT(ptr.id) > 0
ORDER BY taux_reussite ASC;

-- ================================================================
-- 12. REQUÊTES D'ANALYSE TEMPORELLE
-- ================================================================

-- Sessions par jour
SELECT 
    DATE(session_start) as date,
    COUNT(*) as nombre_sessions,
    SUM(CASE WHEN session_status = 'completed' THEN 1 ELSE 0 END) as sessions_completees
FROM placement_test_sessions
GROUP BY DATE(session_start)
ORDER BY date DESC;

-- Tests passés par jour
SELECT 
    DATE(test_date) as date,
    subject,
    COUNT(*) as nombre_tests,
    AVG(score_percentage) as score_moyen
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY DATE(test_date), subject
ORDER BY date DESC, subject;

-- Temps moyen passé par niveau
SELECT 
    pt.subject,
    pt.level,
    COUNT(ptr.id) as nombre_tests,
    ROUND(AVG(ptr.time_spent / 60), 2) as temps_moyen_minutes,
    MIN(ptr.time_spent / 60) as temps_min_minutes,
    MAX(ptr.time_spent / 60) as temps_max_minutes
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;

-- ================================================================
-- 13. REQUÊTES DE MAINTENANCE
-- ================================================================

-- Vérifier l'intégrité: Tests sans questions
SELECT 
    pt.id,
    pt.subject,
    pt.level,
    pt.max_questions,
    COUNT(ptq.id) as actual_questions
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.max_questions
HAVING COUNT(ptq.id) = 0;

-- Vérifier l'intégrité: Objectifs sans questions
SELECT 
    pto.id,
    pt.subject,
    pt.level,
    pto.title,
    pto.questions_count,
    COUNT(ptq.id) as actual_questions
FROM placement_test_objectives pto
JOIN placement_tests pt ON pto.test_id = pt.id
LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
GROUP BY pto.id, pt.subject, pt.level, pto.title, pto.questions_count
HAVING COUNT(ptq.id) != pto.questions_count;

-- Vérifier l'intégrité: Sessions sans résultats
SELECT 
    pts.id,
    pts.student_id,
    pts.subject,
    pts.session_status,
    pts.tests_completed,
    COUNT(ptr.id) as actual_results
FROM placement_test_sessions pts
LEFT JOIN placement_test_results ptr ON pts.id = ptr.session_id
GROUP BY pts.id, pts.student_id, pts.subject, pts.session_status, pts.tests_completed
HAVING pts.tests_completed > 0 AND COUNT(ptr.id) = 0;

-- Nettoyer les anciennes sessions actives (> 24h)
-- ATTENTION: Cette requête modifie les données
-- UPDATE placement_test_sessions
-- SET session_status = 'expired'
-- WHERE session_status = 'active' 
--   AND session_start < NOW() - INTERVAL '24 hours';

-- ================================================================
-- 14. EXPORT DE DONNÉES
-- ================================================================

-- Export CSV: Liste complète des tests
COPY (
    SELECT 
        pt.id,
        pt.subject,
        pt.level,
        pt.level_display_name,
        COUNT(ptq.id) as nombre_questions,
        pt.passing_threshold,
        pt.is_active
    FROM placement_tests pt
    LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
    GROUP BY pt.id, pt.subject, pt.level, pt.level_display_name, 
             pt.passing_threshold, pt.is_active
    ORDER BY pt.subject, pt.level
) TO '/tmp/tests_placement.csv' WITH CSV HEADER;

-- Export CSV: Résultats des étudiants
-- COPY (
--     SELECT 
--         ptr.student_id,
--         pt.subject,
--         pt.level,
--         ptr.score_percentage,
--         ptr.passed,
--         ptr.test_date
--     FROM placement_test_results ptr
--     JOIN placement_tests pt ON ptr.test_id = pt.id
--     ORDER BY ptr.student_id, ptr.test_date
-- ) TO '/tmp/resultats_etudiants.csv' WITH CSV HEADER;

-- ================================================================
-- FIN DES REQUÊTES
-- ================================================================

