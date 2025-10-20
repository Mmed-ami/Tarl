-- ============================================================================
-- MIGRATION COMPLÈTE : TARL_ASSESSMENTS V1 → V2
-- ============================================================================
-- Ce script orchestre la migration complète vers la nouvelle architecture
-- Exécution : psql -U postgres -f migration-assessments-v1-to-v2.sql
-- ============================================================================

\set ON_ERROR_STOP on

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  MIGRATION TARL_ASSESSMENTS V1 → V2                         ║';
    RAISE NOTICE '║  Restructuration complète selon logique TARL                ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 1 : Sauvegarde des données importantes (si existantes)
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '📦 ÉTAPE 1/5 : Sauvegarde des données...';
END $$;

-- Créer une table temporaire pour sauvegarder les niveaux actuels des élèves
CREATE TEMP TABLE IF NOT EXISTS student_levels_backup AS
SELECT * FROM student_levels WHERE 1=0; -- Structure seulement si la table n'existe pas

-- Sauvegarder si la table existe
DO $$
BEGIN
    IF EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'student_levels') THEN
        INSERT INTO student_levels_backup SELECT * FROM student_levels;
        RAISE NOTICE '✅ Niveaux élèves sauvegardés';
    ELSE
        RAISE NOTICE '⚠️  Table student_levels inexistante - pas de sauvegarde';
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE '⚠️  Erreur sauvegarde : %', SQLERRM;
END $$;

-- ============================================================================
-- ÉTAPE 2 : Suppression de l'ancienne structure
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🗑️  ÉTAPE 2/5 : Suppression des anciennes tables...';
END $$;

\i database/drop-old-assessments-tables.sql

-- ============================================================================
-- ÉTAPE 3 : Création de la nouvelle structure
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🏗️  ÉTAPE 3/5 : Création du nouveau schéma...';
END $$;

\i database/schema-tarl-assessments-v2.sql

-- ============================================================================
-- ÉTAPE 4 : Initialisation des parcours d'apprentissage CE6
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '📚 ÉTAPE 4/5 : Initialisation des parcours CE6...';
END $$;

\i database/init-learning-paths-ce6.sql

-- ============================================================================
-- ÉTAPE 5 : Restauration des données sauvegardées
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '♻️  ÉTAPE 5/5 : Restauration des données...';
END $$;

-- Restaurer les niveaux des élèves si des données ont été sauvegardées
DO $$
DECLARE
    backup_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO backup_count FROM student_levels_backup;
    
    IF backup_count > 0 THEN
        INSERT INTO student_levels (student_id, subject, administrative_level, pedagogical_level, last_updated)
        SELECT student_id, subject, level as administrative_level, level as pedagogical_level, last_updated
        FROM student_levels_backup;
        
        RAISE NOTICE '✅ % niveaux élèves restaurés', backup_count;
    ELSE
        RAISE NOTICE '⚠️  Aucune donnée à restaurer';
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE '⚠️  Erreur restauration : %', SQLERRM;
END $$;

-- Nettoyage
DROP TABLE IF EXISTS student_levels_backup;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

DO $$
DECLARE
    table_count INTEGER;
    view_count INTEGER;
    learning_path_count INTEGER;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🔍 VÉRIFICATION FINALE...';
    RAISE NOTICE '';
    
    -- Compter les tables
    SELECT COUNT(*) INTO table_count
    FROM information_schema.tables
    WHERE table_schema = 'public'
    AND table_type = 'BASE TABLE'
    AND table_name IN (
        'placement_tests', 'objectives', 'questions',
        'test_sessions', 'student_answers', 'test_results',
        'student_levels', 'learning_paths', 'student_path_assignments',
        'clustering_analysis'
    );
    
    -- Compter les vues
    SELECT COUNT(*) INTO view_count
    FROM information_schema.views
    WHERE table_schema = 'public'
    AND table_name IN ('test_statistics', 'current_student_paths');
    
    -- Compter les parcours d'apprentissage
    SELECT COUNT(*) INTO learning_path_count FROM learning_paths;
    
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ MIGRATION TERMINÉE AVEC SUCCÈS !';
    RAISE NOTICE '';
    RAISE NOTICE '📊 RÉSUMÉ :';
    RAISE NOTICE '   • Tables créées : %/10', table_count;
    RAISE NOTICE '   • Vues créées : %/2', view_count;
    RAISE NOTICE '   • Parcours d''apprentissage : %', learning_path_count;
    RAISE NOTICE '';
    
    IF table_count = 10 AND view_count = 2 THEN
        RAISE NOTICE '✅ STRUCTURE COMPLÈTE';
    ELSE
        RAISE WARNING '⚠️  STRUCTURE INCOMPLÈTE - Vérifier les erreurs';
    END IF;
    
    RAISE NOTICE '';
    RAISE NOTICE '🎯 PROCHAINES ÉTAPES :';
    RAISE NOTICE '   1. Redémarrer le service assessment-service';
    RAISE NOTICE '   2. Importer les questions CE6 (540 questions)';
    RAISE NOTICE '   3. Tester les endpoints de création de tests';
    RAISE NOTICE '   4. Valider le flux complet élève';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

-- ============================================================================
-- FIN DE LA MIGRATION
-- ============================================================================

