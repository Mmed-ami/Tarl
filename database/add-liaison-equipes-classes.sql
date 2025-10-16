-- ============================================================================
-- CRÉATION DE LA LIAISON EXPLICITE ENTRE ÉQUIPES ET CLASSES
-- Description: Ajoute une FK directe de classes vers level_teams
-- Date: 11 Octobre 2025
-- ============================================================================

\c tarl_users

\echo ''
\echo '=========================================='
\echo 'LIAISON ÉQUIPES ↔ CLASSES'
\echo '=========================================='
\echo ''

-- ============================================================================
-- ÉTAPE 1: Ajouter la colonne level_team_id dans la table classes
-- ============================================================================

\echo '[1/5] Ajout de la colonne level_team_id dans classes...'

-- Vérifier si la colonne existe déjà
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'classes' AND column_name = 'level_team_id'
    ) THEN
        ALTER TABLE classes ADD COLUMN level_team_id BIGINT;
        RAISE NOTICE 'Colonne level_team_id ajoutée';
    ELSE
        RAISE NOTICE 'Colonne level_team_id existe déjà';
    END IF;
END $$;

-- ============================================================================
-- ÉTAPE 2: Mettre à jour les liaisons existantes
-- ============================================================================

\echo '[2/5] Mise à jour automatique des liaisons existantes...'

-- Associer chaque classe à son équipe pédagogique via le niveau
UPDATE classes c
SET level_team_id = lt.id,
    updated_at = CURRENT_TIMESTAMP
FROM level_teams lt
WHERE c.level = lt.level
  AND lt.academic_year = '2024-2025';

-- Afficher le résultat
SELECT 
    COUNT(*) as "Classes mises à jour",
    COUNT(DISTINCT level) as "Niveaux traités"
FROM classes
WHERE level_team_id IS NOT NULL;

-- ============================================================================
-- ÉTAPE 3: Ajouter les contraintes
-- ============================================================================

\echo '[3/5] Ajout des contraintes et Foreign Key...'

