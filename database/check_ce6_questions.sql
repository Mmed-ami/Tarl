-- Vérifier les questions CE6

\echo 'Test CE6 Maths (ID 1):'
SELECT 
    COUNT(*) as total_questions,
    SUM(CASE WHEN q.is_active THEN 1 ELSE 0 END) as active_questions,
    SUM(CASE WHEN NOT q.is_active THEN 1 ELSE 0 END) as inactive_questions
FROM questions q 
JOIN objectives o ON q.objective_id = o.id 
WHERE o.placement_test_id = 1;

\echo ''
\echo 'Détail des questions par is_active:'
SELECT 
    q.is_active,
    COUNT(*) as count
FROM questions q 
JOIN objectives o ON q.objective_id = o.id 
WHERE o.placement_test_id = 1
GROUP BY q.is_active;

\echo ''
\echo 'Liste des 10 premières questions:'
SELECT 
    q.id,
    q.question_text,
    q.is_active,
    o.code as objective_code
FROM questions q 
JOIN objectives o ON q.objective_id = o.id 
WHERE o.placement_test_id = 1
ORDER BY q.id
LIMIT 10;

