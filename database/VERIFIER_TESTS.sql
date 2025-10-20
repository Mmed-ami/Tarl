-- ============================================================================
-- VÉRIFICATION DES TESTS DANS LA BASE DE DONNÉES
-- ============================================================================

\c tarl_assessments;

\echo ''
\echo '═══════════════════════════════════════════════════════════════════'
\echo '  📊 VÉRIFICATION DES TESTS PLACEMENT'
\echo '═══════════════════════════════════════════════════════════════════'
\echo ''

-- 1. Vérifier les tests de placement (placement_tests)
SELECT 
    level,
    subject,
    level_display_name,
    max_questions,
    duration_minutes,
    is_active,
    created_at::date as created
FROM placement_tests 
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY level, subject;

\echo ''
\echo '═══════════════════════════════════════════════════════════════════'
\echo '  🎯 VÉRIFICATION DES OBJECTIFS (OBJECTIVES)'
\echo '═══════════════════════════════════════════════════════════════════'
\echo ''

-- 2. Compter les objectifs par test
SELECT 
    pt.level,
    pt.subject,
    COUNT(o.id) as nb_objectifs
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
WHERE pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
GROUP BY pt.level, pt.subject
ORDER BY pt.level, pt.subject;

\echo ''
\echo '═══════════════════════════════════════════════════════════════════'
\echo '  ❓ VÉRIFICATION DES QUESTIONS'
\echo '═══════════════════════════════════════════════════════════════════'
\echo ''

-- 3. Compter les questions par test
SELECT 
    pt.level,
    pt.subject,
    COUNT(q.id) as nb_questions
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
GROUP BY pt.level, pt.subject
ORDER BY pt.level, pt.subject;

\echo ''
\echo '═══════════════════════════════════════════════════════════════════'
\echo '  📈 RÉSUMÉ GLOBAL'
\echo '═══════════════════════════════════════════════════════════════════'
\echo ''

-- 4. Résumé global
SELECT 
    COUNT(DISTINCT pt.id) as total_tests,
    COUNT(DISTINCT o.id) as total_objectifs,
    COUNT(q.id) as total_questions
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE pt.level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');

\echo ''
\echo '═══════════════════════════════════════════════════════════════════'
\echo '  ✅ VÉRIFICATION TERMINÉE'
\echo '═══════════════════════════════════════════════════════════════════'
\echo ''
\echo 'ATTENDU POUR CE6 :'
\echo '  - 3 tests (maths, français, arabe)'
\echo '  - ~18 objectifs (6 par test)'
\echo '  - ~60 questions (20 par test)'
\echo ''
\echo 'ATTENDU TOTAL (CE1-CE6) :'
\echo '  - 18 tests (6 niveaux × 3 matières)'
\echo '  - ~108 objectifs'
\echo '  - ~360 questions minimum'
\echo ''

