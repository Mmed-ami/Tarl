-- Database: tarl_ai

-- Drop existing tables if they exist
DROP TABLE IF EXISTS path_steps CASCADE;
DROP TABLE IF EXISTS learning_paths CASCADE;

-- Create learning_paths table
CREATE TABLE learning_paths (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    subject VARCHAR(100) NOT NULL,
    current_level VARCHAR(50) NOT NULL,
    target_level VARCHAR(50) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create path_steps table
CREATE TABLE path_steps (
    id BIGSERIAL PRIMARY KEY,
    learning_path_id BIGINT NOT NULL,
    step_order INTEGER NOT NULL,
    content_id BIGINT NOT NULL,
    content_type VARCHAR(50) NOT NULL, -- VIDEO, PDF, EXERCISE, etc.
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_duration INTEGER, -- in minutes
    skill_level VARCHAR(50) NOT NULL, -- BEGINNER, INTERMEDIATE, ADVANCED
    status VARCHAR(50) DEFAULT 'PENDING', -- PENDING, IN_PROGRESS, COMPLETED
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (learning_path_id) REFERENCES learning_paths(id) ON DELETE CASCADE
);

-- Create indexes
CREATE INDEX idx_learning_paths_user_id ON learning_paths(user_id);
CREATE INDEX idx_learning_paths_subject ON learning_paths(subject);
CREATE INDEX idx_path_steps_learning_path_id ON path_steps(learning_path_id);
CREATE INDEX idx_path_steps_status ON path_steps(status);

-- Insert sample data
INSERT INTO learning_paths (user_id, subject, current_level, target_level) VALUES
(1, 'Mathematics', 'BEGINNER', 'INTERMEDIATE'),
(2, 'Reading', 'BEGINNER', 'ADVANCED');

INSERT INTO path_steps (learning_path_id, step_order, content_id, content_type, title, description, estimated_duration, skill_level) VALUES
(1, 1, 1, 'VIDEO', 'Introduction to Addition', 'Learn the basics of addition with visual examples', 15, 'BEGINNER'),
(1, 2, 2, 'EXERCISE', 'Addition Practice', 'Practice addition problems with immediate feedback', 20, 'BEGINNER');

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers to automatically update updated_at
CREATE TRIGGER update_learning_paths_updated_at BEFORE UPDATE
ON learning_paths FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_path_steps_updated_at BEFORE UPDATE
ON path_steps FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();