-- =====================================================
-- Création de la table student_answer_details
-- Pour stocker les détails des réponses des étudiants avec analyse complète
-- =====================================================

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
    is_correct BOOLEAN NOT NULL,
    error_type VARCHAR(100),
    error_analysis TEXT,
    difficulty_level VARCHAR(20),
    time_spent_seconds INTEGER DEFAULT 0,
    points_earned DECIMAL(5,2),
    max_points DECIMAL(5,2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Index pour les recherches fréquentes
CREATE INDEX IF NOT EXISTS idx_student_answer_details_student_test 
    ON student_answer_details(student_id, test_id);

CREATE INDEX IF NOT EXISTS idx_student_answer_details_student 
    ON student_answer_details(student_id);

CREATE INDEX IF NOT EXISTS idx_student_answer_details_test 
    ON student_answer_details(test_id);

CREATE INDEX IF NOT EXISTS idx_student_answer_details_question 
    ON student_answer_details(question_id);

CREATE INDEX IF NOT EXISTS idx_student_answer_details_objective 
    ON student_answer_details(objective_id);

-- Commentaires
COMMENT ON TABLE student_answer_details IS 'Détails complets des réponses des étudiants avec analyse d''erreurs';
COMMENT ON COLUMN student_answer_details.error_type IS 'Type d''erreur basé sur le domaine de compétence';
COMMENT ON COLUMN student_answer_details.error_analysis IS 'Analyse fine de l''erreur (calcul vs compréhension)';
COMMENT ON COLUMN student_answer_details.difficulty_level IS 'Niveau de difficulté: easy, medium, hard';
COMMENT ON COLUMN student_answer_details.points_earned IS 'Points obtenus pour cette question';
COMMENT ON COLUMN student_answer_details.max_points IS 'Points maximum possibles pour cette question';

