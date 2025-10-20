-- Créer la table student_answer_details sans foreign key vers students
-- (car students est dans une autre base de données)

DROP TABLE IF EXISTS student_answer_details CASCADE;

CREATE TABLE student_answer_details (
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
    points_earned DOUBLE PRECISION DEFAULT 0.0,
    max_points DOUBLE PRECISION DEFAULT 1.0,
    created_at TIMESTAMP DEFAULT NOW(),
    
    -- Foreign keys uniquement pour les tables locales
    CONSTRAINT fk_sad_test FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE,
    CONSTRAINT fk_sad_question FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE,
    CONSTRAINT fk_sad_objective FOREIGN KEY (objective_id) REFERENCES objectives(id) ON DELETE SET NULL
);

-- Index pour améliorer les performances
CREATE INDEX idx_sad_student_test ON student_answer_details(student_id, test_id);
CREATE INDEX idx_sad_test ON student_answer_details(test_id);
CREATE INDEX idx_sad_objective ON student_answer_details(objective_id);
CREATE INDEX idx_sad_is_correct ON student_answer_details(is_correct);
CREATE INDEX idx_sad_created_at ON student_answer_details(created_at);

\echo 'Table student_answer_details créée avec succès !'

-- Vérifier
SELECT COUNT(*) as nombre_colonnes 
FROM information_schema.columns 
WHERE table_name = 'student_answer_details';

