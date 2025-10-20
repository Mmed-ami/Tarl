-- Vérification des questions sans objectif
\echo '=========================================='
\echo 'Questions SANS objectif (problème potentiel)'
\echo '=========================================='

SELECT 
    q.id,
    q.question_text,
    q.objective_id,
    q.difficulty_level,
    q.question_type
FROM questions q
WHERE q.objective_id IS NULL
ORDER BY q.id
LIMIT 10;

\echo ''
\echo '=========================================='
\echo 'Statistiques'
\echo '=========================================='

SELECT 
    COUNT(*) as total_questions,
    COUNT(objective_id) as questions_avec_objectif,
    COUNT(*) - COUNT(objective_id) as questions_sans_objectif
FROM questions;

\echo ''
\echo '=========================================='
\echo 'Questions du test ID=6 sans objectif'
\echo '=========================================='

SELECT 
    q.id,
    q.question_text,
    q.objective_id,
    o.id as obj_id_check
FROM questions q
LEFT JOIN objectives o ON q.objective_id = o.id
WHERE o.placement_test_id = 6
  AND q.objective_id IS NULL
LIMIT 10;

