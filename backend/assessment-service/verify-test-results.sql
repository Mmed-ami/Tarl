-- ================================================
-- Script de vérification des résultats de tests
-- ================================================

\echo '=========================================='
\echo '1. Vérification des tests disponibles'
\echo '=========================================='
SELECT id, name, subject, level, is_active, created_at
FROM placement_tests
ORDER BY created_at DESC
LIMIT 5;

\echo ''
\echo '=========================================='
\echo '2. Résumés des tests complétés'
\echo '=========================================='
SELECT 
    trs.id,
    trs.student_id,
    trs.test_id,
    trs.subject,
    trs.level,
    trs.score_global,
    trs.total_questions,
    trs.correct_answers,
    trs.total_errors,
    trs.recommended_level,
    trs.completed_at,
    trs.created_at
FROM test_result_summary trs
ORDER BY trs.created_at DESC
LIMIT 10;

\echo ''
\echo '=========================================='
\echo '3. Détails des réponses (5 dernières)'
\echo '=========================================='
SELECT 
    sad.id,
    sad.student_id,
    sad.test_id,
    sad.question_id,
    sad.objective_code,
    sad.is_correct,
    sad.student_answer,
    sad.correct_answer,
    sad.difficulty_level,
    sad.error_type,
    sad.time_spent_seconds,
    sad.created_at
FROM student_answer_details sad
ORDER BY sad.created_at DESC
LIMIT 5;

\echo ''
\echo '=========================================='
\echo '4. Statistiques globales'
\echo '=========================================='
SELECT 
    COUNT(*) as total_tests_soumis,
    COUNT(DISTINCT student_id) as nombre_etudiants,
    ROUND(AVG(score_global), 2) as score_moyen,
    MIN(score_global) as score_min,
    MAX(score_global) as score_max
FROM test_result_summary;

\echo ''
\echo '=========================================='
\echo '5. Dernier test soumis (détails complets)'
\echo '=========================================='
SELECT 
    trs.id as result_id,
    trs.student_id,
    trs.test_id,
    trs.subject,
    trs.level,
    trs.score_global,
    trs.score_easy as score_facile,
    trs.score_medium as score_moyenne,
    trs.score_hard as score_difficile,
    trs.total_questions,
    trs.correct_answers,
    trs.total_errors,
    trs.total_time_seconds,
    trs.average_time_per_question,
    trs.recommended_level,
    trs.dominant_error_type,
    trs.objectifs_maitrises,
    trs.objectifs_a_renforcer,
    trs.completed_at,
    trs.created_at
FROM test_result_summary trs
ORDER BY trs.created_at DESC
LIMIT 1;

\echo ''
\echo '=========================================='
\echo '6. Questions avec erreurs (dernier test)'
\echo '=========================================='
SELECT 
    sad.question_id,
    sad.objective_code,
    sad.student_answer,
    sad.correct_answer,
    sad.difficulty_level,
    sad.error_type,
    sad.error_analysis
FROM student_answer_details sad
WHERE sad.is_correct = false
  AND sad.test_id = (SELECT test_id FROM test_result_summary ORDER BY created_at DESC LIMIT 1)
  AND sad.student_id = (SELECT student_id FROM test_result_summary ORDER BY created_at DESC LIMIT 1)
ORDER BY sad.question_id;

\echo ''
\echo '=========================================='
\echo 'Vérification terminée!'
\echo '=========================================='

