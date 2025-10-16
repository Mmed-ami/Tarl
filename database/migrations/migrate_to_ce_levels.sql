-- =====================================================
-- SCRIPT DE MIGRATION VERS NIVEAUX CE1-CE6
-- =====================================================
-- Objectif : Migrer de TARL (pre_bases, debutant...) vers CE1-CE6
-- Créer mapping et table de référence
-- =====================================================

-- 1. CRÉER table de mapping des niveaux
CREATE TABLE IF NOT EXISTS level_mapping (
    id BIGSERIAL PRIMARY KEY,
    grade_level VARCHAR(10) NOT NULL UNIQUE,  -- CE1, CE2, CE3, CE4, CE5, CE6
    tarl_level_min VARCHAR(20),              -- pre_bases
    tarl_level_max VARCHAR(20),              -- excellent
    cycle VARCHAR(20) NOT NULL,              -- Cycle 2, Cycle 3
    description TEXT,
    age_min INTEGER,
    age_max INTEGER,
    created_at TIMESTAMP DEFAULT NOW()
);

-- Insérer mapping des niveaux
INSERT INTO level_mapping (grade_level, tarl_level_min, tarl_level_max, cycle, description, age_min, age_max) VALUES
('CE1', 'pre_bases', 'debutant', 'Cycle 2', 'Cycle 2 début - Nombres 0-99, opérations simples', 6, 7),
('CE2', 'debutant', 'intermediaire', 'Cycle 2', 'Cycle 2 milieu - Nombres jusqu''à 999, calculs de base', 7, 8),
('CE3', 'intermediaire', 'intermediaire', 'Cycle 2', 'Cycle 2 fin - Nombres décimaux, opérations', 8, 9),
('CE4', 'intermediaire', 'avance', 'Cycle 3', 'Cycle 3 début - Fractions, géométrie', 9, 10),
('CE5', 'avance', 'avance', 'Cycle 3', 'Cycle 3 milieu - Nombres relatifs, calculs complexes', 10, 11),
('CE6', 'avance', 'excellent', 'Cycle 3', 'Cycle 3 fin - Préparation collège', 11, 12);

-- 2. AJOUTER colonne tarl_level_indicator dans students (pour garder info)
ALTER TABLE students 
ADD COLUMN IF NOT EXISTS tarl_level_indicator VARCHAR(20),
ADD COLUMN IF NOT EXISTS current_grade_level VARCHAR(10);

-- 3. MIGRATION des niveaux dans placement_tests
-- Backup avant migration
CREATE TABLE backup_levels.placement_tests_backup AS 
SELECT * FROM placement_tests;

-- Migrer les niveaux TARL vers CE1-CE6
UPDATE placement_tests 
SET level = CASE
    WHEN level = 'pre_bases' THEN 'CE1'
    WHEN level = 'debutant' THEN 'CE2'
    WHEN level = 'intermediaire' THEN 'CE3'
    WHEN level = 'avance' THEN 'CE5'  -- avance = CE5 par défaut
    WHEN level = 'excellent' THEN 'CE6'
    ELSE level
END
WHERE level IN ('pre_bases', 'debutant', 'intermediaire', 'avance', 'excellent');

-- Ajouter colonne pour garder l'ancien niveau TARL
ALTER TABLE placement_tests 
ADD COLUMN IF NOT EXISTS tarl_level_backup VARCHAR(20);

-- Remplir tarl_level_backup avec les anciens niveaux
UPDATE placement_tests 
SET tarl_level_backup = CASE
    WHEN level = 'CE1' THEN 'pre_bases'
    WHEN level = 'CE2' THEN 'debutant'
    WHEN level = 'CE3' THEN 'intermediaire'
    WHEN level = 'CE5' THEN 'avance'
    WHEN level = 'CE6' THEN 'excellent'
    ELSE level
END
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE5', 'CE6');

-- 4. MIGRATION des niveaux dans students
UPDATE students 
SET current_grade_level = CASE
    WHEN tarl_level = 'pre_bases' THEN 'CE1'
    WHEN tarl_level = 'debutant' THEN 'CE2'
    WHEN tarl_level = 'intermediaire' THEN 'CE3'
    WHEN tarl_level = 'avance' THEN 'CE5'
    WHEN tarl_level = 'excellent' THEN 'CE6'
    ELSE tarl_level
