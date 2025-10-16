-- =====================================================
-- Schéma pour les GROUPES TARL
-- Plateforme TARL
-- Chaque enseignant a des groupes TARL pour sa matière
-- =====================================================

-- Supprimer les tables existantes
DROP TABLE IF EXISTS tarl_group_students CASCADE;
DROP TABLE IF EXISTS tarl_groups CASCADE;

-- =====================================================
-- Table : tarl_groups
-- Groupes TARL créés par les enseignants
-- =====================================================
CREATE TABLE tarl_groups (
    id BIGSERIAL PRIMARY KEY,
    teacher_id BIGINT NOT NULL REFERENCES teachers(id) ON DELETE CASCADE,
    
    -- Informations du groupe
    group_name VARCHAR(100) NOT NULL,
    group_name_ar VARCHAR(100),
    
    -- Matière et niveau
    subject VARCHAR(50) NOT NULL, -- Mathématiques, Français, Arabe
    subject_ar VARCHAR(50),
    class_level VARCHAR(10) NOT NULL, -- CE1, CE2, CE3, CE4, CE5, CE6
    
    -- Niveau TARL du groupe
    tarl_level VARCHAR(20) NOT NULL, -- debutant, intermediaire, avance, excellent
    tarl_level_display VARCHAR(50), -- Débutant, Intermédiaire, Avancé, Excellent
    tarl_level_display_ar VARCHAR(50), -- مبتدئ, متوسط, متقدم, ممتاز
    
    -- Description
    description TEXT,
    description_ar TEXT,
    
    -- Métadonnées
    max_students INTEGER DEFAULT 30,
    current_student_count INTEGER DEFAULT 0,
    
    -- Objectifs d'apprentissage
    learning_objectives TEXT,
    
    -- Statut
    is_active BOOLEAN DEFAULT TRUE,
    
    -- Dates
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT tarl_groups_subject_check CHECK (subject IN ('Mathématiques', 'Français', 'Arabe')),
    CONSTRAINT tarl_groups_level_check CHECK (class_level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')),
    CONSTRAINT tarl_groups_tarl_check CHECK (tarl_level IN ('debutant', 'intermediaire', 'avance', 'excellent'))
);

-- =====================================================
-- Table : tarl_group_students
-- Assignation des élèves aux groupes TARL
-- =====================================================
CREATE TABLE tarl_group_students (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES tarl_groups(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    
    -- Informations d'entrée
    entry_score DECIMAL(5,2) DEFAULT 0,
    entry_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    entry_reason VARCHAR(50) DEFAULT 'MANUAL', -- MANUAL, TEST_RESULT, AUTO_ASSIGN
    
    -- Progression
    current_progress DECIMAL(5,2) DEFAULT 0,
    last_activity TIMESTAMP WITH TIME ZONE,
    
    -- Statut
    status VARCHAR(20) DEFAULT 'ACTIVE', -- ACTIVE, COMPLETED, MOVED
    
    -- Dates
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT tarl_group_students_unique UNIQUE(group_id, student_id),
    CONSTRAINT tarl_group_students_reason_check CHECK (entry_reason IN ('MANUAL', 'TEST_RESULT', 'AUTO_ASSIGN')),
    CONSTRAINT tarl_group_students_status_check CHECK (status IN ('ACTIVE', 'COMPLETED', 'MOVED'))
);

-- =====================================================
-- Index pour performances
-- =====================================================

-- Index pour rechercher les groupes d'un enseignant
CREATE INDEX idx_tarl_groups_teacher ON tarl_groups(teacher_id);

-- Index pour rechercher les groupes par matière
CREATE INDEX idx_tarl_groups_subject ON tarl_groups(subject);

-- Index pour rechercher les groupes par niveau de classe
CREATE INDEX idx_tarl_groups_class_level ON tarl_groups(class_level);

-- Index pour rechercher les groupes par niveau TARL
CREATE INDEX idx_tarl_groups_tarl_level ON tarl_groups(tarl_level);

-- Index pour rechercher les élèves d'un groupe
CREATE INDEX idx_tarl_group_students_group ON tarl_group_students(group_id);

-- Index pour rechercher les groupes d'un élève
CREATE INDEX idx_tarl_group_students_student ON tarl_group_students(student_id);

-- Index pour les groupes actifs
CREATE INDEX idx_tarl_groups_active ON tarl_groups(is_active);

-- =====================================================
-- Triggers
-- =====================================================

-- Trigger pour mettre à jour updated_at
CREATE OR REPLACE FUNCTION update_tarl_group_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_tarl_groups_updated_at
BEFORE UPDATE ON tarl_groups
FOR EACH ROW
EXECUTE FUNCTION update_tarl_group_updated_at();

-- Trigger pour mettre à jour le nombre d'élèves dans un groupe
CREATE OR REPLACE FUNCTION update_tarl_group_student_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE tarl_groups 
        SET current_student_count = current_student_count + 1
        WHERE id = NEW.group_id;
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE tarl_groups 
        SET current_student_count = current_student_count - 1
        WHERE id = OLD.group_id;
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_tarl_group_student_count
AFTER INSERT OR DELETE ON tarl_group_students
FOR EACH ROW
EXECUTE FUNCTION update_tarl_group_student_count();

-- =====================================================
-- Vues pour statistiques
-- =====================================================

-- Vue : Statistiques des groupes TARL
CREATE OR REPLACE VIEW tarl_group_statistics AS
SELECT 
    tg.id,
    tg.group_name,
    tg.subject,
    tg.class_level,
    tg.tarl_level,
    tg.teacher_id,
    t.nom as teacher_last_name,
    t.prenom as teacher_first_name,
    tg.current_student_count,
    tg.max_students,
    ROUND((tg.current_student_count::numeric / tg.max_students::numeric) * 100, 2) as fill_percentage,
    AVG(tgs.current_progress) as average_progress,
    COUNT(CASE WHEN tgs.status = 'ACTIVE' THEN 1 END) as active_students,
    COUNT(CASE WHEN tgs.status = 'COMPLETED' THEN 1 END) as completed_students
FROM tarl_groups tg
LEFT JOIN teachers t ON tg.teacher_id = t.id
LEFT JOIN tarl_group_students tgs ON tg.id = tgs.group_id
GROUP BY tg.id, tg.group_name, tg.subject, tg.class_level, tg.tarl_level, 
         tg.teacher_id, t.nom, t.prenom, tg.current_student_count, tg.max_students;

-- =====================================================
-- Commentaires
-- =====================================================

COMMENT ON TABLE tarl_groups IS 'Groupes TARL créés par les enseignants pour organiser les élèves par niveau';
COMMENT ON COLUMN tarl_groups.tarl_level IS 'Niveau TARL du groupe: debutant, intermediaire, avance, excellent';
COMMENT ON TABLE tarl_group_students IS 'Assignation des élèves aux groupes TARL';
COMMENT ON COLUMN tarl_group_students.entry_reason IS 'Raison de l''assignation: MANUAL (manuel), TEST_RESULT (résultat de test), AUTO_ASSIGN (automatique)';

-- =====================================================
-- Fin du schéma
-- =====================================================

DO $$
BEGIN
    RAISE NOTICE '✅ Schéma TARL Groups créé avec succès !';
    RAISE NOTICE '📊 Tables créées : tarl_groups, tarl_group_students';
    RAISE NOTICE '📈 Vues créées : tarl_group_statistics';
    RAISE NOTICE '🔍 Index et triggers créés';
END $$;