-- Ajouter la Foreign Key vers level_teams
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.table_constraints 
        WHERE constraint_name = 'fk_classes_level_team'
    ) THEN
        ALTER TABLE classes
        ADD CONSTRAINT fk_classes_level_team
        FOREIGN KEY (level_team_id) 
        REFERENCES level_teams(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE;
        RAISE NOTICE 'Foreign Key ajoutée';
    ELSE
        RAISE NOTICE 'Foreign Key existe déjà';
    END IF;
END $$;

-- Créer un index pour les performances
CREATE INDEX IF NOT EXISTS idx_classes_level_team 
ON classes(level_team_id);

\echo '   ✓ Foreign Key créée: classes.level_team_id → level_teams.id'
\echo '   ✓ Index créé: idx_classes_level_team'

-- ============================================================================
-- ÉTAPE 4: Créer un trigger pour maintenir la cohérence automatiquement
-- ============================================================================

\echo '[4/5] Création du trigger de synchronisation automatique...'

-- Fonction trigger pour synchroniser automatiquement
CREATE OR REPLACE FUNCTION sync_class_level_team()
RETURNS TRIGGER AS $$
BEGIN
    -- Quand on crée ou modifie une classe, associer automatiquement l'équipe
    IF (TG_OP = 'INSERT' OR TG_OP = 'UPDATE') AND NEW.level IS NOT NULL THEN
        -- Trouver l'équipe correspondante
        SELECT id INTO NEW.level_team_id
        FROM level_teams
        WHERE level = NEW.level
          AND academic_year = '2024-2025'
        LIMIT 1;
        
        IF NEW.level_team_id IS NULL THEN
            RAISE WARNING 'Aucune équipe trouvée pour le niveau %', NEW.level;
        END IF;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Créer le trigger
DROP TRIGGER IF EXISTS trigger_sync_class_level_team ON classes;
CREATE TRIGGER trigger_sync_class_level_team
    BEFORE INSERT OR UPDATE OF level ON classes
    FOR EACH ROW
    EXECUTE FUNCTION sync_class_level_team();

\echo '   ✓ Trigger créé: Synchronisation automatique classes ↔ équipes'

-- ============================================================================
-- ÉTAPE 5: Créer des vues enrichies
-- ============================================================================

\echo '[5/5] Création des vues enrichies...'

-- Vue complète: Classes avec leurs équipes pédagogiques
CREATE OR REPLACE VIEW view_classes_with_teams AS
SELECT 
    -- Informations classe
    c.id as class_id,
    c.class_name,
    c.level,
    c.group_number,
    c.max_students,
    c.current_students,
    c.academic_year,
    
    -- Informations équipe
    lt.id as team_id,
    lt.level as team_level,
    
    -- Enseignants
    t_math.id as math_teacher_id,
    t_math.first_name || ' ' || t_math.last_name as prof_maths,
    u_math.email as email_maths,
    
    t_french.id as french_teacher_id,
    t_french.first_name || ' ' || t_french.last_name as prof_francais,
    u_french.email as email_francais,
    
    t_arabic.id as arabic_teacher_id,
    t_arabic.first_name || ' ' || t_arabic.last_name as prof_arabe,
    u_arabic.email as email_arabe,
    
    -- Statistiques élèves
    COUNT(DISTINCT s.user_id) as nombre_eleves_actuels,
    ROUND((COUNT(DISTINCT s.user_id)::decimal / NULLIF(c.max_students, 0) * 100), 1) as taux_remplissage
    
FROM classes c
LEFT JOIN level_teams lt ON c.level_team_id = lt.id
LEFT JOIN teachers t_math ON lt.math_teacher_id = t_math.id
LEFT JOIN teachers t_french ON lt.french_teacher_id = t_french.id
LEFT JOIN teachers t_arabic ON lt.arabic_teacher_id = t_arabic.id
LEFT JOIN users u_math ON t_math.user_id = u_math.id
LEFT JOIN users u_french ON t_french.user_id = u_french.id
LEFT JOIN users u_arabic ON t_arabic.user_id = u_arabic.id
LEFT JOIN students s ON c.id = s.class_id
GROUP BY 
    c.id, c.class_name, c.level, c.group_number, c.max_students, 
    c.current_students, c.academic_year,
    lt.id, lt.level,
    t_math.id, t_math.first_name, t_math.last_name, u_math.email,
    t_french.id, t_french.first_name, t_french.last_name, u_french.email,
    t_arabic.id, t_arabic.first_name, t_arabic.last_name, u_arabic.email
ORDER BY c.level, c.group_number;

COMMENT ON VIEW view_classes_with_teams IS 'Vue complète des classes avec leurs équipes pédagogiques et enseignants';

-- Vue simplifiée pour dashboard
CREATE OR REPLACE VIEW view_classes_summary AS
SELECT 
    c.class_name,
    c.level,
    COUNT(DISTINCT s.user_id) as nb_eleves,
    c.max_students,
    t_math.first_name || ' ' || t_math.last_name as prof_maths,
    t_french.first_name || ' ' || t_french.last_name as prof_francais,
    t_arabic.first_name || ' ' || t_arabic.last_name as prof_arabe
FROM classes c
LEFT JOIN level_teams lt ON c.level_team_id = lt.id
LEFT JOIN teachers t_math ON lt.math_teacher_id = t_math.id
LEFT JOIN teachers t_french ON lt.french_teacher_id = t_french.id
LEFT JOIN teachers t_arabic ON lt.arabic_teacher_id = t_arabic.id
LEFT JOIN students s ON c.id = s.class_id
GROUP BY 
    c.id, c.class_name, c.level, c.max_students,
    t_math.first_name, t_math.last_name,
    t_french.first_name, t_french.last_name,
    t_arabic.first_name, t_arabic.last_name
ORDER BY c.level, c.class_name;

COMMENT ON VIEW view_classes_summary IS 'Vue résumé des classes avec enseignants (dashboard)';

\echo '   ✓ Vue créée: view_classes_with_teams'
\echo '   ✓ Vue créée: view_classes_summary'

-- ============================================================================
-- AFFICHAGE DES RÉSULTATS
-- ============================================================================

\echo ''
\echo '=========================================='
\echo 'LIAISON CRÉÉE AVEC SUCCÈS !'
\echo '=========================================='
\echo ''

-- Statistiques de liaison
\echo '📊 STATISTIQUES DE LIAISON:'
\echo ''

SELECT 
    lt.level as "Niveau",
    COUNT(c.id) as "Nb Classes",
    STRING_AGG(c.class_name, ', ' ORDER BY c.class_name) as "Classes",
    t_math.first_name || ' ' || t_math.last_name as "Prof Maths",
    t_french.first_name || ' ' || t_french.last_name as "Prof Français",
    t_arabic.first_name || ' ' || t_arabic.last_name as "Prof Arabe"
FROM level_teams lt
LEFT JOIN classes c ON lt.id = c.level_team_id
LEFT JOIN teachers t_math ON lt.math_teacher_id = t_math.id
LEFT JOIN teachers t_french ON lt.french_teacher_id = t_french.id
LEFT JOIN teachers t_arabic ON lt.arabic_teacher_id = t_arabic.id
WHERE lt.academic_year = '2024-2025'
GROUP BY 
    lt.level, lt.id,
    t_math.first_name, t_math.last_name,
    t_french.first_name, t_french.last_name,
    t_arabic.first_name, t_arabic.last_name
ORDER BY lt.level;

\echo ''
\echo '✅ Configuration terminée !'
\echo '   - Colonne level_team_id ajoutée à classes'
\echo '   - Foreign Key créée: classes → level_teams'
\echo '   - Trigger de synchronisation automatique créé'
\echo '   - 2 vues enrichies créées'
\echo ''

-- Vérification finale
\echo '🔍 VÉRIFICATION FINALE:'
SELECT 
    COUNT(*) as "Total classes",
    COUNT(level_team_id) as "Classes liées",
    COUNT(*) - COUNT(level_team_id) as "Classes non liées"
FROM classes;

\echo ''
\echo '📋 Pour consulter les liaisons:'
\echo '   SELECT * FROM view_classes_summary;'
\echo ''
\echo '📋 Pour consulter les détails complets:'
\echo '   SELECT * FROM view_classes_with_teams;'
\echo ''