END,
tarl_level_indicator = tarl_level
WHERE tarl_level IN ('pre_bases', 'debutant', 'intermediaire', 'avance', 'excellent');

-- 5. MIGRATION des niveaux dans placement_test_results
ALTER TABLE placement_test_results 
ADD COLUMN IF NOT EXISTS grade_level VARCHAR(10),
ADD COLUMN IF NOT EXISTS tarl_level_backup VARCHAR(20);

UPDATE placement_test_results 
SET grade_level = CASE
    WHEN level = 'pre_bases' THEN 'CE1'
    WHEN level = 'debutant' THEN 'CE2'
    WHEN level = 'intermediaire' THEN 'CE3'
    WHEN level = 'avance' THEN 'CE5'
    WHEN level = 'excellent' THEN 'CE6'
    ELSE level
END,
tarl_level_backup = level
WHERE level IN ('pre_bases', 'debutant', 'intermediaire', 'avance', 'excellent');

-- 6. CRÉER table de progression des élèves
CREATE TABLE IF NOT EXISTS student_progression (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    grade_level VARCHAR(10) NOT NULL,
    tarl_level_indicator VARCHAR(20),
    subjects_completed JSONB, -- {"maths": "CE1", "arabe": "CE1", "francais": "CE2"}
    current_focus_areas JSONB, -- ["numeration", "calcul"]
    learning_group_number INTEGER CHECK (learning_group_number IN (1, 2, 3)),
    progress_percentage DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 7. CRÉER table des objectifs par niveau CE
CREATE TABLE IF NOT EXISTS ce_level_objectives (
    id BIGSERIAL PRIMARY KEY,
    grade_level VARCHAR(10) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    objective_number INTEGER NOT NULL,
    objective_code VARCHAR(50) NOT NULL,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    skills_covered TEXT[], -- ["numeration", "calcul", "problemes"]
    difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('foundation', 'intermediate', 'advanced')),
    prerequisites TEXT[], -- Objectifs prérequis
    created_at TIMESTAMP DEFAULT NOW(),
    UNIQUE(grade_level, subject, objective_number)
);

-- Insérer objectifs pour chaque niveau CE
-- CE1 Maths
INSERT INTO ce_level_objectives (grade_level, subject, objective_number, objective_code, title, description, skills_covered, difficulty_level) VALUES
('CE1', 'maths', 1, 'CE1_MATH_NUM', 'Numération de 0 à 99', 'Connaître et utiliser les nombres entiers de 0 à 99', ARRAY['numeration', 'comptage'], 'foundation'),
('CE1', 'maths', 2, 'CE1_MATH_CALC', 'Calculs simples', 'Effectuer des additions et soustractions simples', ARRAY['addition', 'soustraction'], 'foundation'),
('CE1', 'maths', 3, 'CE1_MATH_GEOM', 'Formes et mesures', 'Reconnaître et nommer les formes géométriques de base', ARRAY['geometrie', 'mesures'], 'foundation'),
('CE1', 'maths', 4, 'CE1_MATH_PROB', 'Problèmes simples', 'Résoudre des problèmes de la vie courante', ARRAY['problemes', 'logique'], 'foundation'),
('CE1', 'maths', 5, 'CE1_MATH_MES', 'Mesures et grandeurs', 'Comparer et mesurer des longueurs, masses, durées', ARRAY['mesures', 'comparaison'], 'foundation');

-- CE2 Maths
INSERT INTO ce_level_objectives (grade_level, subject, objective_number, objective_code, title, description, skills_covered, difficulty_level) VALUES
('CE2', 'maths', 1, 'CE2_MATH_NUM', 'Numération jusqu''à 999', 'Connaître et utiliser les nombres entiers jusqu''à 999', ARRAY['numeration', 'centaines'], 'foundation'),
('CE2', 'maths', 2, 'CE2_MATH_CALC', 'Opérations sur centaines', 'Effectuer additions et soustractions sur les centaines', ARRAY['addition', 'soustraction', 'centaines'], 'intermediate'),
('CE2', 'maths', 3, 'CE2_MATH_GEOM', 'Périmètres et aires', 'Calculer périmètres et aires de figures simples', ARRAY['geometrie', 'perimetre', 'aire'], 'intermediate'),
('CE2', 'maths', 4, 'CE2_MATH_PROB', 'Problèmes à étapes', 'Résoudre des problèmes nécessitant plusieurs étapes', ARRAY['problemes', 'etapes'], 'intermediate'),
('CE2', 'maths', 5, 'CE2_MATH_MES', 'Unités de mesure', 'Utiliser les unités de mesure courantes', ARRAY['mesures', 'unites'], 'intermediate');

