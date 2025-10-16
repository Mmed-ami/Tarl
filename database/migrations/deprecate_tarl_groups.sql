-- =====================================================
-- SCRIPT DE DÉPRÉCIATION DU SYSTÈME TARL_GROUPS
-- =====================================================
-- Objectif : Marquer tarl_groups comme deprecated
-- Utiliser learning_groups (nouveau système 3 parcours)
-- =====================================================

-- 1. BACKUP du système tarl_groups existant
CREATE SCHEMA IF NOT EXISTS backup_tarl_groups;

-- Backup tables tarl_groups
CREATE TABLE backup_tarl_groups.tarl_groups AS 
SELECT * FROM tarl_groups WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'tarl_groups');

CREATE TABLE backup_tarl_groups.tarl_group_students AS 
SELECT * FROM tarl_group_students WHERE EXISTS (SELECT 1 FROM information_schema.tables WHERE table_name = 'tarl_group_students');

-- 2. MARQUER comme deprecated (ne pas supprimer immédiatement)
-- Ajouter colonnes de dépréciation
ALTER TABLE tarl_groups 
ADD COLUMN IF NOT EXISTS deprecated BOOLEAN DEFAULT true,
ADD COLUMN IF NOT EXISTS migration_note TEXT DEFAULT 'Système migré vers learning_groups (3 parcours)',
ADD COLUMN IF NOT EXISTS deprecated_date TIMESTAMP DEFAULT NOW();

ALTER TABLE tarl_group_students 
ADD COLUMN IF NOT EXISTS deprecated BOOLEAN DEFAULT true,
ADD COLUMN IF NOT EXISTS migration_note TEXT DEFAULT 'Système migré vers learning_groups',
ADD COLUMN IF NOT EXISTS deprecated_date TIMESTAMP DEFAULT NOW();

-- 3. CRÉER le nouveau système learning_groups (3 parcours)
-- Table des groupes d'apprentissage (3 parcours)
CREATE TABLE IF NOT EXISTS learning_groups (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(20) NOT NULL, -- CE1-CE6
    group_number INTEGER CHECK (group_number IN (1, 2, 3)), -- 3 parcours
    group_name VARCHAR(100) NOT NULL,      -- Ex: "Parcours Renforcement"
    group_description TEXT,                -- Description du parcours
    profile_description TEXT,              -- Profil des lacunes communes
    algorithm_version VARCHAR(20),         -- Ex: "KMeans_k3_v1.0"
    created_date TIMESTAMP DEFAULT NOW(),
    modified_by_teacher BOOLEAN DEFAULT false,
    modified_date TIMESTAMP,
    teacher_id BIGINT,
    academic_year VARCHAR(10),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'archived')),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- Table d'association élèves-groupes
