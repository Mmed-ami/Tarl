-- ============================================================================
-- NOUVEAU SCHÉMA TARL_ASSESSMENTS V2
-- Logique TARL : 10 objectifs × 3 questions (facile, moyenne, difficile)
-- 3 parcours différenciés basés sur clustering K-means
-- ============================================================================

\c tarl_assessments;

-- Message de début
DO $$
BEGIN
    RAISE NOTICE '🚀 CRÉATION DU NOUVEAU SCHÉMA TARL_ASSESSMENTS V2...';
END $$;

-- ============================================================================
-- FONCTION UTILITAIRE : Mise à jour automatique du timestamp
-- ============================================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- ============================================================================
-- TABLE 1 : placement_tests
-- Tests de positionnement par niveau (CE1-CE6) et matière
-- ============================================================================

CREATE TABLE placement_tests (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,  -- CE1, CE2, CE3, CE4, CE5, CE6
    subject VARCHAR(50) NOT NULL, -- maths, arabe, francais
    test_name VARCHAR(200) NOT NULL,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    duration_minutes INTEGER DEFAULT 45, -- Durée estimée
    passing_score DOUBLE PRECISION DEFAULT 70.0, -- Score minimum de réussite (%)
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    created_by BIGINT,
    CONSTRAINT uk_level_subject UNIQUE (level, subject)
);

-- Index pour performance
CREATE INDEX idx_placement_tests_level ON placement_tests(level);
CREATE INDEX idx_placement_tests_subject ON placement_tests(subject);
CREATE INDEX idx_placement_tests_active ON placement_tests(is_active);

-- Trigger de mise à jour
CREATE TRIGGER update_placement_tests_updated_at 
    BEFORE UPDATE ON placement_tests 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table placement_tests créée';
END $$;

-- ============================================================================
-- TABLE 2 : objectives
-- 10 objectifs d'apprentissage par test
-- ============================================================================

CREATE TABLE objectives (
    id BIGSERIAL PRIMARY KEY,
    placement_test_id BIGINT NOT NULL,
    objective_number INTEGER NOT NULL CHECK (objective_number BETWEEN 1 AND 10),
    title VARCHAR(500) NOT NULL,
    title_ar VARCHAR(500), -- Titre en arabe
    description TEXT,
    code VARCHAR(50) NOT NULL UNIQUE, -- Ex: CE6-MATH-OBJ-01
    competency_domain VARCHAR(100), -- Domaine de compétence
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (placement_test_id) REFERENCES placement_tests(id) ON DELETE CASCADE
);

-- Index
CREATE INDEX idx_objectives_test_id ON objectives(placement_test_id);
CREATE INDEX idx_objectives_code ON objectives(code);

-- Trigger
CREATE TRIGGER update_objectives_updated_at 
    BEFORE UPDATE ON objectives 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table objectives créée';
END $$;

-- ============================================================================
-- TABLE 3 : questions
-- 3 questions par objectif (facile, moyenne, difficile) = 30 questions/test
-- ============================================================================

CREATE TABLE questions (
    id BIGSERIAL PRIMARY KEY,
    objective_id BIGINT NOT NULL,
    question_text TEXT NOT NULL,
    question_text_ar TEXT, -- Question en arabe
    question_type VARCHAR(50) NOT NULL, -- MULTIPLE_CHOICE, TRUE_FALSE, SHORT_ANSWER, CALCULATION
    difficulty_level VARCHAR(20) NOT NULL, -- FACILE, MOYENNE, DIFFICILE
    difficulty_order INTEGER NOT NULL CHECK (difficulty_order BETWEEN 1 AND 3), -- 1=Facile, 2=Moyenne, 3=Difficile
    correct_answer TEXT NOT NULL,
    option_a TEXT,
    option_b TEXT,
    option_c TEXT,
    option_d TEXT,
    explanation TEXT, -- Explication de la réponse
    explanation_ar TEXT, -- Explication en arabe
    points DOUBLE PRECISION NOT NULL DEFAULT 1.0,
    time_limit_seconds INTEGER,
    image_url VARCHAR(500),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (objective_id) REFERENCES objectives(id) ON DELETE CASCADE
);

