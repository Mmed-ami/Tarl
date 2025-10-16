-- Database: tarl_analytics

-- Drop existing tables if they exist
DROP TABLE IF EXISTS class_performance CASCADE;
DROP TABLE IF EXISTS user_progress CASCADE;

-- Create user_progress table
CREATE TABLE user_progress (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    skill_level VARCHAR(50) NOT NULL,
    progress_percentage DECIMAL(5,2) NOT NULL,
    time_spent INTEGER NOT NULL, -- in minutes
    last_activity TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create class_performance table
CREATE TABLE class_performance (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL,
    class_name VARCHAR(255) NOT NULL,
    subject VARCHAR(100) NOT NULL,
    average_progress DECIMAL(5,2) NOT NULL,
    student_count INTEGER NOT NULL,
    completed_assessments INTEGER NOT NULL,
    average_score DECIMAL(5,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_user_progress_user_id ON user_progress(user_id);
CREATE INDEX idx_user_progress_subject ON user_progress(subject);
CREATE INDEX idx_user_progress_skill_level ON user_progress(skill_level);
CREATE INDEX idx_class_performance_class_id ON class_performance(class_id);
CREATE INDEX idx_class_performance_subject ON class_performance(subject);

-- Insert sample data
INSERT INTO user_progress (user_id, subject, skill_level, progress_percentage, time_spent) VALUES
(1, 'Mathematics', 'BEGINNER', 75.00, 120),
(2, 'Reading', 'INTERMEDIATE', 60.00, 90);

INSERT INTO class_performance (class_id, class_name, subject, average_progress, student_count, completed_assessments, average_score) VALUES
(1, 'Class A', 'Mathematics', 70.00, 25, 20, 75.00),
(2, 'Class B', 'Reading', 65.00, 22, 18, 70.00);

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers to automatically update updated_at
CREATE TRIGGER update_user_progress_updated_at BEFORE UPDATE
ON user_progress FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_class_performance_updated_at BEFORE UPDATE
ON class_performance FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();