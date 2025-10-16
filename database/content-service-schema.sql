-- Database: tarl_content

-- Drop existing tables if they exist
DROP TABLE IF EXISTS content CASCADE;

-- Create content table
CREATE TABLE content (
    id BIGSERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    content_type VARCHAR(50) NOT NULL, -- VIDEO, PDF, EXERCISE, etc.
    content_url TEXT NOT NULL,
    skill_level VARCHAR(50) NOT NULL, -- BEGINNER, INTERMEDIATE, ADVANCED
    subject VARCHAR(100) NOT NULL,
    thumbnail_url TEXT,
    duration INTEGER, -- in minutes
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_content_subject ON content(subject);
CREATE INDEX idx_content_skill_level ON content(skill_level);
CREATE INDEX idx_content_content_type ON content(content_type);

-- Insert sample data
INSERT INTO content (title, description, content_type, content_url, skill_level, subject, duration) VALUES
('Introduction to Addition', 'Learn the basics of addition with visual examples', 'VIDEO', 'https://example.com/addition-video.mp4', 'BEGINNER', 'Mathematics', 15),
('Reading Comprehension Exercise', 'Practice reading comprehension with short stories', 'EXERCISE', 'https://example.com/reading-exercise.pdf', 'INTERMEDIATE', 'Reading', 30),
('Multiplication Tables', 'Interactive multiplication tables for practice', 'PDF', 'https://example.com/multiplication-tables.pdf', 'BEGINNER', 'Mathematics', 20);

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_content_updated_at BEFORE UPDATE
ON content FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();