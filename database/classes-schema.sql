-- Database: tarl_users
-- Table pour la gestion des classes

-- Drop existing tables if they exist
DROP TABLE IF EXISTS class_students CASCADE;
DROP TABLE IF EXISTS classes CASCADE;

-- Create classes table
CREATE TABLE classes (
    id BIGSERIAL PRIMARY KEY,
    class_name VARCHAR(20) NOT NULL UNIQUE, -- Ex: 1AEP1, 2AEP2, etc.
    level VARCHAR(10) NOT NULL CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')),
    group_number INTEGER NOT NULL CHECK (group_number IN (1, 2, 3, 4)), -- 1-4
    teacher_id BIGINT REFERENCES teachers(id) ON DELETE SET NULL, -- Enseignant principal
    max_students INTEGER DEFAULT 30, -- Nombre maximum d'élèves
    current_students INTEGER DEFAULT 0, -- Nombre actuel d'élèves
    school VARCHAR(255) DEFAULT 'École TARL',
    academic_year VARCHAR(20) DEFAULT '2024-2025',
    status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE', 'ARCHIVED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(level, group_number, academic_year)
);

-- Create class_students junction table (relation many-to-many)
CREATE TABLE class_students (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL REFERENCES classes(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'ENROLLED' CHECK (status IN ('ENROLLED', 'TRANSFERRED', 'GRADUATED', 'DROPPED')),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(class_id, student_id)
);

-- Create indexes for better performance
CREATE INDEX idx_classes_level ON classes(level);
CREATE INDEX idx_classes_group_number ON classes(group_number);
CREATE INDEX idx_classes_teacher_id ON classes(teacher_id);
CREATE INDEX idx_classes_status ON classes(status);
CREATE INDEX idx_classes_academic_year ON classes(academic_year);

CREATE INDEX idx_class_students_class_id ON class_students(class_id);
CREATE INDEX idx_class_students_student_id ON class_students(student_id);
CREATE INDEX idx_class_students_status ON class_students(status);

-- Create triggers to automatically update updated_at
CREATE TRIGGER update_classes_updated_at BEFORE UPDATE
ON classes FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_class_students_updated_at BEFORE UPDATE
ON class_students FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- Trigger pour mettre à jour le nombre d'élèves dans la classe
CREATE OR REPLACE FUNCTION update_class_student_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE classes 
        SET current_students = current_students + 1 
        WHERE id = NEW.class_id AND NEW.status = 'ENROLLED';
    ELSIF TG_OP = 'UPDATE' THEN
        IF OLD.status = 'ENROLLED' AND NEW.status != 'ENROLLED' THEN
            UPDATE classes 
            SET current_students = current_students - 1 
            WHERE id = NEW.class_id;
        ELSIF OLD.status != 'ENROLLED' AND NEW.status = 'ENROLLED' THEN
            UPDATE classes 
            SET current_students = current_students + 1 
            WHERE id = NEW.class_id;
        END IF;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE classes 
        SET current_students = current_students - 1 
        WHERE id = OLD.class_id AND OLD.status = 'ENROLLED';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_class_student_count
AFTER INSERT OR UPDATE OR DELETE ON class_students
FOR EACH ROW EXECUTE FUNCTION update_class_student_count();

-- Insert default classes for each level (CE1 to CE6)
-- CE1 Classes
INSERT INTO classes (class_name, level, group_number) VALUES
('1AEP1', 'CE1', 1),
('1AEP2', 'CE1', 2),
('1AEP3', 'CE1', 3),
('1AEP4', 'CE1', 4);

-- CE2 Classes
INSERT INTO classes (class_name, level, group_number) VALUES
('2AEP1', 'CE2', 1),
('2AEP2', 'CE2', 2),
('2AEP3', 'CE2', 3),
('2AEP4', 'CE2', 4);

-- CE3 Classes
INSERT INTO classes (class_name, level, group_number) VALUES
('3AEP1', 'CE3', 1),
('3AEP2', 'CE3', 2),
('3AEP3', 'CE3', 3),
('3AEP4', 'CE3', 4);

-- CE4 Classes
INSERT INTO classes (class_name, level, group_number) VALUES
('4AEP1', 'CE4', 1),
('4AEP2', 'CE4', 2),
('4AEP3', 'CE4', 3),
('4AEP4', 'CE4', 4);

-- CE5 Classes
INSERT INTO classes (class_name, level, group_number) VALUES
('5AEP1', 'CE5', 1),
('5AEP2', 'CE5', 2),
('5AEP3', 'CE5', 3),
('5AEP4', 'CE5', 4);

-- CE6 Classes
INSERT INTO classes (class_name, level, group_number) VALUES
('6AEP1', 'CE6', 1),
('6AEP2', 'CE6', 2),
('6AEP3', 'CE6', 3),
('6AEP4', 'CE6', 4);

-- Vue pour obtenir les statistiques des classes
CREATE VIEW classes_stats AS
SELECT 
    c.id,
    c.class_name,
    c.level,
    c.group_number,
    c.current_students,
    c.max_students,
    c.status,
    CONCAT(t.first_name, ' ', t.last_name) as teacher_name,
    t.email as teacher_email,
    ROUND((c.current_students::DECIMAL / c.max_students) * 100, 2) as occupancy_rate
FROM classes c
LEFT JOIN teachers t ON c.teacher_id = t.id
WHERE c.status = 'ACTIVE'
ORDER BY c.level, c.group_number;

-- Commentaires sur les tables
COMMENT ON TABLE classes IS 'Gestion des classes par niveau (CE1-CE6) avec 4 groupes par niveau';
COMMENT ON TABLE class_students IS 'Association des élèves aux classes';
COMMENT ON VIEW classes_stats IS 'Statistiques des classes avec taux d''occupation et enseignants';

