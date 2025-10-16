-- Database: tarl_placement_tests
-- Schema pour les tests de positionnement en mathématiques selon le cahier des charges TARL

-- Drop existing tables if they exist
DROP TABLE IF EXISTS placement_test_questions CASCADE;
DROP TABLE IF EXISTS placement_test_objectives CASCADE;
DROP TABLE IF EXISTS placement_tests CASCADE;
DROP TABLE IF EXISTS placement_test_sessions CASCADE;
DROP TABLE IF EXISTS placement_test_results CASCADE;
DROP TABLE IF EXISTS student_placement_levels CASCADE;

-- Create placement_tests table
CREATE TABLE placement_tests (
    id BIGSERIAL PRIMARY KEY,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    level VARCHAR(20) NOT NULL, -- pre_bases, debutant, intermediaire, avance, excellent
    level_display_name VARCHAR(50) NOT NULL, -- Pré-bases, Débutant, Intermédiaire, Avancé, Excellent
    description TEXT,
    duration_minutes INTEGER NOT NULL, -- Durée conseillée en minutes
    max_questions INTEGER NOT NULL, -- Nombre maximum de questions
    passing_threshold DECIMAL(5,2) DEFAULT 70.00, -- Seuil de réussite (70%)
    objectives_count INTEGER NOT NULL, -- Nombre d'objectifs d'apprentissage
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create placement_test_objectives table
CREATE TABLE placement_test_objectives (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    objective_number INTEGER NOT NULL, -- Numéro de l'objectif (1, 2, 3, etc.)
    title VARCHAR(255) NOT NULL, -- Titre de l'objectif
    description TEXT, -- Description détaillée de l'objectif
    questions_count INTEGER NOT NULL, -- Nombre de questions pour cet objectif
    passing_threshold DECIMAL(5,2) DEFAULT 70.00, -- Seuil de réussite pour cet objectif
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE
);

-- Create placement_test_questions table
CREATE TABLE placement_test_questions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    objective_id BIGINT NOT NULL,
    question_number INTEGER NOT NULL, -- Numéro de la question dans l'objectif
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) NOT NULL, -- multiple_choice, open_ended, calculation
    options JSONB, -- Pour les questions à choix multiples
    correct_answer TEXT NOT NULL,
    explanation TEXT, -- Explication de la réponse correcte
    difficulty_level VARCHAR(20) DEFAULT 'medium', -- easy, medium, hard
    time_limit_seconds INTEGER DEFAULT 60, -- Temps limite pour cette question
    points DECIMAL(5,2) DEFAULT 1.00, -- Points attribués pour cette question
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE,
    FOREIGN KEY (objective_id) REFERENCES placement_test_objectives(id) ON DELETE CASCADE
);

-- Create placement_test_sessions table
CREATE TABLE placement_test_sessions (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    starting_level VARCHAR(20) NOT NULL, -- Niveau de départ
    current_level VARCHAR(20), -- Niveau actuellement testé
    final_level VARCHAR(20), -- Niveau final déterminé
    session_status VARCHAR(20) DEFAULT 'active', -- active, completed, abandoned
    tests_completed INTEGER DEFAULT 0, -- Nombre de tests complétés
    total_time_spent INTEGER DEFAULT 0, -- Temps total en secondes
    session_start TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_end TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create placement_test_results table
CREATE TABLE placement_test_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    level VARCHAR(20) NOT NULL, -- Niveau testé
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    score_percentage DECIMAL(5,2) NOT NULL,
    passed BOOLEAN NOT NULL, -- true si score >= 70%
    objectives_passed INTEGER NOT NULL, -- Nombre d'objectifs réussis
    objectives_failed INTEGER NOT NULL, -- Nombre d'objectifs échoués
    time_spent INTEGER NOT NULL, -- Temps en secondes
    test_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES placement_test_sessions(id) ON DELETE CASCADE,
    FOREIGN KEY (test_id) REFERENCES placement_tests(id) ON DELETE CASCADE
);

-- Create student_placement_levels table
CREATE TABLE student_placement_levels (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL, -- maths, arabe, français
    level VARCHAR(20) NOT NULL, -- Niveau final déterminé
    level_display_name VARCHAR(50) NOT NULL,
    placement_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_id BIGINT, -- Référence à la session qui a déterminé ce niveau
    is_current BOOLEAN DEFAULT TRUE, -- Niveau actuel de l'élève
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (session_id) REFERENCES placement_test_sessions(id) ON DELETE SET NULL
);

