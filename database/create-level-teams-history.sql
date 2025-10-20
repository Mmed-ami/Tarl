-- ============================================================================
-- TABLE D'HISTORIQUE DES MODIFICATIONS DES ÉQUIPES
-- Description: Audit trail de toutes les modifications sur level_teams
-- Date: 16 Octobre 2025
-- ============================================================================

\c tarl_users

\echo ''
\echo '=========================================='
\echo 'CRÉATION TABLE HISTORIQUE ÉQUIPES'
\echo '=========================================='
\echo ''

-- ============================================================================
-- ÉTAPE 1: Créer la table d'historique
-- ============================================================================

\echo '[1/3] Création de la table level_team_history...'

-- Supprimer si elle existe
DROP TABLE IF EXISTS level_team_history CASCADE;

CREATE TABLE level_team_history (
    id BIGSERIAL PRIMARY KEY,
    
    -- Référence à l'équipe modifiée
    team_id BIGINT NOT NULL REFERENCES level_teams(id) ON DELETE CASCADE,
    level VARCHAR(10) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    
    -- Qui a fait la modification
    changed_by BIGINT REFERENCES users(id) ON DELETE SET NULL,
    changed_by_email VARCHAR(255),
    changed_by_role VARCHAR(50),
    
    -- Type de modification
    change_type VARCHAR(20) NOT NULL CHECK (change_type IN ('CREATE', 'UPDATE', 'DELETE')),
    
    -- Anciennes valeurs
    old_math_teacher_id BIGINT,
    old_french_teacher_id BIGINT,
    old_arabic_teacher_id BIGINT,
    
    -- Nouvelles valeurs
    new_math_teacher_id BIGINT,
    new_french_teacher_id BIGINT,
    new_arabic_teacher_id BIGINT,
    
    -- Métadonnées
    change_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    change_reason TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    
    -- Index sur les champs de recherche
    CONSTRAINT level_team_history_check_change_type 
        CHECK (change_type IN ('CREATE', 'UPDATE', 'DELETE'))
);

-- Index pour performances
CREATE INDEX idx_level_team_history_team_id ON level_team_history(team_id);
CREATE INDEX idx_level_team_history_changed_by ON level_team_history(changed_by);
CREATE INDEX idx_level_team_history_change_date ON level_team_history(change_date);
CREATE INDEX idx_level_team_history_level ON level_team_history(level);

COMMENT ON TABLE level_team_history IS 'Historique des modifications des équipes pédagogiques (audit trail)';
COMMENT ON COLUMN level_team_history.change_type IS 'Type de modification: CREATE, UPDATE, DELETE';
COMMENT ON COLUMN level_team_history.changed_by IS 'ID de l''utilisateur ayant effectué la modification';

\echo '   ✓ Table level_team_history créée'

-- ============================================================================
-- ÉTAPE 2: Créer un trigger automatique
-- ============================================================================

\echo ''
\echo '[2/3] Création du trigger automatique...'

-- Fonction trigger pour enregistrer automatiquement les changements
CREATE OR REPLACE FUNCTION log_level_team_changes()
RETURNS TRIGGER AS $$
BEGIN
    IF (TG_OP = 'INSERT') THEN
        INSERT INTO level_team_history (
            team_id, level, academic_year, 
            change_type,
            new_math_teacher_id, new_french_teacher_id, new_arabic_teacher_id,
            change_date
        ) VALUES (
            NEW.id, NEW.level, NEW.academic_year,
            'CREATE',
            NEW.math_teacher_id, NEW.french_teacher_id, NEW.arabic_teacher_id,
            CURRENT_TIMESTAMP
        );
        RETURN NEW;
        
    ELSIF (TG_OP = 'UPDATE') THEN
        -- Enregistrer uniquement si les enseignants ont changé
        IF (OLD.math_teacher_id IS DISTINCT FROM NEW.math_teacher_id OR
            OLD.french_teacher_id IS DISTINCT FROM NEW.french_teacher_id OR
            OLD.arabic_teacher_id IS DISTINCT FROM NEW.arabic_teacher_id) THEN
            
            INSERT INTO level_team_history (
                team_id, level, academic_year,
                change_type,
                old_math_teacher_id, old_french_teacher_id, old_arabic_teacher_id,
                new_math_teacher_id, new_french_teacher_id, new_arabic_teacher_id,
                change_date
            ) VALUES (
                NEW.id, NEW.level, NEW.academic_year,
                'UPDATE',
                OLD.math_teacher_id, OLD.french_teacher_id, OLD.arabic_teacher_id,
                NEW.math_teacher_id, NEW.french_teacher_id, NEW.arabic_teacher_id,
                CURRENT_TIMESTAMP
            );
        END IF;
        RETURN NEW;
        
    ELSIF (TG_OP = 'DELETE') THEN
        INSERT INTO level_team_history (
            team_id, level, academic_year,
            change_type,
            old_math_teacher_id, old_french_teacher_id, old_arabic_teacher_id,
            change_date
        ) VALUES (
            OLD.id, OLD.level, OLD.academic_year,
            'DELETE',
            OLD.math_teacher_id, OLD.french_teacher_id, OLD.arabic_teacher_id,
            CURRENT_TIMESTAMP
        );
        RETURN OLD;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Créer le trigger
