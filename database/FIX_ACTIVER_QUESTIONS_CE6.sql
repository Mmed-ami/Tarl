-- ============================================================================
-- CORRECTIF : ACTIVER TOUTES LES QUESTIONS CE6
-- ============================================================================
-- Problème : Les questions CE6 ne sont pas toutes actives
-- Solution : Mettre is_active = TRUE pour toutes les questions CE6
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ACTIVATION DES QUESTIONS CE6                               ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- Vérifier l'état actuel
\echo '📊 ÉTAT ACTUEL DES QUESTIONS CE6 :'
SELECT 
    pt.subject as matiere,
    COUNT(*) as total_questions,
    SUM(CASE WHEN q.is_active THEN 1 ELSE 0 END) as actives,
    SUM(CASE WHEN NOT q.is_active OR q.is_active IS NULL THEN 1 ELSE 0 END) as inactives
FROM questions q 
JOIN objectives o ON q.objective_id = o.id 
JOIN placement_tests pt ON o.placement_test_id = pt.id
WHERE pt.level = 'CE6'
GROUP BY pt.subject
ORDER BY pt.subject;

\echo ''
\echo '🔧 ACTIVATION DE TOUTES LES QUESTIONS CE6...'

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
\echo ''
\echo '✅ ÉTAT APRÈS CORRECTION :'
SELECT 
    pt.subject as matiere,
    COUNT(*) as total_questions,
    SUM(CASE WHEN q.is_active THEN 1 ELSE 0 END) as actives,
    SUM(CASE WHEN NOT q.is_active OR q.is_active IS NULL THEN 1 ELSE 0 END) as inactives
FROM questions q 
JOIN objectives o ON q.objective_id = o.id 
JOIN placement_tests pt ON o.placement_test_id = pt.id
WHERE pt.level = 'CE6'
GROUP BY pt.subject
ORDER BY pt.subject;

\echo ''
\echo '🎉 TOUTES LES QUESTIONS CE6 SONT MAINTENANT ACTIVES !'
\echo ''

