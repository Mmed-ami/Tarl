-- =====================================================
-- MIGRATION VERS NOUVELLE LOGIQUE DE PASSATION DES TESTS
-- =====================================================
-- Date: 14 Octobre 2025
-- Description: Adaptation du schéma pour supporter la nouvelle logique:
--   - Tests spécifiques par niveau (CE1-CE6) et matière (maths/arabe/français)
--   - Analyse détaillée des erreurs (type, objectif, temps)
--   - Regroupement en 3 parcours d'apprentissage (K-Means k=3)
-- =====================================================

-- Se connecter à la base tarl_assessments
\c tarl_assessments;

-- =====================================================
-- 1. ENRICHIR LES TABLES EXISTANTES
-- =====================================================

-- A. Enrichir placement_test_questions
ALTER TABLE placement_test_questions
ADD COLUMN IF NOT EXISTS error_type VARCHAR(100),           -- Type d'erreur si question ratée
ADD COLUMN IF NOT EXISTS objective_code VARCHAR(50);        -- Code objectif (ex: CE6_MATH_NUM)

COMMENT ON COLUMN placement_test_questions.error_type IS 'Type d''erreur associé à cette question (ex: Erreur de numération)';
COMMENT ON COLUMN placement_test_questions.objective_code IS 'Code unique de l''objectif (ex: CE6_MATH_NUM)';

-- B. Enrichir placement_test_objectives
ALTER TABLE placement_test_objectives
ADD COLUMN IF NOT EXISTS objective_code VARCHAR(50) UNIQUE; -- Code unique objectif

COMMENT ON COLUMN placement_test_objectives.objective_code IS 'Code unique de l''objectif pour référencement';

-- C. Enrichir assessment_questions (pour compatibilité)
ALTER TABLE assessment_questions
ADD COLUMN IF NOT EXISTS error_category VARCHAR(100),      -- Catégorie d'erreur
ADD COLUMN IF NOT EXISTS objective_ref VARCHAR(50);        -- Référence objectif

-- =====================================================
-- 2. CRÉER NOUVELLE TABLE : student_answer_details
-- =====================================================

DROP TABLE IF EXISTS student_answer_details CASCADE;

CREATE TABLE student_answer_details (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    objective_id BIGINT NOT NULL,
    objective_code VARCHAR(50),               -- Code objectif (ex: CE6_MATH_NUM)
    question_text TEXT,                       -- Texte de la question
    student_answer TEXT,                      -- Réponse donnée par l'élève
    correct_answer TEXT,                      -- Bonne réponse
    is_correct BOOLEAN NOT NULL,              -- Réponse correcte ?
    error_type VARCHAR(100),                  -- Type d'erreur (basé sur objectif)
    error_analysis VARCHAR(200),              -- Analyse fine de l'erreur
    difficulty_level VARCHAR(20) CHECK (difficulty_level IN ('easy', 'medium', 'hard')),
    time_spent_seconds INTEGER,               -- Temps passé sur cette question
    points_earned DECIMAL(5,2),              -- Points obtenus
    max_points DECIMAL(5,2),                 -- Points maximum
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT fk_student_answer_test FOREIGN KEY (test_id) 
        REFERENCES placement_tests(id) ON DELETE CASCADE,
    CONSTRAINT fk_student_answer_objective FOREIGN KEY (objective_id) 
        REFERENCES placement_test_objectives(id) ON DELETE CASCADE
);

COMMENT ON TABLE student_answer_details IS 'Analyse détaillée de chaque réponse élève (nouvelle logique)';
COMMENT ON COLUMN student_answer_details.error_analysis IS 'Analyse fine : erreur de calcul vs erreur de compréhension';