DROP TRIGGER IF EXISTS trigger_log_level_team_changes ON level_teams;
CREATE TRIGGER trigger_log_level_team_changes
    AFTER INSERT OR UPDATE OR DELETE ON level_teams
    FOR EACH ROW
    EXECUTE FUNCTION log_level_team_changes();

\echo '   ✓ Trigger automatique créé'

-- ============================================================================
-- ÉTAPE 3: Créer des vues utiles pour l'historique
-- ============================================================================

\echo ''
\echo '[3/3] Création des vues d''historique...'

-- Vue enrichie avec noms des enseignants
CREATE OR REPLACE VIEW view_level_team_history AS
SELECT 
    h.id,
    h.team_id,
    h.level as niveau,
    h.academic_year as annee_scolaire,
    h.change_type as type_modification,
    h.change_date as date_modification,
    
    -- Utilisateur qui a fait la modification
    h.changed_by as user_id,
    h.changed_by_email as email,
    h.changed_by_role as role,
    
    -- Ancien enseignant Maths
    old_tm.first_name || ' ' || old_tm.last_name as ancien_prof_maths,
    -- Nouvel enseignant Maths
    new_tm.first_name || ' ' || new_tm.last_name as nouveau_prof_maths,
    
    -- Ancien enseignant Français
    old_tf.first_name || ' ' || old_tf.last_name as ancien_prof_francais,
    -- Nouvel enseignant Français
    new_tf.first_name || ' ' || new_tf.last_name as nouveau_prof_francais,
    
    -- Ancien enseignant Arabe
    old_ta.first_name || ' ' || old_ta.last_name as ancien_prof_arabe,
    -- Nouvel enseignant Arabe
    new_ta.first_name || ' ' || new_ta.last_name as nouveau_prof_arabe,
    
    h.change_reason as raison
    
FROM level_team_history h
LEFT JOIN teachers old_tm ON h.old_math_teacher_id = old_tm.id
LEFT JOIN teachers new_tm ON h.new_math_teacher_id = new_tm.id
LEFT JOIN teachers old_tf ON h.old_french_teacher_id = old_tf.id
LEFT JOIN teachers new_tf ON h.new_french_teacher_id = new_tf.id
LEFT JOIN teachers old_ta ON h.old_arabic_teacher_id = old_ta.id
LEFT JOIN teachers new_ta ON h.new_arabic_teacher_id = new_ta.id
ORDER BY h.change_date DESC;

COMMENT ON VIEW view_level_team_history IS 'Vue enrichie de l''historique des modifications d''équipes';

-- Vue résumé des modifications par niveau
CREATE OR REPLACE VIEW view_level_team_changes_summary AS
SELECT 
    level as niveau,
    COUNT(*) as nombre_modifications,
    COUNT(CASE WHEN change_type = 'UPDATE' THEN 1 END) as modifications,
    MAX(change_date) as derniere_modification
FROM level_team_history
GROUP BY level
ORDER BY level;

COMMENT ON VIEW view_level_team_changes_summary IS 'Résumé des modifications par niveau';

\echo '   ✓ Vues créées'

-- ============================================================================
-- AFFICHAGE DES RÉSULTATS
-- ============================================================================

\echo ''
\echo '=========================================='
\echo '✅ CONFIGURATION TERMINÉE !'
\echo '=========================================='
\echo ''
\echo 'Éléments créés:'
\echo '  ✓ Table: level_team_history'
\echo '  ✓ Trigger: log_level_team_changes (automatique)'
\echo '  ✓ Vue: view_level_team_history'
\echo '  ✓ Vue: view_level_team_changes_summary'
\echo ''
\echo '📋 Pour consulter l''historique:'
\echo '   SELECT * FROM view_level_team_history;'
\echo ''
\echo '📋 Pour consulter le résumé par niveau:'
\echo '   SELECT * FROM view_level_team_changes_summary;'
\echo ''
\echo '📋 Pour consulter les modifications d''une équipe:'
\echo '   SELECT * FROM view_level_team_history WHERE niveau = ''CE1'';'
\echo ''

