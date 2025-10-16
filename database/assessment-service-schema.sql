
-- Database: tarl_assessments

-- Drop existing tables if they exist
DROP TABLE IF EXISTS test_sessions CASCADE;
DROP TABLE IF EXISTS test_results CASCADE;
DROP TABLE IF EXISTS student_levels CASCADE;
DROP TABLE IF EXISTS assessment_questions CASCADE;
DROP TABLE IF EXISTS assessments CASCADE;

-- Create student_levels table
CREATE TABLE student_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    level VARCHAR(10) NOT NULL, -- CE1, CE2, CE3, CE4, CE5, CE6
    last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create test_results table
CREATE TABLE test_results (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    test_level VARCHAR(10) NOT NULL, -- CE1, CE2, CE3, CE4, CE5, CE6
    score DECIMAL(5,2), -- Percentage score
    passed BOOLEAN, -- true if score >= 70%
    correct_answers INTEGER,
    total_questions INTEGER,
    time_spent INTEGER, -- in seconds
    test_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create test_sessions table
CREATE TABLE test_sessions (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    starting_level VARCHAR(10) NOT NULL, -- CE1, CE2, CE3, CE4, CE5, CE6
    current_level VARCHAR(10), -- Current level being tested
    final_level VARCHAR(10), -- Final validated level
    tests_taken INTEGER DEFAULT 0, -- Number of tests taken in this session
    session_start TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_end TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE, -- Whether the session is completed
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create assessments table (keeping existing structure for compatibility)
CREATE TABLE assessments (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    skill_level VARCHAR(50) NOT NULL,
    assessment_type VARCHAR(50) NOT NULL,
    score DECIMAL(5,2),
    max_score DECIMAL(5,2),
    started_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP WITH TIME ZONE,
    time_spent INTEGER, -- in seconds
    status VARCHAR(50) DEFAULT 'IN_PROGRESS',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create assessment_questions table (keeping existing structure for compatibility)
CREATE TABLE assessment_questions (
    id BIGSERIAL PRIMARY KEY,
    assessment_id BIGINT NOT NULL,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) NOT NULL, -- MULTIPLE_CHOICE, OPEN_ENDED, etc.
    options JSONB, -- For multiple choice questions
    correct_answer TEXT,
    user_answer TEXT,
    score DECIMAL(5,2),
    max_score DECIMAL(5,2) DEFAULT 1.00,
    difficulty_level VARCHAR(50),
    time_spent INTEGER, -- in seconds
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (assessment_id) REFERENCES assessments(id) ON DELETE CASCADE
);

-- Create indexes
CREATE INDEX idx_student_levels_student_id ON student_levels(student_id);
CREATE INDEX idx_student_levels_subject ON student_levels(subject);
CREATE INDEX idx_test_results_student_id ON test_results(student_id);
CREATE INDEX idx_test_results_subject ON test_results(subject);
CREATE INDEX idx_test_sessions_student_id ON test_sessions(student_id);
CREATE INDEX idx_test_sessions_subject ON test_sessions(subject);
CREATE INDEX idx_test_sessions_completed ON test_sessions(completed);
CREATE INDEX idx_assessments_user_id ON assessments(user_id);
CREATE INDEX idx_assessments_subject ON assessments(subject);
CREATE INDEX idx_assessments_skill_level ON assessments(skill_level);
CREATE INDEX idx_assessments_status ON assessments(status);
CREATE INDEX idx_assessment_questions_assessment_id ON assessment_questions(assessment_id);

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers to automatically update updated_at
CREATE TRIGGER update_student_levels_updated_at BEFORE UPDATE
ON student_levels FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_test_results_updated_at BEFORE UPDATE
ON test_results FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_test_sessions_updated_at BEFORE UPDATE
ON test_sessions FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_assessments_updated_at BEFORE UPDATE
ON assessments FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_assessment_questions_updated_at BEFORE UPDATE
ON assessment_questions FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();
