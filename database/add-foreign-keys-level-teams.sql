-- ============================================================================
-- AJOUT DES FOREIGN KEYS À LA TABLE level_teams
-- Description: Garantit l'intégrité référentielle avec la table teachers
-- Date: 16 Octobre 2025
-- ============================================================================

\c tarl_users

\echo ''
\echo '=========================================='
\echo 'AJOUT FOREIGN KEYS - level_teams'
\echo '=========================================='
\echo ''

-- ============================================================================
-- ÉTAPE 1: Vérifier les données existantes
-- ============================================================================

\echo '[1/4] Vérification des données existantes...'
\echo ''

-- Vérifier les enseignants référencés qui n'existent pas
\echo '🔍 Enseignants Math référencés mais inexistants:'
SELECT lt.id, lt.level, lt.math_teacher_id
FROM level_teams lt
WHERE lt.math_teacher_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM teachers t WHERE t.id = lt.math_teacher_id);

\echo '🔍 Enseignants Français référencés mais inexistants:'
SELECT lt.id, lt.level, lt.french_teacher_id
FROM level_teams lt
WHERE lt.french_teacher_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM teachers t WHERE t.id = lt.french_teacher_id);

\echo '🔍 Enseignants Arabe référencés mais inexistants:'
SELECT lt.id, lt.level, lt.arabic_teacher_id
FROM level_teams lt
WHERE lt.arabic_teacher_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM teachers t WHERE t.id = lt.arabic_teacher_id);

-- ============================================================================
-- ÉTAPE 2: Nettoyer les données invalides
-- ============================================================================

\echo ''
\echo '[2/4] Nettoyage des références invalides...'

-- Mettre à NULL les références invalides
UPDATE level_teams
SET math_teacher_id = NULL
WHERE math_teacher_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM teachers t WHERE t.id = math_teacher_id);

UPDATE level_teams
SET french_teacher_id = NULL
WHERE french_teacher_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM teachers t WHERE t.id = french_teacher_id);

UPDATE level_teams
SET arabic_teacher_id = NULL
WHERE arabic_teacher_id IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM teachers t WHERE t.id = arabic_teacher_id);

\echo '   ✓ Références invalides nettoyées'

-- ============================================================================
-- ÉTAPE 3: Ajouter les Foreign Keys
-- ============================================================================

\echo ''
\echo '[3/4] Ajout des Foreign Keys...'

-- FK pour math_teacher_id
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE constraint_name = 'fk_level_teams_math_teacher'
          AND table_name = 'level_teams'
    ) THEN
        ALTER TABLE level_teams
        ADD CONSTRAINT fk_level_teams_math_teacher
        FOREIGN KEY (math_teacher_id) 
        REFERENCES teachers(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE;
        RAISE NOTICE '✓ FK ajoutée: math_teacher_id → teachers(id)';
    ELSE
        RAISE NOTICE '⚠ FK existe déjà: fk_level_teams_math_teacher';
    END IF;
END $$;

-- FK pour french_teacher_id
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE constraint_name = 'fk_level_teams_french_teacher'
          AND table_name = 'level_teams'
    ) THEN
        ALTER TABLE level_teams
        ADD CONSTRAINT fk_level_teams_french_teacher
        FOREIGN KEY (french_teacher_id) 
        REFERENCES teachers(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE;
        RAISE NOTICE '✓ FK ajoutée: french_teacher_id → teachers(id)';
    ELSE
        RAISE NOTICE '⚠ FK existe déjà: fk_level_teams_french_teacher';
    END IF;
END $$;

-- FK pour arabic_teacher_id
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE constraint_name = 'fk_level_teams_arabic_teacher'
          AND table_name = 'level_teams'
    ) THEN
        ALTER TABLE level_teams
        ADD CONSTRAINT fk_level_teams_arabic_teacher
        FOREIGN KEY (arabic_teacher_id) 
        REFERENCES teachers(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE;
        RAISE NOTICE '✓ FK ajoutée: arabic_teacher_id → teachers(id)';
    ELSE
        RAISE NOTICE '⚠ FK existe déjà: fk_level_teams_arabic_teacher';
    END IF;
END $$;

\echo ''
\echo '   ✓ Toutes les Foreign Keys ont été ajoutées'

-- ============================================================================
-- ÉTAPE 4: Créer une contrainte CHECK pour au moins 1 enseignant
-- ============================================================================

\echo ''
\echo '[4/4] Ajout de contrainte métier...'

-- S'assurer qu'au moins un enseignant est assigné
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE constraint_name = 'check_at_least_one_teacher'
          AND table_name = 'level_teams'
    ) THEN
        ALTER TABLE level_teams
        ADD CONSTRAINT check_at_least_one_teacher
        CHECK (
            math_teacher_id IS NOT NULL OR 
            french_teacher_id IS NOT NULL OR 
            arabic_teacher_id IS NOT NULL
        );
        RAISE NOTICE '✓ Contrainte ajoutée: au moins 1 enseignant requis';
    ELSE
        RAISE NOTICE '⚠ Contrainte existe déjà: check_at_least_one_teacher';
    END IF;
END $$;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

\echo ''
\echo '=========================================='
\echo '✅ VÉRIFICATION FINALE'
\echo '=========================================='
\echo ''

-- Lister toutes les contraintes de level_teams
\echo '📋 Contraintes sur level_teams:'
SELECT 
    con.conname as "Nom de la contrainte",
    CASE con.contype
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'c' THEN 'CHECK'
        WHEN 'u' THEN 'UNIQUE'
    END as "Type",
    pg_get_constraintdef(con.oid) as "Définition"
FROM pg_constraint con
JOIN pg_class rel ON rel.oid = con.conrelid
WHERE rel.relname = 'level_teams'
ORDER BY con.contype, con.conname;

\echo ''
\echo '=========================================='
\echo '✅ MIGRATION TERMINÉE AVEC SUCCÈS !'
\echo '=========================================='
\echo ''
\echo 'Modifications appliquées:'
\echo '  ✓ Foreign Key: math_teacher_id → teachers(id)'
\echo '  ✓ Foreign Key: french_teacher_id → teachers(id)'
\echo '  ✓ Foreign Key: arabic_teacher_id → teachers(id)'
\echo '  ✓ Contrainte: Au moins 1 enseignant requis'
\echo ''
\echo 'Politique ON DELETE: SET NULL'
\echo 'Politique ON UPDATE: CASCADE'
\echo ''

