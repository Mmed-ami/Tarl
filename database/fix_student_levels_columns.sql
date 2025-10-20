-- ============================================================================
-- SCRIPT DE CORRECTION : student_levels - Incompatibilité colonnes
-- ============================================================================
-- Problème : L'entité Java StudentLevel ne correspondait pas au schéma BDD
-- Solution : Mise à jour des données existantes pour utiliser les 2 colonnes
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '🔧 CORRECTION DE LA TABLE student_levels...';
END $$;

-- Vérifier si la colonne "level" existe encore (ancienne structure)
DO $$
BEGIN
    IF EXISTS (
        SELECT 1 
        FROM information_schema.columns 
        WHERE table_name = 'student_levels' 
        AND column_name = 'level'
    ) THEN
        RAISE NOTICE '⚠️  Ancienne colonne "level" détectée - Migration nécessaire';
        
        -- Migrer les données de "level" vers "administrative_level"
        UPDATE student_levels 
        SET administrative_level = level 
        WHERE administrative_level IS NULL;
        
        -- Supprimer l'ancienne colonne
        ALTER TABLE student_levels DROP COLUMN IF EXISTS level;
        
        RAISE NOTICE '✅ Colonne "level" migrée vers "administrative_level"';
    ELSE
        RAISE NOTICE '✅ Structure déjà correcte (2 colonnes)';
    END IF;
END $$;

-- S'assurer que toutes les colonnes requises existent
DO $$
BEGIN
    -- Ajouter administrative_level si elle n'existe pas
    IF NOT EXISTS (
        SELECT 1 
        FROM information_schema.columns 
        WHERE table_name = 'student_levels' 
        AND column_name = 'administrative_level'
    ) THEN
        ALTER TABLE student_levels ADD COLUMN administrative_level VARCHAR(10) NOT NULL DEFAULT 'CE1';
        RAISE NOTICE '✅ Colonne administrative_level ajoutée';
    END IF;
    
    -- Ajouter pedagogical_level si elle n'existe pas
    IF NOT EXISTS (
        SELECT 1 
        FROM information_schema.columns 
        WHERE table_name = 'student_levels' 
        AND column_name = 'pedagogical_level'
    ) THEN
        ALTER TABLE student_levels ADD COLUMN pedagogical_level VARCHAR(10);
        RAISE NOTICE '✅ Colonne pedagogical_level ajoutée';
    END IF;
END $$;

-- Initialiser pedagogical_level à NULL pour tous les étudiants
-- (sera défini après qu'ils passent leur test de positionnement)
UPDATE student_levels 
SET pedagogical_level = NULL 
WHERE pedagogical_level IS NOT NULL 
  AND pedagogical_level = administrative_level;

DO $$
BEGIN
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ TABLE student_levels CORRIGÉE !';
    RAISE NOTICE '';
    RAISE NOTICE '📊 STRUCTURE FINALE :';
    RAISE NOTICE '   - student_id (ID de l''étudiant)';
    RAISE NOTICE '   - subject (matière)';
    RAISE NOTICE '   - administrative_level (niveau de classe réelle)';
    RAISE NOTICE '   - pedagogical_level (niveau basé sur les tests - NULL par défaut)';
    RAISE NOTICE '   - last_updated, created_at, updated_at';
    RAISE NOTICE '';
    RAISE NOTICE '🔍 LOGIQUE :';
    RAISE NOTICE '   - Level effectif = pedagogical_level si disponible';
    RAISE NOTICE '   - Sinon = administrative_level';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

-- Afficher un aperçu des données
SELECT 
    student_id,
    subject,
    administrative_level,
    pedagogical_level,
    CASE 
        WHEN pedagogical_level IS NOT NULL THEN pedagogical_level 
        ELSE administrative_level 
    END as level_effectif
FROM student_levels
ORDER BY student_id, subject
LIMIT 10;

