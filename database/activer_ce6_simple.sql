\c tarl_assessments

-- Activer toutes les questions CE6
UPDATE questions 
SET is_active = TRUE
WHERE objective_id IN (
    SELECT o.id 
    FROM objectives o
    JOIN placement_tests pt ON o.placement_test_id = pt.id
    WHERE pt.level = 'CE6'
);

-- Vérifier le résultat
SELECT 
    'Maths CE6' as test,
    COUNT(*) as total,
    SUM(CASE WHEN is_active THEN 1 ELSE 0 END) as actives
FROM questions 
WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = 1
)
UNION ALL
SELECT 
    'Arabe CE6' as test,
    COUNT(*) as total,
    SUM(CASE WHEN is_active THEN 1 ELSE 0 END) as actives
FROM questions 
WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = 2
)
UNION ALL
SELECT 
    'Francais CE6' as test,
    COUNT(*) as total,
    SUM(CASE WHEN is_active THEN 1 ELSE 0 END) as actives
FROM questions 
WHERE objective_id IN (
    SELECT id FROM objectives WHERE placement_test_id = 3
);