-- CE3 Maths
INSERT INTO ce_level_objectives (grade_level, subject, objective_number, objective_code, title, description, skills_covered, difficulty_level) VALUES
('CE3', 'maths', 1, 'CE3_MATH_NUM', 'Nombres décimaux', 'Connaître et utiliser les nombres décimaux', ARRAY['numeration', 'decimaux'], 'intermediate'),
('CE3', 'maths', 2, 'CE3_MATH_CALC', 'Multiplications et divisions', 'Effectuer multiplications et divisions', ARRAY['multiplication', 'division'], 'intermediate'),
('CE3', 'maths', 3, 'CE3_MATH_GEOM', 'Angles et symétrie', 'Reconnaître angles et axes de symétrie', ARRAY['geometrie', 'angles', 'symetrie'], 'intermediate'),
('CE3', 'maths', 4, 'CE3_MATH_PROB', 'Problèmes complexes', 'Résoudre des problèmes complexes avec décimaux', ARRAY['problemes', 'decimaux'], 'intermediate'),
('CE3', 'maths', 5, 'CE3_MATH_MES', 'Conversions', 'Effectuer des conversions entre unités', ARRAY['mesures', 'conversions'], 'intermediate');

-- CE4 Maths
INSERT INTO ce_level_objectives (grade_level, subject, objective_number, objective_code, title, description, skills_covered, difficulty_level) VALUES
('CE4', 'maths', 1, 'CE4_MATH_NUM', 'Fractions simples', 'Comprendre et utiliser les fractions simples', ARRAY['numeration', 'fractions'], 'intermediate'),
('CE4', 'maths', 2, 'CE4_MATH_CALC', 'Opérations sur fractions', 'Effectuer additions et soustractions de fractions', ARRAY['fractions', 'operations'], 'intermediate'),
('CE4', 'maths', 3, 'CE4_MATH_GEOM', 'Volumes et transformations', 'Calculer volumes et reconnaître transformations', ARRAY['geometrie', 'volumes', 'transformations'], 'intermediate'),
('CE4', 'maths', 4, 'CE4_MATH_PROB', 'Problèmes avec fractions', 'Résoudre des problèmes impliquant des fractions', ARRAY['problemes', 'fractions'], 'intermediate'),
('CE4', 'maths', 5, 'CE4_MATH_MES', 'Mesures complexes', 'Utiliser mesures complexes et proportions', ARRAY['mesures', 'proportions'], 'intermediate');

-- CE5 Maths
INSERT INTO ce_level_objectives (grade_level, subject, objective_number, objective_code, title, description, skills_covered, difficulty_level) VALUES
('CE5', 'maths', 1, 'CE5_MATH_NUM', 'Nombres relatifs', 'Comprendre et utiliser les nombres relatifs', ARRAY['numeration', 'relatifs'], 'advanced'),
('CE5', 'maths', 2, 'CE5_MATH_CALC', 'Calculs complexes', 'Effectuer des calculs complexes avec priorités', ARRAY['calculs', 'priorites'], 'advanced'),
('CE5', 'maths', 3, 'CE5_MATH_GEOM', 'Théorèmes géométriques', 'Appliquer les théorèmes de géométrie', ARRAY['geometrie', 'theoremes'], 'advanced'),
('CE5', 'maths', 4, 'CE5_MATH_PROB', 'Problèmes avancés', 'Résoudre des problèmes avancés multi-étapes', ARRAY['problemes', 'avances'], 'advanced'),
('CE5', 'maths', 5, 'CE5_MATH_MES', 'Statistiques', 'Analyser et interpréter des données statistiques', ARRAY['statistiques', 'donnees'], 'advanced');