-- Index
CREATE INDEX idx_questions_objective_id ON questions(objective_id);
CREATE INDEX idx_questions_active ON questions(is_active);
CREATE INDEX idx_questions_difficulty ON questions(difficulty_level);

-- Trigger
CREATE TRIGGER update_questions_updated_at 
    BEFORE UPDATE ON questions 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table questions créée';
END $$;

-- ============================================================================
-- TABLE 4 : test_sessions
-- Session lorsqu'un élève passe un test
-- ============================================================================

CREATE TABLE test_sessions (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    session_status VARCHAR(20) DEFAULT 'in_progress', -- in_progress, completed, abandoned
    started_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    total_time_seconds INTEGER DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE
);

-- Index
CREATE INDEX idx_test_sessions_student_id ON test_sessions(student_id);
CREATE INDEX idx_test_sessions_test_id ON test_sessions(test_id);
CREATE INDEX idx_test_sessions_status ON test_sessions(session_status);
CREATE INDEX idx_test_sessions_subject ON test_sessions(subject);

-- Trigger
CREATE TRIGGER update_test_sessions_updated_at 
    BEFORE UPDATE ON test_sessions 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table test_sessions créée';
END $$;

-- ============================================================================
-- TABLE 5 : student_answers
-- Réponses détaillées de l'élève pour chaque question
-- ============================================================================

CREATE TABLE student_answers (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    student_answer TEXT,
    is_correct BOOLEAN NOT NULL,
    time_spent_seconds INTEGER DEFAULT 0,
    answered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES test_sessions(id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- Index
CREATE INDEX idx_student_answers_session_id ON student_answers(session_id);
CREATE INDEX idx_student_answers_question_id ON student_answers(question_id);
CREATE INDEX idx_student_answers_student_id ON student_answers(student_id);
CREATE INDEX idx_student_answers_correct ON student_answers(is_correct);

DO $$
BEGIN
    RAISE NOTICE '✅ Table student_answers créée';
END $$;

-- ============================================================================
-- TABLE 6 : test_results
-- Résultats globaux par session avec détails par difficulté et objectif
-- ============================================================================

CREATE TABLE test_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL UNIQUE,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    
    -- Scores globaux
    score_global DOUBLE PRECISION NOT NULL, -- Score global en %
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    
    -- Scores par difficulté
    score_facile DOUBLE PRECISION, -- Score questions faciles
    score_moyenne DOUBLE PRECISION, -- Score questions moyennes
    score_difficile DOUBLE PRECISION, -- Score questions difficiles
    
    -- Scores par objectif (JSON)
    scores_by_objective JSONB, -- {"obj1": 66.7, "obj2": 100, ...}
    
    -- Analyse des erreurs
    total_errors INTEGER DEFAULT 0,
    errors_by_objective JSONB, -- {"obj1": 1, "obj2": 0, ...}
    error_types JSONB, -- Types d'erreurs dominants
    
    -- Temps
    total_time_seconds INTEGER NOT NULL,
    average_time_per_question DOUBLE PRECISION,
    
    -- Dates
    test_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    
    FOREIGN KEY (session_id) REFERENCES test_sessions(id) ON DELETE CASCADE,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE
);

-- Index
CREATE INDEX idx_test_results_student_id ON test_results(student_id);
CREATE INDEX idx_test_results_test_id ON test_results(test_id);
CREATE INDEX idx_test_results_session_id ON test_results(session_id);
CREATE INDEX idx_test_results_subject ON test_results(subject);
CREATE INDEX idx_test_results_score ON test_results(score_global);

-- Trigger
CREATE TRIGGER update_test_results_updated_at 
    BEFORE UPDATE ON test_results 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table test_results créée';
END $$;

-- ============================================================================
-- TABLE 7 : student_levels
-- Niveau actuel de l'élève par matière
-- ============================================================================

CREATE TABLE student_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, francais
    administrative_level VARCHAR(10) NOT NULL, -- Niveau administratif (classe réelle)
    pedagogical_level VARCHAR(10), -- Niveau pédagogique (basé sur tests)
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    CONSTRAINT uk_student_subject UNIQUE (student_id, subject)
);

