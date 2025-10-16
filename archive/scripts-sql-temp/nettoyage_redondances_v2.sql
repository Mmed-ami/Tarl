-- ============================================================================
-- NETTOYAGE DES REDONDANCES DANS LA BASE TARL_ASSESSMENTS  
-- ============================================================================
-- Date : 12 octobre 2025
-- Version : 2 (corrected)
-- ============================================================================

BEGIN;

-- Vérification avant suppression
SELECT 'diagnostic_tests', COUNT(*) FROM diagnostic_tests
UNION ALL SELECT 'diagnostic_domains', COUNT(*) FROM diagnostic_domains
UNION ALL SELECT 'diagnostic_questions', COUNT(*) FROM diagnostic_questions
UNION ALL SELECT 'placement_test_domains (migré)', COUNT(*) FROM placement_test_domains;

-- ÉTAPE 1 : Supprimer les anciennes tables diagnostiques (migrées)
DROP TABLE IF EXISTS diagnostic_questions CASCADE;
DROP TABLE IF EXISTS diagnostic_domains CASCADE;
DROP TABLE IF EXISTS diagnostic_tests CASCADE;

-- ÉTAPE 2 : Supprimer les tables génériques inutilisées
DROP TABLE IF EXISTS test_sessions CASCADE;
DROP TABLE IF EXISTS test_results CASCADE;
DROP TABLE IF EXISTS student_responses CASCADE;

-- ÉTAPE 3 : Nettoyer les vues obsolètes
DROP VIEW IF EXISTS v_session_summary CASCADE;
DROP VIEW IF EXISTS v_diagnostic_results CASCADE;

-- ÉTAPE 4 : Documenter les tables conservées
COMMENT ON TABLE student_levels IS 
'Table générique pour suivre les niveaux actuels des étudiants. Complémentaire à student_placement_levels.';

COMMENT ON TABLE student_placement_levels IS 
'Table spécialisée pour les niveaux validés par les tests de placement avec informations enrichies.';

-- ÉTAPE 5 : Créer une vue unifiée
CREATE OR REPLACE VIEW v_student_all_levels AS
SELECT 
    'placement'::text as source,
    student_id,
    subject,
    level,
    level_display_name as display_name,
    placement_date as date,
    is_current
FROM student_placement_levels
UNION ALL
SELECT 
    'generic'::text as source,
    student_id,
    subject,
    level,
    level as display_name,
    last_updated as date,
    true as is_current
FROM student_levels;

-- Résumé final
SELECT 
    'Tables totales (sans backup)' as statistic,
    COUNT(*)::text as value
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND table_name NOT LIKE 'backup_%';

COMMIT;

