-- ============================================================================
-- NETTOYAGE DES REDONDANCES DANS LA BASE TARL_ASSESSMENTS
-- ============================================================================
-- Date : 12 octobre 2025
-- Objectif : Supprimer les tables redondantes après la fusion
-- 
-- TABLES À SUPPRIMER :
-- 1. diagnostic_tests, diagnostic_domains, diagnostic_questions (migrées)
-- 2. test_sessions, test_results (vides et inutilisées)
-- 3. student_responses (générique, inutilisée)
--
-- TABLES CONSERVÉES :
-- - student_levels ET student_placement_levels (complémentaires, pas identiques)
-- - backup_* (garder temporairement pour sécurité)
-- ============================================================================

BEGIN;

-- ============================================================================
-- VÉRIFICATION AVANT SUPPRESSION
-- ============================================================================

DO $$
DECLARE
    diag_tests_count INTEGER;
    diag_domains_count INTEGER;
    diag_questions_count INTEGER;
    migrated_domains_count INTEGER;
BEGIN
    -- Compter les anciennes tables diagnostiques
    SELECT COUNT(*) INTO diag_tests_count FROM diagnostic_tests;
    SELECT COUNT(*) INTO diag_domains_count FROM diagnostic_domains;
    SELECT COUNT(*) INTO diag_questions_count FROM diagnostic_questions;
    
    -- Compter les nouvelles tables
    SELECT COUNT(*) INTO migrated_domains_count FROM placement_test_domains;
    
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'VÉRIFICATION AVANT NETTOYAGE';
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'Anciennes tables diagnostiques :';
    RAISE NOTICE '  - diagnostic_tests : % entrées', diag_tests_count;
    RAISE NOTICE '  - diagnostic_domains : % entrées', diag_domains_count;
    RAISE NOTICE '  - diagnostic_questions : % entrées', diag_questions_count;
    RAISE NOTICE '';
    RAISE NOTICE 'Nouvelles tables (migration) :';
    RAISE NOTICE '  - placement_test_domains : % entrées (inclut les % domaines migrés)', 
                 migrated_domains_count, diag_domains_count;
    RAISE NOTICE '';
    RAISE NOTICE 'Données bien migrées : %', 
                 CASE WHEN migrated_domains_count >= diag_domains_count THEN '✅ OUI' ELSE '❌ NON' END;
    RAISE NOTICE '============================================================================';
END $$;

-- ============================================================================
-- ÉTAPE 1 : SUPPRIMER LES ANCIENNES TABLES DIAGNOSTIQUES
-- ============================================================================
-- Ces tables ont été remplacées par le système placement_tests enrichi

RAISE NOTICE 'ÉTAPE 1 : Suppression des anciennes tables diagnostiques...';

-- Supprimer les questions diagnostiques
DROP TABLE IF EXISTS diagnostic_questions CASCADE;

-- Supprimer les domaines diagnostiques  
DROP TABLE IF EXISTS diagnostic_domains CASCADE;

-- Supprimer les tests diagnostiques
DROP TABLE IF EXISTS diagnostic_tests CASCADE;

RAISE NOTICE '✅ Tables diagnostiques supprimées';

-- ============================================================================
-- ÉTAPE 2 : SUPPRIMER LES TABLES GÉNÉRIQUES INUTILISÉES
-- ============================================================================

RAISE NOTICE 'ÉTAPE 2 : Suppression des tables génériques inutilisées...';

-- test_sessions : vide et remplacée par placement_test_sessions
DROP TABLE IF EXISTS test_sessions CASCADE;

-- test_results : générique, remplacée par placement_test_results
DROP TABLE IF EXISTS test_results CASCADE;

-- student_responses : générique, peu utilisée
DROP TABLE IF EXISTS student_responses CASCADE;

RAISE NOTICE '✅ Tables génériques supprimées';

-- ============================================================================
-- ÉTAPE 3 : DOCUMENTER LES TABLES CONSERVÉES
-- ============================================================================

-- student_levels : Table générique pour tracking des niveaux (conservée)
COMMENT ON TABLE student_levels IS 
'Table générique pour suivre les niveaux actuels des étudiants. 
Complémentaire à student_placement_levels qui est spécifique aux tests de placement.';

-- student_placement_levels : Table spécialisée (conservée)
COMMENT ON TABLE student_placement_levels IS 
'Table spécialisée pour les niveaux validés par les tests de placement. 
Contient des informations enrichies : session_id, placement_date, is_current, etc.
Complémentaire à student_levels qui est plus générique.';

