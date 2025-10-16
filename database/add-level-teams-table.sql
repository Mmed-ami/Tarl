-- ============================================================================
-- AJOUT DE LA TABLE level_teams AU SCHÉMA PRINCIPAL
-- Description: Équipes pédagogiques par niveau (3 enseignants par niveau)
-- Date: 11 Octobre 2025
-- ============================================================================

-- Connexion à la base tarl_users
\c tarl_users

-- Supprimer la table si elle existe déjà (pour réinitialisation)
DROP TABLE IF EXISTS level_teams CASCADE;

-- ============================================================================
-- TABLE: level_teams
-- Description: Équipes pédagogiques par niveau
-- Chaque niveau (CE1-CE6) a 3 enseignants (Maths, Français, Arabe)
-- ============================================================================

CREATE TABLE level_teams (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,                    -- CE1, CE2, CE3, CE4, CE5, CE6
    math_teacher_id BIGINT,                        -- Enseignant Mathématiques
    french_teacher_id BIGINT,                      -- Enseignant Français
    arabic_teacher_id BIGINT,                      -- Enseignant Arabe
    academic_year VARCHAR(20) DEFAULT '2024-2025', -- Année scolaire
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT level_teams_unique UNIQUE(level, academic_year),
    CONSTRAINT level_teams_level_check CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'))
);

-- Index pour performances
CREATE INDEX idx_level_teams_level ON level_teams(level);
CREATE INDEX idx_level_teams_academic_year ON level_teams(academic_year);
CREATE INDEX idx_level_teams_math_teacher ON level_teams(math_teacher_id);
CREATE INDEX idx_level_teams_french_teacher ON level_teams(french_teacher_id);
CREATE INDEX idx_level_teams_arabic_teacher ON level_teams(arabic_teacher_id);

COMMENT ON TABLE level_teams IS 'Équipes pédagogiques : 3 enseignants (Maths, Français, Arabe) par niveau scolaire';
COMMENT ON COLUMN level_teams.level IS 'Niveau scolaire (CE1, CE2, CE3, CE4, CE5, CE6)';
COMMENT ON COLUMN level_teams.math_teacher_id IS 'ID enseignant Mathématiques (référence teachers.id)';
COMMENT ON COLUMN level_teams.french_teacher_id IS 'ID enseignant Français (référence teachers.id)';
COMMENT ON COLUMN level_teams.arabic_teacher_id IS 'ID enseignant Arabe (référence teachers.id)';

-- ============================================================================
-- TRIGGER: Mise à jour automatique de updated_at
-- ============================================================================

CREATE TRIGGER update_level_teams_updated_at
    BEFORE UPDATE ON level_teams
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================================================
-- AFFECTATION AUTOMATIQUE DES ÉQUIPES
-- ============================================================================

-- Affectation basée sur la table teachers existante
-- Chaque niveau a 3 enseignants : Maths, Français, Arabe

INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    niveau,
    MAX(CASE WHEN subject = 'Mathématiques' THEN id END) as math_teacher_id,
    MAX(CASE WHEN subject = 'Français' THEN id END) as french_teacher_id,
    MAX(CASE WHEN subject = 'Arabe' THEN id END) as arabic_teacher_id,
    '2024-2025'
FROM (
    SELECT 
        t.id,
        t.subject,
        t.grade_level as niveau
    FROM teachers t
    WHERE t.subject IN ('Mathématiques', 'Français', 'Arabe')
      AND t.grade_level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
) teachers_by_level
GROUP BY niveau
ORDER BY niveau
ON CONFLICT (level, academic_year) DO NOTHING;

-- ============================================================================
-- VUES UTILES
-- ============================================================================

-- Vue 1: Résumé des équipes par niveau
CREATE OR REPLACE VIEW view_team_summary AS
SELECT 
    lt.id,
    lt.level as niveau,
    lt.academic_year as annee_scolaire,
    
    -- Enseignant Maths
    tm.id as math_teacher_id,
    tm.first_name || ' ' || tm.last_name as prof_maths,
    tm.subject as matiere_maths,
    um.email as email_maths,
    um.username as username_maths,
    
    -- Enseignant Français
    tf.id as french_teacher_id,
    tf.first_name || ' ' || tf.last_name as prof_francais,
    tf.subject as matiere_francais,
    uf.email as email_francais,
    uf.username as username_francais,
    
    -- Enseignant Arabe
    ta.id as arabic_teacher_id,
    ta.first_name || ' ' || ta.last_name as prof_arabe,
    ta.subject as matiere_arabe,
    ua.email as email_arabe,
    ua.username as username_arabe,
    
    -- Statistiques
    COUNT(DISTINCT c.id) as nombre_classes,
    COUNT(DISTINCT s.user_id) as nombre_eleves_total
    