-- Index
CREATE INDEX idx_student_levels_student_id ON student_levels(student_id);
CREATE INDEX idx_student_levels_subject ON student_levels(subject);

-- Trigger
CREATE TRIGGER update_student_levels_updated_at 
    BEFORE UPDATE ON student_levels 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table student_levels créée';
END $$;

-- ============================================================================
-- TABLE 8 : learning_paths
-- 3 parcours différenciés par niveau/matière
-- ============================================================================

CREATE TABLE learning_paths (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL, -- CE1-CE6
    subject VARCHAR(50) NOT NULL, -- maths, arabe, francais
    path_number INTEGER NOT NULL CHECK (path_number BETWEEN 1 AND 3), -- 1, 2, ou 3
    path_name VARCHAR(200) NOT NULL,
    path_description TEXT,
    
    -- Descriptions des parcours
    -- Parcours 1 : Renforcement des bases
    -- Parcours 2 : Consolidation intermédiaire
    -- Parcours 3 : Maîtrise et enrichissement
    
    objectives TEXT[], -- Objectifs du parcours
    recommended_activities TEXT[], -- Activités recommandées
    expected_duration_weeks INTEGER, -- Durée estimée en semaines
    
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    
    CONSTRAINT uk_level_subject_path UNIQUE (level, subject, path_number)
);

-- Index
CREATE INDEX idx_learning_paths_level ON learning_paths(level);
CREATE INDEX idx_learning_paths_subject ON learning_paths(subject);
CREATE INDEX idx_learning_paths_active ON learning_paths(is_active);

-- Trigger
CREATE TRIGGER update_learning_paths_updated_at 
    BEFORE UPDATE ON learning_paths 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table learning_paths créée';
END $$;

-- ============================================================================
-- TABLE 9 : student_path_assignments
-- Affectation des élèves aux parcours (basé sur K-means)
-- ============================================================================

CREATE TABLE student_path_assignments (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    learning_path_id BIGINT NOT NULL,
    test_result_id BIGINT, -- Résultat ayant déclenché l'affectation
    clustering_analysis_id BIGINT, -- Référence à l'analyse K-means
    
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    path_number INTEGER NOT NULL, -- 1, 2, ou 3
    
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_current BOOLEAN DEFAULT TRUE, -- Affectation actuelle
    
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    
    FOREIGN KEY (learning_path_id) REFERENCES learning_paths(id) ON DELETE CASCADE,
    FOREIGN KEY (test_result_id) REFERENCES test_results(id) ON DELETE SET NULL
);

-- Index
CREATE INDEX idx_student_path_assignments_student_id ON student_path_assignments(student_id);
CREATE INDEX idx_student_path_assignments_path_id ON student_path_assignments(learning_path_id);
CREATE INDEX idx_student_path_assignments_current ON student_path_assignments(is_current);
CREATE INDEX idx_student_path_assignments_subject ON student_path_assignments(subject);

-- Trigger
CREATE TRIGGER update_student_path_assignments_updated_at 
    BEFORE UPDATE ON student_path_assignments 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$
BEGIN
    RAISE NOTICE '✅ Table student_path_assignments créée';
END $$;

-- ============================================================================
-- TABLE 10 : clustering_analysis
-- Résultats de l'analyse K-means pour affectation aux parcours
-- ============================================================================

CREATE TABLE clustering_analysis (
    id BIGSERIAL PRIMARY KEY,
    test_result_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    
    -- Features utilisées pour le clustering
    features JSONB NOT NULL, -- {"score_global": 75, "score_facile": 90, "score_moyenne": 70, ...}
    
    -- Résultat du clustering
    cluster_assigned INTEGER NOT NULL CHECK (cluster_assigned BETWEEN 1 AND 3), -- 1, 2, ou 3
    confidence_score DOUBLE PRECISION, -- Niveau de confiance de l'affectation (0-1)
    
    -- Métadonnées de l'analyse
    algorithm_version VARCHAR(50) DEFAULT 'kmeans-v1',
    analysis_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (test_result_id) REFERENCES test_results(id) ON DELETE CASCADE
);

