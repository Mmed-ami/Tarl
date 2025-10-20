-- ============================================================================
-- CORRECTION DE LA TABLE test_results
-- ============================================================================
-- Ajouter les colonnes manquantes pour compatibilité avec l'entité Java
-- ============================================================================

\c tarl_assessments;

-- Ajouter les colonnes manquantes
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS completed BOOLEAN;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS dominant_error_type VARCHAR(100);
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS recommended_level VARCHAR(10);

-- Ajouter les colonnes en anglais (aliases des colonnes françaises)
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS score_easy DOUBLE PRECISION;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS score_medium DOUBLE PRECISION;
ALTER TABLE test_results ADD COLUMN IF NOT EXISTS score_hard DOUBLE PRECISION;

-- Copier les valeurs existantes
UPDATE test_results 
SET score_easy = score_facile,
    score_medium = score_moyenne,
    score_hard = score_difficile
WHERE score_easy IS NULL;

\echo '✅ Colonnes ajoutées à test_results!'
\d test_results