-- CE6 Maths
INSERT INTO ce_level_objectives (grade_level, subject, objective_number, objective_code, title, description, skills_covered, difficulty_level) VALUES
('CE6', 'maths', 1, 'CE6_MATH_NUM', 'Nombres décimaux avancés', 'Maîtriser les nombres décimaux et pourcentages', ARRAY['numeration', 'decimaux', 'pourcentages'], 'advanced'),
('CE6', 'maths', 2, 'CE6_MATH_CALC', 'Opérations sur décimaux', 'Effectuer toutes opérations sur nombres décimaux', ARRAY['decimaux', 'operations'], 'advanced'),
('CE6', 'maths', 3, 'CE6_MATH_FRAC', 'Fractions et proportions', 'Maîtriser fractions, proportions et ratios', ARRAY['fractions', 'proportions', 'ratios'], 'advanced'),
('CE6', 'maths', 4, 'CE6_MATH_GEOM', 'Géométrie et mesures', 'Résoudre problèmes de géométrie et mesures', ARRAY['geometrie', 'mesures'], 'advanced'),
('CE6', 'maths', 5, 'CE6_MATH_PROB', 'Résolution de problèmes', 'Résoudre des problèmes complexes variés', ARRAY['problemes', 'complexes'], 'advanced');

-- 8. INDEX pour performances
CREATE INDEX IF NOT EXISTS idx_level_mapping_grade_level ON level_mapping(grade_level);
CREATE INDEX IF NOT EXISTS idx_students_grade_level ON students(current_grade_level);
CREATE INDEX IF NOT EXISTS idx_placement_tests_level ON placement_tests(level);
CREATE INDEX IF NOT EXISTS idx_student_progression_student_year ON student_progression(student_id, academic_year);
CREATE INDEX IF NOT EXISTS idx_ce_level_objectives_level_subject ON ce_level_objectives(grade_level, subject);

-- 9. FONCTIONS utilitaires
CREATE OR REPLACE FUNCTION get_tarl_level_for_grade(p_grade_level VARCHAR(10))
RETURNS VARCHAR(20) AS $$
DECLARE
    tarl_level VARCHAR(20);
BEGIN
    SELECT tarl_level_max INTO tarl_level
    FROM level_mapping 
    WHERE grade_level = p_grade_level;
    
    RETURN COALESCE(tarl_level, 'unknown');
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION get_grade_level_for_tarl(p_tarl_level VARCHAR(20))
RETURNS VARCHAR(10) AS $$
DECLARE
    grade_level VARCHAR(10);
BEGIN
    SELECT lm.grade_level INTO grade_level
    FROM level_mapping lm
    WHERE p_tarl_level BETWEEN lm.tarl_level_min AND lm.tarl_level_max
    LIMIT 1;
    
    RETURN COALESCE(grade_level, 'unknown');
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION get_students_by_grade_level(p_grade_level VARCHAR(10))
RETURNS TABLE(student_id BIGINT, first_name VARCHAR(100), last_name VARCHAR(100), tarl_level_indicator VARCHAR(20)) AS $$
BEGIN
    RETURN QUERY
    SELECT s.id, s.first_name, s.last_name, s.tarl_level_indicator
    FROM students s
    WHERE s.current_grade_level = p_grade_level;
END;
$$ LANGUAGE plpgsql;

-- 10. VÉRIFICATION
DO $$
DECLARE
    ce1_count INTEGER;
    ce2_count INTEGER;
    ce3_count INTEGER;
    ce4_count INTEGER;
    ce5_count INTEGER;
    ce6_count INTEGER;
BEGIN
    -- Compter les tests par niveau CE
    SELECT COUNT(*) INTO ce1_count FROM placement_tests WHERE level = 'CE1';
    SELECT COUNT(*) INTO ce2_count FROM placement_tests WHERE level = 'CE2';
    SELECT COUNT(*) INTO ce3_count FROM placement_tests WHERE level = 'CE3';
    SELECT COUNT(*) INTO ce4_count FROM placement_tests WHERE level = 'CE4';
    SELECT COUNT(*) INTO ce5_count FROM placement_tests WHERE level = 'CE5';
    SELECT COUNT(*) INTO ce6_count FROM placement_tests WHERE level = 'CE6';
    
    RAISE NOTICE '=== MIGRATION NIVEAUX CE TERMINÉE ===';
    RAISE NOTICE '✅ Table level_mapping créée avec 6 niveaux CE';
    RAISE NOTICE '✅ Tests CE1: % | CE2: % | CE3: % | CE4: % | CE5: % | CE6: %', ce1_count, ce2_count, ce3_count, ce4_count, ce5_count, ce6_count;
    RAISE NOTICE '✅ Colonnes tarl_level_indicator ajoutées';
    RAISE NOTICE '✅ Objectifs CE créés pour maths CE1-CE6';
    RAISE NOTICE '✅ Fonctions utilitaires créées';
END $$;
