-- ============================================================================
-- SUPPRESSION DES ANCIENNES TABLES TARL_ASSESSMENTS
-- ============================================================================
-- Ce script supprime les 15 tables redondantes de l'ancien système
-- à exécuter dans la base de données tarl_assessments
-- ============================================================================

\c tarl_assessments;

-- Affichage du message de début
DO $$
BEGIN
    RAISE NOTICE '🗑️  DÉBUT DE LA SUPPRESSION DES ANCIENNES TABLES...';
END $$;

-- ============================================================================
-- SYSTÈME 1 : Tables standard (5 tables)
-- ============================================================================

-- Suppression des tables avec CASCADE pour supprimer les dépendances
DROP TABLE IF EXISTS assessment_questions CASCADE;
DROP TABLE IF EXISTS assessments CASCADE;
DROP TABLE IF EXISTS test_sessions CASCADE;
DROP TABLE IF EXISTS test_results CASCADE;
DROP TABLE IF EXISTS student_levels CASCADE;

DO $$
BEGIN
    RAISE NOTICE '✅ Système 1 : 5 tables standard supprimées';
END $$;

-- ============================================================================
-- SYSTÈME 2 : Tables de tests de positionnement (6 tables)
-- ============================================================================

DROP TABLE IF EXISTS placement_test_results CASCADE;
DROP TABLE IF EXISTS placement_test_sessions CASCADE;
DROP TABLE IF EXISTS student_placement_levels CASCADE;
DROP TABLE IF EXISTS placement_test_questions CASCADE;
DROP TABLE IF EXISTS placement_test_objectives CASCADE;
DROP TABLE IF EXISTS placement_tests CASCADE;

DO $$
BEGIN
    RAISE NOTICE '✅ Système 2 : 6 tables de positionnement supprimées';
END $$;

-- ============================================================================
-- SYSTÈME 3 : Tables de tests de positionnement alternatifs (4 tables)
-- ============================================================================

DROP TABLE IF EXISTS positionnement_test_results CASCADE;
DROP TABLE IF EXISTS positionnement_test_questions CASCADE;
DROP TABLE IF EXISTS positionnement_tests CASCADE;
DROP TABLE IF EXISTS positionnement_test_criteria CASCADE;

DO $$
BEGIN
    RAISE NOTICE '✅ Système 3 : 4 tables alternatives supprimées';
END $$;

-- ============================================================================
-- Suppression des vues et fonctions liées
-- ============================================================================

DROP VIEW IF EXISTS positionnement_test_stats CASCADE;
DROP FUNCTION IF EXISTS calculate_recommended_level(VARCHAR, DECIMAL) CASCADE;
DROP FUNCTION IF EXISTS update_updated_at_column() CASCADE;

DO $$
BEGIN
    RAISE NOTICE '✅ Vues et fonctions supprimées';
END $$;

-- ============================================================================
-- Message de confirmation
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ SUPPRESSION TERMINÉE AVEC SUCCÈS !';
    RAISE NOTICE '   - 15 tables supprimées';
    RAISE NOTICE '   - Vues et fonctions nettoyées';
    RAISE NOTICE '   - Base de données prête pour le nouveau schéma';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

