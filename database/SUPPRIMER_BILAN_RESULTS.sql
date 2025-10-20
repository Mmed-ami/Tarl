-- ============================================================================
-- SUPPRESSION DE LA TABLE bilan_results (après fusion vers test_results)
-- ⚠️  ATTENTION: Cette action est IRRÉVERSIBLE !
-- ============================================================================

\c tarl_assessments

\echo '======================================================================='
\echo '⚠️  SUPPRESSION DE bilan_results'
\echo '======================================================================='
\echo ''
\echo 'ATTENTION: Cette action va supprimer définitivement la table bilan_results'
\echo 'Les données ont été migrées vers test_results'
\echo 'Une vue de compatibilité bilan_results_view est disponible'
\echo ''

-- Vérifier l'état avant suppression
\echo '📊 État AVANT suppression:'
\echo ''

SELECT 
    'test_results' as table_name, 
    COUNT(*) as nb_lignes,
    'Données migrées ici' as statut
FROM test_results
UNION ALL
SELECT 
    'bilan_results', 
    COUNT(*),
    'À supprimer' as statut
FROM bilan_results;

\echo ''
\echo '🗑️  Suppression en cours...'
\echo ''

-- Supprimer la table
DROP TABLE IF EXISTS bilan_results CASCADE;

\echo '✅ Table bilan_results supprimée avec succès'
\echo ''

-- Vérifier que la vue existe toujours
\echo '🔍 Vérification de la vue de compatibilité:'
\echo ''

SELECT 
    schemaname, 
    viewname, 
    definition 
FROM pg_views 
WHERE viewname = 'bilan_results_view';

\echo ''
\echo '📊 État APRÈS suppression:'
\echo ''

SELECT 'test_results' as table_name, COUNT(*) as nb_lignes FROM test_results
UNION ALL
SELECT 'bilan_results_view (vue)', COUNT(*) FROM bilan_results_view;

\echo ''
\echo '======================================================================='
\echo '✅ SUPPRESSION TERMINÉE'
\echo '======================================================================='
\echo ''
\echo 'Résumé:'
\echo '  ✅ Table bilan_results supprimée'
\echo '  ✅ Données conservées dans test_results'
\echo '  ✅ Vue bilan_results_view toujours disponible'
\echo ''
\echo '⚠️  Note: Mettez à jour votre code applicatif pour utiliser test_results'
\echo ''

