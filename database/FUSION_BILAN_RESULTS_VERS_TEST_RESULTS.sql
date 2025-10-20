-- ============================================================================
-- FUSION DE bilan_results VERS test_results
-- Migration des données et suppression de la table dupliquée
-- ============================================================================

\c tarl_assessments

\echo '======================================================================='
\echo '🔄 FUSION: bilan_results → test_results'
\echo '======================================================================='

-- ============================================================================
-- ÉTAPE 1: Vérifier l'état actuel
-- ============================================================================
\echo ''
\echo '📊 État AVANT la migration:'
\echo ''

SELECT 'bilan_results' as table_name, COUNT(*) as nb_lignes FROM bilan_results
UNION ALL
SELECT 'test_results', COUNT(*) FROM test_results;

-- ============================================================================
-- ÉTAPE 2: Migrer les données de bilan_results vers test_results
-- ============================================================================
\echo ''
\echo '🔄 Migration des données en cours...'
\echo ''

INSERT INTO test_results (
    -- IDs et références
    session_id,
    student_id,
    test_id,
    subject,
    level,
    
    -- Scores globaux
    score_global,
    total_questions,
    correct_answers,
    pourcentage_reussite,
    total_errors,
    
    -- Scores par difficulté
    score_facile,
    score_moyenne,
    score_difficile,
    nombre_faciles_correctes,
    nombre_moyennes_correctes,
    nombre_difficiles_correctes,
    total_faciles,
    total_moyennes,
    total_difficiles,
    
    -- Analyse par objectifs (JSON)
    questions_avec_erreurs,
    performance_par_objectif,
    objectifs_maitrises,
    objectifs_a_renforcer,
    
    -- Temps
    total_time_seconds,
    average_time_per_question,
    temps_par_difficulte,
    
    -- Dates
    test_date,
    completed_at,
    created_at,
    updated_at,
    
    -- Statut
    completed
)
SELECT 
    -- IDs et références
    br.session_id,
    br.student_id,
    br.test_id,
    br.subject,
    br.level,
    
    -- Scores globaux
    br.pourcentage_reussite as score_global,
    br.nombre_total_questions as total_questions,
    br.nombre_reponses_correctes as correct_answers,
    br.pourcentage_reussite,
    br.nombre_erreurs as total_errors,
    
    -- Scores par difficulté
    br.score_facile,
    br.score_moyenne,
    br.score_difficile,
    br.nombre_faciles_correctes,
    br.nombre_moyennes_correctes,
    br.nombre_difficiles_correctes,
    br.total_faciles,
    br.total_moyennes,
    br.total_difficiles,
    
    -- Analyse par objectifs (JSON)
    br.questions_avec_erreurs,
    br.performance_par_objectif,
    br.objectifs_maitrises,
    br.objectifs_a_renforcer,
    
    -- Temps
    br.temps_total_secondes as total_time_seconds,
    br.temps_moyen_par_question as average_time_per_question,
    br.temps_par_difficulte,
    
    -- Dates
    br.date_test as test_date,
    br.completed_at,
    br.created_at,
    br.updated_at,
    
    -- Statut (par défaut true car les données sont dans bilan_results)
    true as completed
FROM bilan_results br
WHERE NOT EXISTS (
    -- Éviter les doublons si le script est exécuté plusieurs fois
    SELECT 1 FROM test_results tr WHERE tr.session_id = br.session_id
);

-- Afficher le nombre de lignes migrées
\echo ''
\echo '✅ Migration terminée!'
\echo ''

SELECT 
    (SELECT COUNT(*) FROM test_results) as lignes_migrees,
    (SELECT COUNT(*) FROM bilan_results) as lignes_sources;

-- ============================================================================
-- ÉTAPE 3: Vérifier l'intégrité des données
-- ============================================================================
\echo ''
\echo '🔍 Vérification de l\'intégrité...'
\echo ''

-- Comparer les données clés
SELECT 
    'test_results' as table_source,
    tr.id,
    tr.student_id,
    tr.test_id,
    tr.score_global,
    tr.total_questions,
    tr.correct_answers,
    tr.total_time_seconds
FROM test_results tr
UNION ALL
SELECT 
    'bilan_results',
    br.id,
    br.student_id,
    br.test_id,
    br.pourcentage_reussite,
    br.nombre_total_questions,
    br.nombre_reponses_correctes,
    br.temps_total_secondes
FROM bilan_results br
ORDER BY table_source, id;

-- ============================================================================
-- ÉTAPE 4: Créer une vue de compatibilité (optionnelle)
-- ============================================================================
\echo ''
\echo '🔗 Création d\'une vue de compatibilité...'
\echo ''

-- Vue qui émule bilan_results pour la compatibilité avec l'ancien code
CREATE OR REPLACE VIEW bilan_results_view AS
SELECT 
    id,
    student_id,
    session_id,
    test_id,
    subject,
    level,
    correct_answers as nombre_reponses_correctes,
    total_questions as nombre_total_questions,
    pourcentage_reussite,
    questions_avec_erreurs,
    total_errors as nombre_erreurs,
    score_facile,
    score_moyenne,
    score_difficile,
    nombre_faciles_correctes,
    nombre_moyennes_correctes,
    nombre_difficiles_correctes,
    total_faciles,
    total_moyennes,
    total_difficiles,
    performance_par_objectif,
    objectifs_maitrises,
    objectifs_a_renforcer,
    total_time_seconds as temps_total_secondes,
    average_time_per_question as temps_moyen_par_question,
    temps_par_difficulte,
    test_date as date_test,
    completed_at,
    created_at,
    updated_at
FROM test_results;

\echo '✅ Vue bilan_results_view créée'

-- ============================================================================
-- ÉTAPE 5: (OPTIONNEL) Supprimer l'ancienne table bilan_results
-- ============================================================================
\echo ''
\echo '⚠️  ATTENTION: Décommentez les lignes suivantes pour supprimer bilan_results'
\echo '⚠️  Assurez-vous que tout fonctionne avant de faire cela!'
\echo ''

-- DROP TABLE IF EXISTS bilan_results CASCADE;
-- \echo '✅ Table bilan_results supprimée'

-- ============================================================================
-- ÉTAPE 6: État final
-- ============================================================================
\echo ''
\echo '======================================================================='
\echo '📊 État APRÈS la migration:'
\echo '======================================================================='

SELECT 'test_results' as table_name, COUNT(*) as nb_lignes FROM test_results
UNION ALL
SELECT 'bilan_results', COUNT(*) FROM bilan_results
UNION ALL
SELECT 'bilan_results_view (vue)', COUNT(*) FROM bilan_results_view;

-- ============================================================================
-- RÉSUMÉ
-- ============================================================================
\echo ''
\echo '======================================================================='
\echo '✅ MIGRATION TERMINÉE AVEC SUCCÈS'
\echo '======================================================================='
\echo ''
\echo 'Actions effectuées:'
\echo '  1. ✅ Données migrées de bilan_results vers test_results'
\echo '  2. ✅ Vue de compatibilité bilan_results_view créée'
\echo '  3. ⚠️  Table bilan_results conservée (à supprimer manuellement)'
\echo ''
\echo 'Prochaines étapes recommandées:'
\echo '  1. Tester l''application avec test_results'
\echo '  2. Mettre à jour le code pour utiliser test_results'
\echo '  3. Supprimer bilan_results quand prêt (décommenter ÉTAPE 5)'
\echo ''
\echo '======================================================================='

