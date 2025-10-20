-- ============================================================================
-- CRÉATION DE LA TABLE student_answer_details
-- ============================================================================
-- Table pour stocker les détails des réponses des élèves
-- Utilisée pour l'analyse détaillée et le clustering K-Means
-- ============================================================================

\c tarl_assessments;

-- Créer la table student_answer_details
CREATE TABLE IF NOT EXISTS student_answer_details (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    question_id BIGINT NOT NULL,
    objective_id BIGINT,
    objective_code VARCHAR(50),
    question_text TEXT,
    student_answer TEXT,
    correct_answer TEXT,
    is_correct BOOLEAN NOT NULL DEFAULT FALSE,
    error_type VARCHAR(100),
    error_analysis TEXT,
    difficulty_level VARCHAR(20),
    time_spent_seconds INTEGER DEFAULT 0,
    points_earned DOUBLE PRECISION,
    max_points DOUBLE PRECISION,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT fk_answer_details_test 
        FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE,
    CONSTRAINT fk_answer_details_question 
        FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
    CONSTRAINT fk_answer_details_objective 
        FOREIGN KEY (objective_id) REFERENCES objectives(id) ON DELETE SET NULL
);

-- Index pour améliorer les performances
CREATE INDEX IF NOT EXISTS idx_answer_details_student 
    ON student_answer_details(student_id);

CREATE INDEX IF NOT EXISTS idx_answer_details_test 
    ON student_answer_details(test_id);

CREATE INDEX IF NOT EXISTS idx_answer_details_question 
    ON student_answer_details(question_id);

CREATE INDEX IF NOT EXISTS idx_answer_details_objective 
    ON student_answer_details(objective_id);

CREATE INDEX IF NOT EXISTS idx_answer_details_student_test 
    ON student_answer_details(student_id, test_id);

CREATE INDEX IF NOT EXISTS idx_answer_details_objective_code 
    ON student_answer_details(objective_code);

-- Vérifier la création
\echo '✅ Table student_answer_details créée avec succès!'
\d student_answer_details

