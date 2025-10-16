-- ============================================
-- IMPORT GLOBAL DE TOUS LES TESTS CE6
-- ============================================
-- Ce script importe tous les tests de positionnement
-- pour le niveau CE6 (6ème année primaire) :
-- - Mathématiques (20 questions, 6 objectifs)
-- - Français (20 questions, 6 objectifs)
-- - Arabe (20 questions, 6 objectifs)
-- ============================================

\echo ''
\echo '╔════════════════════════════════════════════════╗'
\echo '║   IMPORT DES TESTS DE POSITIONNEMENT CE6      ║'
\echo '╚════════════════════════════════════════════════╝'
\echo ''

-- Import CE6 Mathématiques
\echo '📐 Import CE6 Mathématiques...'
\i import_test_ce6_maths_complete.sql
\echo ''

-- Import CE6 Français
\echo '📝 Import CE6 Français...'
\i import_test_ce6_francais_complete.sql
\echo ''

-- Import CE6 Arabe
\echo '📖 Import CE6 Arabe...'
\i import_test_ce6_arabe_complete.sql
\echo ''

-- Vérification finale
\echo ''
\echo '╔════════════════════════════════════════════════╗'
\echo '║          VÉRIFICATION FINALE                   ║'
\echo '╚════════════════════════════════════════════════╝'
\echo ''

-- Compter les tests importés
SELECT 
    '📊 TESTS CRÉÉS' as "Status",
    COUNT(*) as "Nombre"
FROM placement_tests 
WHERE level = 'ce6';

-- Compter les objectifs
SELECT 
    '🎯 OBJECTIFS CRÉÉS' as "Status",
    COUNT(*) as "Nombre"
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.level = 'ce6';

-- Compter les questions
SELECT 
    '❓ QUESTIONS CRÉÉES' as "Status",
    COUNT(*) as "Nombre"
FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6';

-- Détails par matière
\echo ''
\echo '📋 DÉTAILS PAR MATIÈRE:'
SELECT 
    t.subject as "Matière",
    t.level_display_name as "Niveau",
    COUNT(DISTINCT o.id) as "Objectifs",
    COUNT(DISTINCT q.id) as "Questions",
    t.duration_minutes as "Durée (min)",
    CASE WHEN t.is_active THEN '✓ Actif' ELSE '✗ Inactif' END as "Statut"
FROM placement_tests t
LEFT JOIN placement_test_objectives o ON t.id = o.test_id
LEFT JOIN placement_test_questions q ON t.id = q.test_id
WHERE t.level = 'ce6'
GROUP BY t.id, t.subject, t.level_display_name, t.duration_minutes, t.is_active
ORDER BY t.subject;

\echo ''
\echo '╔════════════════════════════════════════════════╗'
\echo '║              ✅ IMPORT TERMINÉ                 ║'
\echo '╚════════════════════════════════════════════════╝'
\echo ''
\echo '🎉 Tous les tests CE6 ont été importés avec succès!'
\echo ''
\echo '📌 Prochaines étapes :'
\echo '   1. Démarrer le backend : mvn spring-boot:run'
\echo '   2. Démarrer le frontend : npm start'
\echo '   3. Aller sur http://localhost:3001/dashboard/tests'
\echo '   4. Sélectionner CE6 et voir les 3 matières!'
\echo ''

