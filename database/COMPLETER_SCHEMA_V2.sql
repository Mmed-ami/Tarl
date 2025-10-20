-- ============================================================================
-- COMPLÉTER LE SCHÉMA TARL_ASSESSMENTS V2
-- ============================================================================
-- Ajoute les 7 tables manquantes sans toucher aux 3 tables existantes
-- Tables existantes : placement_tests, objectives, questions
-- Tables à créer : test_sessions, student_answers, test_results, 
--                  student_levels, learning_paths, student_path_assignments,
--                  clustering_analysis
-- ============================================================================

\c tarl_assessments;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  COMPLÉTER LE SCHÉMA TARL_ASSESSMENTS V2                    ║';
    RAISE NOTICE '║  Ajout de 7 tables manquantes                               ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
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
-- TABLE 1 : test_sessions
-- Session lorsqu'un élève passe un test
-- ============================================================================

CREATE TABLE IF NOT EXISTS test_sessions (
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

CREATE INDEX IF NOT EXISTS idx_test_sessions_student_id ON test_sessions(student_id);
CREATE INDEX IF NOT EXISTS idx_test_sessions_test_id ON test_sessions(test_id);
CREATE INDEX IF NOT EXISTS idx_test_sessions_status ON test_sessions(session_status);
CREATE INDEX IF NOT EXISTS idx_test_sessions_subject ON test_sessions(subject);

CREATE TRIGGER update_test_sessions_updated_at 
    BEFORE UPDATE ON test_sessions 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$ BEGIN RAISE NOTICE '✅ Table test_sessions créée'; END $$;

-- ============================================================================
-- TABLE 2 : student_answers
-- Réponses détaillées de l'élève pour chaque question
-- ============================================================================

CREATE TABLE IF NOT EXISTS student_answers (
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

CREATE INDEX IF NOT EXISTS idx_student_answers_session_id ON student_answers(session_id);
CREATE INDEX IF NOT EXISTS idx_student_answers_question_id ON student_answers(question_id);
CREATE INDEX IF NOT EXISTS idx_student_answers_student_id ON student_answers(student_id);
CREATE INDEX IF NOT EXISTS idx_student_answers_correct ON student_answers(is_correct);

DO $$ BEGIN RAISE NOTICE '✅ Table student_answers créée'; END $$;

-- ============================================================================
-- TABLE 3 : test_results
-- Résultats globaux par session avec détails par difficulté et objectif
-- ============================================================================

CREATE TABLE IF NOT EXISTS test_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL UNIQUE,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    
    -- Scores globaux
    score_global DOUBLE PRECISION NOT NULL,
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    
    -- Scores par difficulté
    score_facile DOUBLE PRECISION,
    score_moyenne DOUBLE PRECISION,
    score_difficile DOUBLE PRECISION,
    
    -- Scores par objectif (JSON)
    scores_by_objective JSONB,
    
    -- Analyse des erreurs
    total_errors INTEGER DEFAULT 0,
    errors_by_objective JSONB,
    error_types JSONB,
    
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

CREATE INDEX IF NOT EXISTS idx_test_results_student_id ON test_results(student_id);
CREATE INDEX IF NOT EXISTS idx_test_results_test_id ON test_results(test_id);
CREATE INDEX IF NOT EXISTS idx_test_results_session_id ON test_results(session_id);
CREATE INDEX IF NOT EXISTS idx_test_results_subject ON test_results(subject);
CREATE INDEX IF NOT EXISTS idx_test_results_score ON test_results(score_global);

CREATE TRIGGER update_test_results_updated_at 
    BEFORE UPDATE ON test_results 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$ BEGIN RAISE NOTICE '✅ Table test_results créée'; END $$;

-- ============================================================================
-- TABLE 4 : student_levels
-- Niveau actuel de l'élève par matière
-- ============================================================================

CREATE TABLE IF NOT EXISTS student_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    administrative_level VARCHAR(10) NOT NULL,
    pedagogical_level VARCHAR(10),
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    CONSTRAINT uk_student_subject UNIQUE (student_id, subject)
);

CREATE INDEX IF NOT EXISTS idx_student_levels_student_id ON student_levels(student_id);
CREATE INDEX IF NOT EXISTS idx_student_levels_subject ON student_levels(subject);

CREATE TRIGGER update_student_levels_updated_at 
    BEFORE UPDATE ON student_levels 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$ BEGIN RAISE NOTICE '✅ Table student_levels créée'; END $$;

-- ============================================================================
-- TABLE 5 : learning_paths
-- 3 parcours différenciés par niveau/matière
-- ============================================================================

CREATE TABLE IF NOT EXISTS learning_paths (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,
    subject VARCHAR(50) NOT NULL,
    path_number INTEGER NOT NULL CHECK (path_number BETWEEN 1 AND 3),
    path_name VARCHAR(200) NOT NULL,
    path_description TEXT,
    objectives TEXT[],
    recommended_activities TEXT[],
    expected_duration_weeks INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    CONSTRAINT uk_level_subject_path UNIQUE (level, subject, path_number)
);

CREATE INDEX IF NOT EXISTS idx_learning_paths_level ON learning_paths(level);
CREATE INDEX IF NOT EXISTS idx_learning_paths_subject ON learning_paths(subject);
CREATE INDEX IF NOT EXISTS idx_learning_paths_active ON learning_paths(is_active);

CREATE TRIGGER update_learning_paths_updated_at 
    BEFORE UPDATE ON learning_paths 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$ BEGIN RAISE NOTICE '✅ Table learning_paths créée'; END $$;

-- ============================================================================
-- TABLE 6 : student_path_assignments
-- Affectation des élèves aux parcours (basé sur K-means)
-- ============================================================================

CREATE TABLE IF NOT EXISTS student_path_assignments (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    learning_path_id BIGINT NOT NULL,
    test_result_id BIGINT,
    clustering_analysis_id BIGINT,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    path_number INTEGER NOT NULL,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (learning_path_id) REFERENCES learning_paths(id) ON DELETE CASCADE,
    FOREIGN KEY (test_result_id) REFERENCES test_results(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_student_path_assignments_student_id ON student_path_assignments(student_id);
CREATE INDEX IF NOT EXISTS idx_student_path_assignments_path_id ON student_path_assignments(learning_path_id);
CREATE INDEX IF NOT EXISTS idx_student_path_assignments_current ON student_path_assignments(is_current);
CREATE INDEX IF NOT EXISTS idx_student_path_assignments_subject ON student_path_assignments(subject);

CREATE TRIGGER update_student_path_assignments_updated_at 
    BEFORE UPDATE ON student_path_assignments 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

DO $$ BEGIN RAISE NOTICE '✅ Table student_path_assignments créée'; END $$;

-- ============================================================================
-- TABLE 7 : clustering_analysis
-- Résultats de l'analyse K-means pour affectation aux parcours
-- ============================================================================

CREATE TABLE IF NOT EXISTS clustering_analysis (
    id BIGSERIAL PRIMARY KEY,
    test_result_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    level VARCHAR(10) NOT NULL,
    features JSONB NOT NULL,
    cluster_assigned INTEGER NOT NULL CHECK (cluster_assigned BETWEEN 1 AND 3),
    confidence_score DOUBLE PRECISION,
    algorithm_version VARCHAR(50) DEFAULT 'kmeans-v1',
    analysis_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_result_id) REFERENCES test_results(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_clustering_analysis_student_id ON clustering_analysis(student_id);
CREATE INDEX IF NOT EXISTS idx_clustering_analysis_test_result_id ON clustering_analysis(test_result_id);
CREATE INDEX IF NOT EXISTS idx_clustering_analysis_cluster ON clustering_analysis(cluster_assigned);
CREATE INDEX IF NOT EXISTS idx_clustering_analysis_subject ON clustering_analysis(subject);

DO $$ BEGIN RAISE NOTICE '✅ Table clustering_analysis créée'; END $$;

-- ============================================================================
-- VUES UTILES
-- ============================================================================

-- Vue : Statistiques des tests par niveau et matière
CREATE OR REPLACE VIEW test_statistics AS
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

DO $$ BEGIN RAISE NOTICE '✅ Vue test_statistics créée'; END $$;

-- Vue : Affectation actuelle des élèves aux parcours
CREATE OR REPLACE VIEW current_student_paths AS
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

DO $$ BEGIN RAISE NOTICE '✅ Vue current_student_paths créée'; END $$;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ SCHÉMA V2 COMPLET CRÉÉ AVEC SUCCÈS                      ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- Liste des tables
SELECT 
    '📊 TABLES CRÉÉES :' AS info;

SELECT 
    tablename AS "Table",
    pg_size_pretty(pg_total_relation_size(schemaname||'.'||tablename)) AS "Taille"
FROM pg_tables 
WHERE schemaname = 'public'
AND tablename NOT LIKE '%_seq'
ORDER BY tablename;

-- Résumé
DO $$
DECLARE
    count_tables INTEGER;
    count_views INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_tables FROM pg_tables WHERE schemaname = 'public';
    SELECT COUNT(*) INTO count_views FROM pg_views WHERE schemaname = 'public';
    
    RAISE NOTICE '';
    RAISE NOTICE '📊 RÉSUMÉ :';
    RAISE NOTICE '   • Tables : %', count_tables;
    RAISE NOTICE '   • Vues : %', count_views;
    RAISE NOTICE '';
    RAISE NOTICE '🎯 STRUCTURE V2 COMPLÈTE :';
    RAISE NOTICE '   1. placement_tests ✅';
    RAISE NOTICE '   2. objectives ✅';
    RAISE NOTICE '   3. questions ✅';
    RAISE NOTICE '   4. test_sessions ✅ (nouveau)';
    RAISE NOTICE '   5. student_answers ✅ (nouveau)';
    RAISE NOTICE '   6. test_results ✅ (nouveau)';
    RAISE NOTICE '   7. student_levels ✅ (nouveau)';
    RAISE NOTICE '   8. learning_paths ✅ (nouveau)';
    RAISE NOTICE '   9. student_path_assignments ✅ (nouveau)';
    RAISE NOTICE '   10. clustering_analysis ✅ (nouveau)';
    RAISE NOTICE '';
    RAISE NOTICE '📈 Vues : test_statistics, current_student_paths';
    RAISE NOTICE '';
END $$;

