-- ============================================================================
-- VÉRIFICATION RAPIDE : Questions CE6 disponibles
-- ============================================================================

\c tarl_assessments;

\echo ''
\echo '╔══════════════════════════════════════════════════════════════╗'
\echo '║  VÉRIFICATION DES QUESTIONS CE6                             ║'
\echo '╚══════════════════════════════════════════════════════════════╝'
\echo ''

-- 1. Vérifier les tests CE6
\echo '📊 TESTS CE6 DISPONIBLES:'
\echo '─────────────────────────────────────────────────────────────'
SELECT 
    id,
    subject,
    level,
    test_name,
    duration_minutes,
    is_active,
    (SELECT COUNT(*) FROM questions WHERE test_id = placement_tests.id) as nb_questions
FROM placement_tests 
WHERE level = 'CE6'
ORDER BY subject;

\echo ''
\echo '📝 DÉTAIL DES QUESTIONS PAR TEST CE6:'
\echo '─────────────────────────────────────────────────────────────'

-- 2. Compter les questions par test
SELECT 
    pt.id as test_id,
    pt.subject,
    pt.test_name,
    COUNT(q.id) as total_questions,
    COUNT(CASE WHEN q.difficulty_level = 'FACILE' THEN 1 END) as faciles,
    COUNT(CASE WHEN q.difficulty_level = 'MOYENNE' THEN 1 END) as moyennes,
    COUNT(CASE WHEN q.difficulty_level = 'DIFFICILE' THEN 1 END) as difficiles
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE pt.level = 'CE6'
GROUP BY pt.id, pt.subject, pt.test_name
ORDER BY pt.subject;

\echo ''
\echo '🎯 PREMIER ÉCHANTILLON DE QUESTIONS CE6 MATHS:'
\echo '─────────────────────────────────────────────────────────────'

-- 3. Montrer quelques questions CE6 Maths
SELECT 
    q.id,
    o.title as objectif,
    LEFT(q.question_text, 60) as question,
    q.difficulty_level,
    q.question_type
FROM questions q
JOIN objectives o ON o.id = q.objective_id
JOIN placement_tests pt ON pt.id = o.placement_test_id
WHERE pt.level = 'CE6' AND pt.subject = 'maths'
ORDER BY q.id
LIMIT 5;

\echo ''
\echo '✅ Vérification terminée!'
\echo ''


