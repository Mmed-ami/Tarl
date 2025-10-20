-- Vérifier l'état des questions CE6
SELECT 
    pt.subject as matiere,
    pt.id as test_id,
    COUNT(*) as total_questions,
    SUM(CASE WHEN q.is_active = TRUE THEN 1 ELSE 0 END) as actives,
    SUM(CASE WHEN q.is_active = FALSE OR q.is_active IS NULL THEN 1 ELSE 0 END) as inactives
FROM questions q 
JOIN objectives o ON q.objective_id = o.id 
JOIN placement_tests pt ON o.placement_test_id = pt.id
WHERE pt.level = 'CE6'
GROUP BY pt.subject, pt.id
ORDER BY pt.subject;