-- Create indexes for better performance
CREATE INDEX idx_placement_tests_subject ON placement_tests(subject);
CREATE INDEX idx_placement_tests_level ON placement_tests(level);
CREATE INDEX idx_placement_tests_active ON placement_tests(is_active);
CREATE INDEX idx_placement_test_objectives_test_id ON placement_test_objectives(test_id);
CREATE INDEX idx_placement_test_questions_test_id ON placement_test_questions(test_id);
CREATE INDEX idx_placement_test_questions_objective_id ON placement_test_questions(objective_id);
CREATE INDEX idx_placement_test_sessions_student_id ON placement_test_sessions(student_id);
CREATE INDEX idx_placement_test_sessions_subject ON placement_test_sessions(subject);
CREATE INDEX idx_placement_test_sessions_status ON placement_test_sessions(session_status);
CREATE INDEX idx_placement_test_results_student_id ON placement_test_results(student_id);
CREATE INDEX idx_placement_test_results_session_id ON placement_test_results(session_id);
CREATE INDEX idx_placement_test_results_test_id ON placement_test_results(test_id);
CREATE INDEX idx_student_placement_levels_student_id ON student_placement_levels(student_id);
CREATE INDEX idx_student_placement_levels_subject ON student_placement_levels(subject);
CREATE INDEX idx_student_placement_levels_current ON student_placement_levels(is_current);

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create triggers to automatically update updated_at
CREATE TRIGGER update_placement_tests_updated_at BEFORE UPDATE
ON placement_tests FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_placement_test_objectives_updated_at BEFORE UPDATE
ON placement_test_objectives FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_placement_test_questions_updated_at BEFORE UPDATE
ON placement_test_questions FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_placement_test_sessions_updated_at BEFORE UPDATE
ON placement_test_sessions FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_placement_test_results_updated_at BEFORE UPDATE
ON placement_test_results FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_student_placement_levels_updated_at BEFORE UPDATE
ON student_placement_levels FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- Insert placement tests for mathematics
INSERT INTO placement_tests (subject, level, level_display_name, description, duration_minutes, max_questions, objectives_count) VALUES
('maths', 'pre_bases', 'Pré-bases', 'Consolidation de la numération élémentaire et des premiers calculs', 15, 8, 3),
('maths', 'debutant', 'Débutant', 'Niveau d''entrée avec opérations de base', 20, 10, 4),
('maths', 'intermediaire', 'Intermédiaire', 'Opérations avec retenue et problèmes simples', 20, 12, 4),
('maths', 'avance', 'Avancé', 'Nombres jusqu''à 999 999 et fractions simples', 25, 15, 5),
('maths', 'excellent', 'Excellent', 'Problèmes complexes et applications concrètes', 25, 10, 3);

-- Insert objectives for Pré-bases level
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
(1, 1, 'Reconnaître et lire les chiffres de 1 à 9', 'L''élève doit pouvoir identifier et nommer les chiffres de 1 à 9', 3),
(1, 2, 'Compter et comparer de petites quantités (≤ 10)', 'L''élève doit pouvoir compter jusqu''à 10 et comparer des quantités', 3),
(1, 3, 'Résoudre des additions et soustractions simples', 'Additions et soustractions sans retenue avec des nombres ≤ 10', 2);

-- Insert objectives for Débutant level
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
(2, 1, 'Lire correctement des nombres à deux chiffres', 'L''élève doit pouvoir lire et écrire des nombres de 10 à 99', 2),
(2, 2, 'Effectuer des additions simples', 'Additions sans retenue avec des nombres à deux chiffres', 3),
(2, 3, 'Effectuer des soustractions simples', 'Soustractions sans retenue avec des nombres à deux chiffres', 3),
(2, 4, 'Répondre à des multiplications élémentaires', 'Tables de multiplication de 1 à 5', 2);

-- Insert objectives for Intermédiaire level
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
(3, 1, 'Effectuer des additions avec retenue', 'Additions avec retenue sur des nombres à deux ou trois chiffres', 3),
(3, 2, 'Effectuer des soustractions avec retenue', 'Soustractions avec retenue sur des nombres à deux ou trois chiffres', 3),
(3, 3, 'Résoudre des multiplications complètes', 'Tables de multiplication de 1 à 10', 3),
(3, 4, 'Résoudre des problèmes simples', 'Problèmes de la vie quotidienne (achats, partages, distances)', 3);

-- Insert objectives for Avancé level
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
(4, 1, 'Lire et écrire des nombres jusqu''à 999 999', 'Maîtrise de la numération jusqu''aux centaines de milliers', 3),
(4, 2, 'Décomposer des nombres', 'Décomposition en unités, dizaines, centaines, milliers, etc.', 3),
(4, 3, 'Maîtriser les quatre opérations', 'Addition, soustraction, multiplication, division avec reste', 3),
(4, 4, 'Lire et interpréter des fractions simples', 'Fractions ½, ¼, ⅓ et leur signification', 3),
(4, 5, 'Effectuer des opérations avec des fractions', 'Addition et comparaison de fractions simples', 3);

-- Insert objectives for Excellent level
INSERT INTO placement_test_objectives (test_id, objective_number, title, description, questions_count) VALUES
(5, 1, 'Résoudre des problèmes complexes', 'Problèmes combinant plusieurs opérations', 4),
(5, 2, 'Résoudre des problèmes avec fractions', 'Problèmes impliquant des fractions (partage équitable, recettes)', 3),
(5, 3, 'Applications concrètes élaborées', 'Situations concrètes (budget, surfaces, temps)', 3);