-- Index pour performances
CREATE INDEX idx_student_answer_student_id ON student_answer_details(student_id);
CREATE INDEX idx_student_answer_test_id ON student_answer_details(test_id);
CREATE INDEX idx_student_answer_objective_id ON student_answer_details(objective_id);
CREATE INDEX idx_student_answer_objective_code ON student_answer_details(objective_code);
CREATE INDEX idx_student_answer_is_correct ON student_answer_details(is_correct);
CREATE INDEX idx_student_answer_error_type ON student_answer_details(error_type);

-- =====================================================
-- 3. CRÉER TABLE : test_results_summary
-- =====================================================

DROP TABLE IF EXISTS test_results_summary CASCADE;

CREATE TABLE test_results_summary (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL CHECK (subject IN ('maths', 'arabe', 'français')),
    level VARCHAR(10) NOT NULL CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')),
    
    -- Scores globaux
    score_global DECIMAL(5,2) NOT NULL,              -- Score total en %
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    
    -- Scores par difficulté
    score_easy DECIMAL(5,2),
    score_medium DECIMAL(5,2),
    score_hard DECIMAL(5,2),
    
    -- Temps
    total_time_seconds INTEGER NOT NULL,             -- Durée totale test
    average_time_per_question DECIMAL(6,2),         -- Temps moyen par question
    
    -- Analyse des erreurs
    total_errors INTEGER NOT NULL,
    errors_by_objective JSONB,                       -- {"NUM": 2, "CALC": 1, "GEO": 0, ...}
    dominant_error_type VARCHAR(100),               -- Type d'erreur le plus fréquent
    
    -- Métadonnées
    test_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed BOOLEAN DEFAULT true,
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT fk_test_summary_test FOREIGN KEY (test_id) 
        REFERENCES placement_tests(id) ON DELETE CASCADE
);

COMMENT ON TABLE test_results_summary IS 'Résumé des résultats de test avec analyse des erreurs';

-- Index
CREATE INDEX idx_test_summary_student_id ON test_results_summary(student_id);
CREATE INDEX idx_test_summary_test_id ON test_results_summary(test_id);
CREATE INDEX idx_test_summary_subject ON test_results_summary(subject);
CREATE INDEX idx_test_summary_level ON test_results_summary(level);
CREATE INDEX idx_test_summary_test_date ON test_results_summary(test_date);

-- =====================================================
-- 4. CRÉER TABLE : learning_groups (3 Parcours)
-- =====================================================

DROP TABLE IF EXISTS learning_group_students CASCADE;
DROP TABLE IF EXISTS learning_groups CASCADE;

CREATE TABLE learning_groups (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL,                        -- Classe concernée
    subject VARCHAR(50) NOT NULL,                    -- Matière (maths/arabe/français)
    level VARCHAR(10) NOT NULL,                      -- Niveau (CE1-CE6)
    
    -- Identification du groupe
    group_number INTEGER NOT NULL CHECK (group_number IN (1, 2, 3)),
    group_name VARCHAR(100) NOT NULL,                -- Ex: "Parcours Renforcement"
    
    -- Profil du groupe
    profile_description TEXT,                        -- Description lacunes/besoins
    dominant_errors JSONB,                           -- Erreurs communes {"NUM": 45%, "CALC": 30%}
    average_score DECIMAL(5,2),                     -- Score moyen du groupe
    student_count INTEGER DEFAULT 0,                -- Nombre d'élèves
    
    -- Métadonnées algorithme
    algorithm_version VARCHAR(50) DEFAULT 'KMeans_k3_v1.0',
    cluster_centroid JSONB,                          -- Centre du cluster (vecteur features)
    silhouette_score DECIMAL(5,4),                  -- Qualité du clustering
    
    -- Gestion manuelle
    modified_by_teacher BOOLEAN DEFAULT false,
    modified_by_teacher_id BIGINT,
    modification_notes TEXT,
    
    -- Timestamps
    created_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes uniques
    UNIQUE(class_id, subject, level, group_number)
);

