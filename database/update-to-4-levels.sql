-- =====================================================
-- Mise à jour vers 4 niveaux TARL (au lieu de 5)
-- Suppression du niveau "Pré-bases"
-- =====================================================

-- 1. Supprimer les données de test existantes
DELETE FROM student_levels;
DELETE FROM student_placement_levels;
DELETE FROM placement_test_results;
DELETE FROM placement_test_sessions;

-- 2. Supprimer les questions du niveau Pré-bases
DELETE FROM placement_test_questions WHERE test_id = (SELECT id FROM placement_tests WHERE level = 'pre_bases');

-- 3. Supprimer les objectifs du niveau Pré-bases
DELETE FROM placement_test_objectives WHERE test_id = (SELECT id FROM placement_tests WHERE level = 'pre_bases');

-- 4. Supprimer le test Pré-bases
DELETE FROM placement_tests WHERE level = 'pre_bases';

-- 5. Vérification
SELECT 
    '✅ Niveaux restants' as info,
    level_display_name as niveau,
    max_questions as questions
FROM placement_tests
ORDER BY 
    CASE level
        WHEN 'debutant' THEN 1
        WHEN 'intermediaire' THEN 2
        WHEN 'avance' THEN 3
        WHEN 'excellent' THEN 4
    END;

-- Statistiques
SELECT '📊 Total tests' as info, COUNT(*) as count FROM placement_tests;
SELECT '❓ Total questions' as info, COUNT(*) as count FROM placement_test_questions;
SELECT '🎯 Total objectifs' as info, COUNT(*) as count FROM placement_test_objectives;

RAISE NOTICE '✅ Mise à jour terminée: 4 niveaux TARL';