FROM level_teams lt
LEFT JOIN teachers tm ON lt.math_teacher_id = tm.id
LEFT JOIN teachers tf ON lt.french_teacher_id = tf.id
LEFT JOIN teachers ta ON lt.arabic_teacher_id = ta.id
LEFT JOIN users um ON tm.user_id = um.id
LEFT JOIN users uf ON tf.user_id = uf.id
LEFT JOIN users ua ON ta.user_id = ua.id
LEFT JOIN classes c ON c.level = lt.level
LEFT JOIN students s ON s.class_id = c.id
GROUP BY 
    lt.id, lt.level, lt.academic_year,
    tm.id, tm.first_name, tm.last_name, tm.subject, um.email, um.username,
    tf.id, tf.first_name, tf.last_name, tf.subject, uf.email, uf.username,
    ta.id, ta.first_name, ta.last_name, ta.subject, ua.email, ua.username
ORDER BY lt.level;

COMMENT ON VIEW view_team_summary IS 'Vue résumé des équipes pédagogiques avec statistiques';

-- Vue 2: Affectations détaillées par classe
CREATE OR REPLACE VIEW view_class_team_assignments AS
SELECT 
    c.id as class_id,
    c.class_name as nom_classe,
    c.level as niveau,
    c.group_number as numero_groupe,
    COUNT(DISTINCT s.user_id) as nombre_eleves,
    
    -- Enseignants
    tm.first_name || ' ' || tm.last_name as prof_maths,
    tf.first_name || ' ' || tf.last_name as prof_francais,
    ta.first_name || ' ' || ta.last_name as prof_arabe,
    
    -- Emails
    um.email as email_maths,
    uf.email as email_francais,
    ua.email as email_arabe,
    
    -- IDs
    tm.id as math_teacher_id,
    tf.id as french_teacher_id,
    ta.id as arabic_teacher_id

FROM classes c
LEFT JOIN level_teams lt ON c.level = lt.level
LEFT JOIN teachers tm ON lt.math_teacher_id = tm.id
LEFT JOIN teachers tf ON lt.french_teacher_id = tf.id
LEFT JOIN teachers ta ON lt.arabic_teacher_id = ta.id
LEFT JOIN users um ON tm.user_id = um.id
LEFT JOIN users uf ON tf.user_id = uf.id
LEFT JOIN users ua ON ta.user_id = ua.id
LEFT JOIN students s ON c.id = s.class_id
GROUP BY 
    c.id, c.class_name, c.level, c.group_number,
    tm.first_name, tm.last_name, tm.id,
    tf.first_name, tf.last_name, tf.id,
    ta.first_name, ta.last_name, ta.id,
    um.email, uf.email, ua.email
ORDER BY c.level, c.group_number;

COMMENT ON VIEW view_class_team_assignments IS 'Vue détaillée des affectations enseignants par classe';

-- ============================================================================
-- AFFICHAGE DES RÉSULTATS
-- ============================================================================

\echo ''
\echo '=========================================='
\echo 'TABLE level_teams CRÉÉE AVEC SUCCÈS !'
\echo '=========================================='
\echo ''

-- Afficher les équipes créées
\echo '📊 RÉSUMÉ DES ÉQUIPES PAR NIVEAU:'
\echo ''

SELECT 
    niveau as "Niveau",
    nombre_classes as "Classes",
    nombre_eleves_total as "Élèves",
    prof_maths as "Prof Maths",
    prof_francais as "Prof Français",
    prof_arabe as "Prof Arabe"
FROM view_team_summary
ORDER BY niveau;

\echo ''
\echo '✅ Mise en place terminée !'
\echo '   - Table level_teams créée'
\echo '   - 6 équipes affectées (CE1-CE6)'
\echo '   - 2 vues créées (view_team_summary, view_class_team_assignments)'
\echo ''

-- Statistiques finales
SELECT 
    COUNT(*) as "Nombre d'équipes créées"
FROM level_teams;

SELECT 
    COUNT(DISTINCT level) as "Niveaux couverts"
FROM level_teams;

\echo ''
\echo '📋 Pour consulter les équipes:'
\echo '   SELECT * FROM view_team_summary;'
\echo ''
\echo '📋 Pour consulter les affectations par classe:'
\echo '   SELECT * FROM view_class_team_assignments;'
\echo ''