CREATE TABLE IF NOT EXISTS learning_group_students (
    id BIGSERIAL PRIMARY KEY,
    learning_group_id BIGINT NOT NULL REFERENCES learning_groups(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    assigned_date TIMESTAMP DEFAULT NOW(),
    manually_assigned BOOLEAN DEFAULT false,
    assignment_reason TEXT, -- Raison de l'assignation
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'moved', 'left')),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 4. TABLE pour types d'erreurs prédéfinis
CREATE TABLE IF NOT EXISTS objective_error_types (
    id BIGSERIAL PRIMARY KEY,
    objective_code VARCHAR(50) NOT NULL UNIQUE,
    error_type VARCHAR(100) NOT NULL,
    description TEXT,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Insérer types d'erreurs prédéfinis pour CE1-CE6
INSERT INTO objective_error_types (objective_code, error_type, description, subject, level) VALUES
-- CE1
('CE1_MATH_NUM', 'Erreur de numération', 'Difficulté avec les nombres de 0 à 99', 'maths', 'CE1'),
('CE1_MATH_CALC', 'Erreur de calcul', 'Problème avec additions/soustractions simples', 'maths', 'CE1'),
('CE1_MATH_GEOM', 'Erreur de géométrie', 'Difficulté avec formes et mesures simples', 'maths', 'CE1'),

-- CE2
('CE2_MATH_NUM', 'Erreur de numération', 'Difficulté avec nombres jusqu''à 999', 'maths', 'CE2'),
('CE2_MATH_CALC', 'Erreur de calcul', 'Problème avec opérations sur centaines', 'maths', 'CE2'),
('CE2_MATH_GEOM', 'Erreur de géométrie', 'Difficulté avec périmètres et aires', 'maths', 'CE2'),

-- CE3
('CE3_MATH_NUM', 'Erreur de numération', 'Difficulté avec nombres décimaux', 'maths', 'CE3'),
('CE3_MATH_CALC', 'Erreur de calcul', 'Problème avec multiplications/divisions', 'maths', 'CE3'),
('CE3_MATH_GEOM', 'Erreur de géométrie', 'Difficulté avec angles et symétrie', 'maths', 'CE3'),

-- CE4
('CE4_MATH_NUM', 'Erreur de numération', 'Difficulté avec fractions simples', 'maths', 'CE4'),
('CE4_MATH_CALC', 'Erreur de calcul', 'Problème avec opérations sur fractions', 'maths', 'CE4'),
('CE4_MATH_GEOM', 'Erreur de géométrie', 'Difficulté avec volumes et transformations', 'maths', 'CE4'),

-- CE5
('CE5_MATH_NUM', 'Erreur de numération', 'Difficulté avec nombres relatifs', 'maths', 'CE5'),
('CE5_MATH_CALC', 'Erreur de calcul', 'Problème avec calculs complexes', 'maths', 'CE5'),
('CE5_MATH_GEOM', 'Erreur de géométrie', 'Difficulté avec théorèmes', 'maths', 'CE5'),

-- CE6
('CE6_MATH_NUM', 'Erreur de numération', 'Difficulté avec nombres décimaux avancés', 'maths', 'CE6'),
('CE6_MATH_CALC', 'Erreur de calcul', 'Problème avec opérations sur décimaux', 'maths', 'CE6'),
('CE6_MATH_FRAC', 'Erreur de fractions', 'Difficulté avec fractions et proportions', 'maths', 'CE6'),
('CE6_MATH_GEOM', 'Erreur de géométrie', 'Difficulté avec géométrie et mesures', 'maths', 'CE6'),
('CE6_MATH_PROB', 'Erreur de problèmes', 'Difficulté avec résolution de problèmes', 'maths', 'CE6');

-- 5. INDEX pour performances
CREATE INDEX IF NOT EXISTS idx_learning_groups_class_subject 
ON learning_groups(class_id, subject, level);

CREATE INDEX IF NOT EXISTS idx_learning_group_students_group 
ON learning_group_students(learning_group_id);

CREATE INDEX IF NOT EXISTS idx_learning_group_students_student 
ON learning_group_students(student_id);

CREATE INDEX IF NOT EXISTS idx_objective_error_types_code 
ON objective_error_types(objective_code);

-- 6. TRIGGERS pour updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_learning_groups_updated_at 
BEFORE UPDATE ON learning_groups 
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_learning_group_students_updated_at 
BEFORE UPDATE ON learning_group_students 
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- 7. VUES pour faciliter les requêtes
CREATE OR REPLACE VIEW learning_groups_with_students AS
SELECT 
    lg.id,
    lg.class_id,
    lg.subject,
    lg.level,
    lg.group_number,
    lg.group_name,
    lg.group_description,
    lg.profile_description,
    lg.algorithm_version,
    lg.created_date,
    lg.modified_by_teacher,
    lg.status,
    COUNT(lgs.student_id) as student_count,
    ARRAY_AGG(lgs.student_id) as student_ids
FROM learning_groups lg
LEFT JOIN learning_group_students lgs ON lg.id = lgs.learning_group_id AND lgs.status = 'active'
GROUP BY lg.id, lg.class_id, lg.subject, lg.level, lg.group_number, lg.group_name, 
         lg.group_description, lg.profile_description, lg.algorithm_version, 
         lg.created_date, lg.modified_by_teacher, lg.status;

CREATE OR REPLACE VIEW student_learning_profiles AS
SELECT 
    lgs.student_id,
    lg.class_id,
    lg.subject,
    lg.level,
    lg.group_number,
    lg.group_name,
    lg.profile_description,
    tsr.score_global,
    tsr.error_rate_by_objective,
    tsr.difficulty_mastered
FROM learning_group_students lgs
JOIN learning_groups lg ON lgs.learning_group_id = lg.id
LEFT JOIN test_results_summary tsr ON lgs.student_id = tsr.student_id 
    AND lg.subject = tsr.subject AND lg.level = tsr.level
WHERE lgs.status = 'active' AND lg.status = 'active';

-- 8. FONCTIONS utilitaires
CREATE OR REPLACE FUNCTION get_students_by_group(p_group_id BIGINT)
RETURNS TABLE(student_id BIGINT, assigned_date TIMESTAMP, manually_assigned BOOLEAN) AS $$
BEGIN
    RETURN QUERY
    SELECT lgs.student_id, lgs.assigned_date, lgs.manually_assigned
    FROM learning_group_students lgs
    WHERE lgs.learning_group_id = p_group_id AND lgs.status = 'active';
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION get_group_statistics(p_class_id BIGINT, p_subject VARCHAR(50), p_level VARCHAR(20))
RETURNS TABLE(
    group_number INTEGER,
    group_name VARCHAR(100),
    student_count BIGINT,
    avg_score DECIMAL,
    common_errors TEXT[]
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        lg.group_number,
        lg.group_name,
        COUNT(lgs.student_id) as student_count,
        AVG(tsr.score_global) as avg_score,
        ARRAY_AGG(DISTINCT oet.error_type) as common_errors
    FROM learning_groups lg
    LEFT JOIN learning_group_students lgs ON lg.id = lgs.learning_group_id AND lgs.status = 'active'
    LEFT JOIN test_results_summary tsr ON lgs.student_id = tsr.student_id 
        AND lg.subject = tsr.subject AND lg.level = tsr.level
    LEFT JOIN objective_error_types oet ON tsr.error_rate_by_objective ? oet.objective_code
    WHERE lg.class_id = p_class_id 
        AND lg.subject = p_subject 
        AND lg.level = p_level
        AND lg.status = 'active'
    GROUP BY lg.group_number, lg.group_name
    ORDER BY lg.group_number;
END;
$$ LANGUAGE plpgsql;

-- 9. VÉRIFICATION
DO $$
BEGIN
    RAISE NOTICE '=== MIGRATION TARL_GROUPS TERMINÉE ===';
    RAISE NOTICE '✅ Système tarl_groups marqué comme deprecated';
    RAISE NOTICE '✅ Backup créé dans schema backup_tarl_groups';
    RAISE NOTICE '✅ Nouveau système learning_groups créé (3 parcours)';
    RAISE NOTICE '✅ Types d''erreurs prédéfinis insérés';
    RAISE NOTICE '✅ Vues et fonctions utilitaires créées';
    RAISE NOTICE '✅ Index et triggers ajoutés';
END $$;