COMMENT ON TABLE learning_groups IS 'Groupes d''apprentissage (3 parcours) formés par K-Means';
COMMENT ON COLUMN learning_groups.group_number IS '1=Renforcement, 2=Standard, 3=Approfondissement';

-- Index
CREATE INDEX idx_learning_groups_class_id ON learning_groups(class_id);
CREATE INDEX idx_learning_groups_subject ON learning_groups(subject);
CREATE INDEX idx_learning_groups_level ON learning_groups(level);
CREATE INDEX idx_learning_groups_group_number ON learning_groups(group_number);

-- =====================================================
-- 5. CRÉER TABLE : learning_group_students (Association)
-- =====================================================

CREATE TABLE learning_group_students (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES learning_groups(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    
    -- Métadonnées d'affectation
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manually_assigned BOOLEAN DEFAULT false,         -- Assigné manuellement par prof ?
    assigned_by_teacher_id BIGINT,                   -- ID du prof qui a assigné
    
    -- Score de l'élève (référence)
    student_score DECIMAL(5,2),
    student_errors_profile JSONB,                    -- Profil erreurs élève
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    UNIQUE(group_id, student_id)
);

COMMENT ON TABLE learning_group_students IS 'Association élèves ↔ groupes d''apprentissage';

-- Index
CREATE INDEX idx_group_students_group_id ON learning_group_students(group_id);
CREATE INDEX idx_group_students_student_id ON learning_group_students(student_id);

-- =====================================================
-- 6. CRÉER TABLE : objective_error_types (Référentiel)
-- =====================================================

DROP TABLE IF EXISTS objective_error_types CASCADE;

CREATE TABLE objective_error_types (
    id BIGSERIAL PRIMARY KEY,
    objective_code VARCHAR(50) UNIQUE NOT NULL,      -- Ex: CE6_MATH_NUM
    error_type_name VARCHAR(100) NOT NULL,           -- Ex: "Erreur de numération"
    error_description TEXT,                          -- Description détaillée
    remediation_advice TEXT,                         -- Conseils de remédiation
    
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE objective_error_types IS 'Référentiel des types d''erreurs par objectif';

-- Index
CREATE INDEX idx_error_types_code ON objective_error_types(objective_code);

-- =====================================================
-- 7. TRIGGERS AUTOMATIQUES
-- =====================================================

-- Trigger pour mettre à jour student_count dans learning_groups
CREATE OR REPLACE FUNCTION update_group_student_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE learning_groups 
        SET student_count = student_count + 1 
        WHERE id = NEW.group_id;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE learning_groups 
        SET student_count = student_count - 1 
        WHERE id = OLD.group_id;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_group_count
AFTER INSERT OR DELETE ON learning_group_students
FOR EACH ROW EXECUTE FUNCTION update_group_student_count();

-- Trigger pour updated_at sur learning_groups
CREATE TRIGGER update_learning_groups_updated_at 
BEFORE UPDATE ON learning_groups 
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- 8. VUES UTILES
-- =====================================================

-- Vue: Résumé des groupes par classe
CREATE OR REPLACE VIEW v_learning_groups_summary AS
SELECT 
    lg.id,
    lg.class_id,
    lg.subject,
    lg.level,
    lg.group_number,
    lg.group_name,
    lg.student_count,
    lg.average_score,
    lg.dominant_errors,
    lg.modified_by_teacher,
    COUNT(lgs.student_id) as actual_student_count,
    lg.created_date
FROM learning_groups lg
LEFT JOIN learning_group_students lgs ON lg.id = lgs.group_id
GROUP BY lg.id
ORDER BY lg.class_id, lg.subject, lg.group_number;

COMMENT ON VIEW v_learning_groups_summary IS 'Vue résumée des groupes d''apprentissage par classe';

-- Vue: Profil erreurs par élève
CREATE OR REPLACE VIEW v_student_error_profile AS
SELECT 
    sad.student_id,
    trs.subject,
    trs.level,
    COUNT(*) as total_questions,
    SUM(CASE WHEN sad.is_correct THEN 0 ELSE 1 END) as total_errors,
    sad.objective_code,
    sad.error_type,
    COUNT(*) FILTER (WHERE NOT sad.is_correct) as error_count,
    AVG(sad.time_spent_seconds) as avg_time_seconds
FROM student_answer_details sad
JOIN test_results_summary trs ON sad.student_id = trs.student_id AND sad.test_id = trs.test_id
GROUP BY sad.student_id, trs.subject, trs.level, sad.objective_code, sad.error_type
ORDER BY sad.student_id, error_count DESC;

COMMENT ON VIEW v_student_error_profile IS 'Profil des erreurs par élève et objectif';

-- =====================================================
-- 9. DONNÉES DE RÉFÉRENCE : Types d'erreurs
-- =====================================================

INSERT INTO objective_error_types (objective_code, error_type_name, error_description, remediation_advice) VALUES
-- CE6 - Mathématiques
('CE6_MATH_NUM', 'Erreur de numération', 'Difficulté avec les nombres décimaux et leur lecture', 'Revoir la valeur positionnelle et les nombres décimaux'),
('CE6_MATH_CALC', 'Erreur de calcul', 'Erreurs dans les opérations sur décimaux', 'Renforcer les opérations de base et la technique opératoire'),
('CE6_MATH_FRAC', 'Erreur sur fractions', 'Incompréhension des fractions et proportions', 'Utiliser des manipulations concrètes (parts de gâteau, etc.)'),
('CE6_MATH_GEO', 'Erreur de géométrie', 'Difficulté avec les figures et mesures', 'Exercices de construction et manipulation de figures'),
('CE6_MATH_PROB', 'Erreur de résolution de problèmes', 'Difficulté à identifier l''opération correcte', 'Entraînement méthodologique sur la résolution de problèmes'),

-- CE6 - Arabe
('CE6_ARAB_LECT', 'Erreur de lecture', 'Difficulté de lecture et compréhension', 'Lecture guidée et questions de compréhension'),
('CE6_ARAB_GRAM', 'Erreur de grammaire', 'Méconnaissance des règles grammaticales', 'Révision des règles et exercices d''application'),
('CE6_ARAB_ORTH', 'Erreur d''orthographe', 'Fautes d''orthographe récurrentes', 'Dictées ciblées et mémorisation'),
('CE6_ARAB_CONJ', 'Erreur de conjugaison', 'Difficulté avec les temps verbaux', 'Tableaux de conjugaison et exercices'),
('CE6_ARAB_EXPR', 'Erreur d''expression', 'Difficultés d''expression écrite', 'Production d''écrits guidés'),

-- CE6 - Français
('CE6_FRAN_LECT', 'Erreur de lecture', 'Difficulté de lecture et compréhension', 'Lecture suivie et questions de compréhension'),
('CE6_FRAN_GRAM', 'Erreur de grammaire', 'Méconnaissance des règles grammaticales', 'Révision grammaire et exercices'),
('CE6_FRAN_ORTH', 'Erreur d''orthographe', 'Fautes d''orthographe courantes', 'Dictées et mémorisation orthographique'),
('CE6_FRAN_CONJ', 'Erreur de conjugaison', 'Confusion des temps verbaux', 'Tableaux de conjugaison et pratique'),
('CE6_FRAN_VOCAB', 'Erreur de vocabulaire', 'Vocabulaire limité', 'Enrichissement lexical et lecture');

-- =====================================================
-- 10. FONCTIONS UTILES
-- =====================================================

-- Fonction: Calculer profil d'erreurs d'un élève
CREATE OR REPLACE FUNCTION get_student_error_profile(p_student_id BIGINT, p_subject VARCHAR, p_test_id BIGINT)
RETURNS TABLE (
    objective_code VARCHAR,
    error_type VARCHAR,
    error_count BIGINT,
    total_questions BIGINT,
    error_rate DECIMAL
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        sad.objective_code,
        sad.error_type,
        COUNT(*) FILTER (WHERE NOT sad.is_correct) as error_count,
        COUNT(*) as total_questions,
        ROUND((COUNT(*) FILTER (WHERE NOT sad.is_correct)::DECIMAL / COUNT(*)) * 100, 2) as error_rate
    FROM student_answer_details sad
    WHERE sad.student_id = p_student_id
      AND sad.test_id = p_test_id
    GROUP BY sad.objective_code, sad.error_type
    ORDER BY error_count DESC;
END;
$$ LANGUAGE plpgsql;

-- Fonction: Préparer données pour clustering (vecteur features)
CREATE OR REPLACE FUNCTION prepare_clustering_data(p_class_id BIGINT, p_subject VARCHAR, p_level VARCHAR)
RETURNS TABLE (
    student_id BIGINT,
    score_global DECIMAL,
    error_obj_1 DECIMAL,
    error_obj_2 DECIMAL,
    error_obj_3 DECIMAL,
    error_obj_4 DECIMAL,
    error_obj_5 DECIMAL,
    avg_time DECIMAL,
    max_difficulty_mastered VARCHAR
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        trs.student_id,
        trs.score_global,
        -- Taux d'erreur par objectif (à extraire du JSONB)
        COALESCE((trs.errors_by_objective->>'obj_1')::DECIMAL, 0) as error_obj_1,
        COALESCE((trs.errors_by_objective->>'obj_2')::DECIMAL, 0) as error_obj_2,
        COALESCE((trs.errors_by_objective->>'obj_3')::DECIMAL, 0) as error_obj_3,
        COALESCE((trs.errors_by_objective->>'obj_4')::DECIMAL, 0) as error_obj_4,
        COALESCE((trs.errors_by_objective->>'obj_5')::DECIMAL, 0) as error_obj_5,
        trs.average_time_per_question,
        CASE 
            WHEN trs.score_hard >= 70 THEN 'hard'
            WHEN trs.score_medium >= 70 THEN 'medium'
            ELSE 'easy'
        END as max_difficulty_mastered
    FROM test_results_summary trs
    JOIN students s ON trs.student_id = s.id
    WHERE s.class_level = p_level
      AND trs.subject = p_subject
    ORDER BY trs.student_id;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- 11. PERMISSIONS ET SÉCURITÉ
-- =====================================================

-- Permissions pour les nouvelles tables
GRANT SELECT, INSERT, UPDATE, DELETE ON student_answer_details TO tarl_assessment_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON test_results_summary TO tarl_assessment_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON learning_groups TO tarl_assessment_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON learning_group_students TO tarl_assessment_user;
GRANT SELECT ON objective_error_types TO tarl_assessment_user;

-- Permissions sur les séquences
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO tarl_assessment_user;

-- =====================================================
-- 12. VÉRIFICATION
-- =====================================================

-- Vérifier que toutes les tables sont créées
SELECT 
    tablename, 
    schemaname 
FROM pg_tables 
WHERE tablename IN (
    'student_answer_details',
    'test_results_summary', 
    'learning_groups',
    'learning_group_students',
    'objective_error_types'
)
ORDER BY tablename;

-- Vérifier les colonnes ajoutées
SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'placement_test_questions' 
  AND column_name IN ('error_type', 'objective_code');

-- =====================================================
-- FIN DE LA MIGRATION
-- =====================================================

-- Afficher résumé
SELECT 
    'Migration terminée avec succès' as status,
    (SELECT COUNT(*) FROM student_answer_details) as student_answer_details_count,
    (SELECT COUNT(*) FROM test_results_summary) as test_results_summary_count,
    (SELECT COUNT(*) FROM learning_groups) as learning_groups_count,
    (SELECT COUNT(*) FROM objective_error_types) as error_types_count;