-- ============================================================================
-- ÉTAPE 4 : NETTOYER LES VUES OBSOLÈTES
-- ============================================================================

-- Supprimer les vues qui pourraient référencer les anciennes tables
DROP VIEW IF EXISTS v_session_summary CASCADE;
DROP VIEW IF EXISTS v_diagnostic_results CASCADE;

RAISE NOTICE '✅ Vues obsolètes supprimées';

-- ============================================================================
-- ÉTAPE 5 : CRÉER DES VUES UTILES
-- ============================================================================

-- Vue pour voir tous les niveaux des étudiants (les deux tables)
CREATE OR REPLACE VIEW v_student_all_levels AS
SELECT 
    'placement' as source,
    student_id,
    subject,
    level,
    level_display_name as display_name,
    placement_date as date,
    is_current
FROM student_placement_levels
UNION ALL
SELECT 
    'generic' as source,
    student_id,
    subject,
    level,
    level as display_name,
    last_updated as date,
    true as is_current
FROM student_levels;

COMMENT ON VIEW v_student_all_levels IS 
'Vue unifiée de tous les niveaux étudiants (placement + générique)';

-- ============================================================================
-- RÉSUMÉ FINAL
-- ============================================================================

DO $$
DECLARE
    total_tables INTEGER;
    placement_tables INTEGER;
    h5p_tables INTEGER;
    ia_tables INTEGER;
    general_tables INTEGER;
BEGIN
    SELECT COUNT(*) INTO total_tables 
    FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_type = 'BASE TABLE'
    AND table_name NOT LIKE 'backup_%';
    
    SELECT COUNT(*) INTO placement_tables
    FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_type = 'BASE TABLE'
    AND table_name LIKE 'placement_%';
    
    SELECT COUNT(*) INTO h5p_tables
    FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_type = 'BASE TABLE'
    AND (table_name LIKE '%h5p%' OR table_name LIKE 'teacher_%');
    
    SELECT COUNT(*) INTO ia_tables
    FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_type = 'BASE TABLE'
    AND (table_name LIKE 'ai_%' OR table_name LIKE '%progression' OR table_name LIKE 'recommended%');
    
    RAISE NOTICE '';
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'NETTOYAGE TERMINÉ AVEC SUCCÈS';
    RAISE NOTICE '============================================================================';
    RAISE NOTICE 'Structure finale :';
    RAISE NOTICE '  - Total tables : %', total_tables;
    RAISE NOTICE '  - Système placement : % tables', placement_tables;
    RAISE NOTICE '  - Système H5P : % tables', h5p_tables;
    RAISE NOTICE '  - Système IA : % tables', ia_tables;
    RAISE NOTICE '';
    RAISE NOTICE 'Tables supprimées :';
    RAISE NOTICE '  ❌ diagnostic_tests';
    RAISE NOTICE '  ❌ diagnostic_domains';
    RAISE NOTICE '  ❌ diagnostic_questions';
    RAISE NOTICE '  ❌ test_sessions';
    RAISE NOTICE '  ❌ test_results';
    RAISE NOTICE '  ❌ student_responses';
    RAISE NOTICE '';
    RAISE NOTICE 'Tables conservées (complémentaires) :';
    RAISE NOTICE '  ✅ student_levels (générique)';
    RAISE NOTICE '  ✅ student_placement_levels (spécialisée)';
    RAISE NOTICE '';
    RAISE NOTICE 'Tables backup conservées temporairement :';
    RAISE NOTICE '  ⏳ backup_placement_tests_20251012';
    RAISE NOTICE '  ⏳ backup_placement_test_objectives_20251012';
    RAISE NOTICE '  ⏳ backup_placement_test_questions_20251012';
    RAISE NOTICE '  (À supprimer après validation complète)';
    RAISE NOTICE '============================================================================';
END $$;

COMMIT;

-- ============================================================================
-- POUR SUPPRIMER LES BACKUPS APRÈS VALIDATION (optionnel)
-- ============================================================================
-- Décommenter ces lignes une fois la validation complète :
--
-- DROP TABLE IF EXISTS backup_placement_tests_20251012;
-- DROP TABLE IF EXISTS backup_placement_test_objectives_20251012;
-- DROP TABLE IF EXISTS backup_placement_test_questions_20251012;

-- ============================================================================
-- POUR ANNULER (SI NÉCESSAIRE)
-- ============================================================================
-- ROLLBACK;