-- Index
CREATE INDEX idx_clustering_analysis_student_id ON clustering_analysis(student_id);
CREATE INDEX idx_clustering_analysis_test_result_id ON clustering_analysis(test_result_id);
CREATE INDEX idx_clustering_analysis_cluster ON clustering_analysis(cluster_assigned);
CREATE INDEX idx_clustering_analysis_subject ON clustering_analysis(subject);

DO $$
BEGIN
    RAISE NOTICE '✅ Table clustering_analysis créée';
END $$;

-- ============================================================================
-- VUES UTILES
-- ============================================================================

-- Vue : Statistiques des tests par niveau et matière
CREATE VIEW test_statistics AS
SELECT 
    p.level,
    p.subject,
    p.test_name,
    COUNT(DISTINCT tr.student_id) as total_students,
    AVG(tr.score_global) as average_score,
    MIN(tr.score_global) as min_score,
    MAX(tr.score_global) as max_score,
    COUNT(CASE WHEN tr.score_global >= p.passing_score THEN 1 END) as students_passed,
    ROUND(
        COUNT(CASE WHEN tr.score_global >= p.passing_score THEN 1 END) * 100.0 / 
        NULLIF(COUNT(DISTINCT tr.student_id), 0), 
        2
    ) as pass_rate
FROM placement_tests p
LEFT JOIN test_results tr ON p.id = tr.test_id
GROUP BY p.id, p.level, p.subject, p.test_name, p.passing_score;

DO $$
BEGIN
    RAISE NOTICE '✅ Vue test_statistics créée';
END $$;

-- Vue : Affectation actuelle des élèves aux parcours
CREATE VIEW current_student_paths AS
SELECT 
    spa.student_id,
    spa.subject,
    spa.level,
    lp.path_number,
    lp.path_name,
    lp.path_description,
    spa.assigned_at
FROM student_path_assignments spa
JOIN learning_paths lp ON spa.learning_path_id = lp.id
WHERE spa.is_current = TRUE;

DO $$
BEGIN
    RAISE NOTICE '✅ Vue current_student_paths créée';
END $$;

-- ============================================================================
-- MESSAGE FINAL
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
    RAISE NOTICE '✅ NOUVEAU SCHÉMA TARL_ASSESSMENTS V2 CRÉÉ AVEC SUCCÈS !';
    RAISE NOTICE '';
    RAISE NOTICE '📊 10 TABLES CRÉÉES :';
    RAISE NOTICE '   1. placement_tests - Tests par niveau/matière';
    RAISE NOTICE '   2. objectives - 10 objectifs par test';
    RAISE NOTICE '   3. questions - 3 questions par objectif (30 total)';
    RAISE NOTICE '   4. test_sessions - Sessions de tests';
    RAISE NOTICE '   5. student_answers - Réponses détaillées';
    RAISE NOTICE '   6. test_results - Résultats globaux';
    RAISE NOTICE '   7. student_levels - Niveaux des élèves';
    RAISE NOTICE '   8. learning_paths - 3 parcours différenciés';
    RAISE NOTICE '   9. student_path_assignments - Affectations aux parcours';
    RAISE NOTICE '   10. clustering_analysis - Analyse K-means';
    RAISE NOTICE '';
    RAISE NOTICE '📈 2 VUES CRÉÉES :';
    RAISE NOTICE '   - test_statistics - Statistiques des tests';
    RAISE NOTICE '   - current_student_paths - Parcours actuels des élèves';
    RAISE NOTICE '';
    RAISE NOTICE '🎯 LOGIQUE TARL IMPLÉMENTÉE :';
    RAISE NOTICE '   - 10 objectifs × 3 questions = 30 questions/test';
    RAISE NOTICE '   - 3 parcours différenciés (bases, intermédiaire, avancé)';
    RAISE NOTICE '   - Clustering K-means pour affectation intelligente';
    RAISE NOTICE '   - Support bilingue français/arabe';
    RAISE NOTICE '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━';
END $$;

