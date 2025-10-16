-- Database: tarl_assessments
-- Schema pour les Tests de Positionnement TARL

-- Drop existing tables if they exist
DROP TABLE IF EXISTS positionnement_test_questions CASCADE;
DROP TABLE IF EXISTS positionnement_test_results CASCADE;
DROP TABLE IF EXISTS positionnement_tests CASCADE;
DROP TABLE IF EXISTS positionnement_test_criteria CASCADE;

-- Table pour stocker les critères de positionnement
CREATE TABLE positionnement_test_criteria (
    id BIGSERIAL PRIMARY KEY,
    subject VARCHAR(50) NOT NULL, -- 'maths', 'arabe', 'francais'
    level VARCHAR(10) NOT NULL, -- 'CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'
    criteria_name VARCHAR(100) NOT NULL, -- 'Addition simple', 'Lecture de base', etc.
    criteria_description TEXT,
    min_score_percentage DECIMAL(5,2) NOT NULL, -- Score minimum pour valider ce niveau
    max_questions INTEGER DEFAULT 10, -- Nombre maximum de questions pour ce critère
    time_limit_minutes INTEGER DEFAULT 15, -- Temps limite en minutes
    difficulty_order INTEGER NOT NULL, -- Ordre de difficulté (1 = plus facile)
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(subject, level, criteria_name)
);

-- Table pour stocker les tests de positionnement
CREATE TABLE positionnement_tests (
    id BIGSERIAL PRIMARY KEY,
    test_name VARCHAR(200) NOT NULL,
    subject VARCHAR(50) NOT NULL, -- 'maths', 'arabe', 'francais'
    test_type VARCHAR(50) DEFAULT 'positionnement', -- 'positionnement', 'post_test'
    description TEXT,
    total_questions INTEGER NOT NULL,
    time_limit_minutes INTEGER NOT NULL,
    passing_score_percentage DECIMAL(5,2) DEFAULT 70.00,
    status VARCHAR(20) DEFAULT 'draft', -- 'draft', 'active', 'inactive'
    created_by BIGINT, -- ID de l'utilisateur qui a créé le test
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Table pour stocker les questions des tests de positionnement
CREATE TABLE positionnement_test_questions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL,
    criteria_id BIGINT NOT NULL,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) NOT NULL, -- 'multiple_choice', 'open_ended', 'true_false'
    options JSONB, -- Pour les questions à choix multiples
    correct_answer TEXT NOT NULL,
    explanation TEXT, -- Explication de la réponse correcte
    difficulty_level VARCHAR(20) DEFAULT 'medium', -- 'easy', 'medium', 'hard'
    points DECIMAL(5,2) DEFAULT 1.00,
    order_in_test INTEGER NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES positionnement_tests(id) ON DELETE CASCADE,
    FOREIGN KEY (criteria_id) REFERENCES positionnement_test_criteria(id) ON DELETE CASCADE
);

-- Table pour stocker les résultats des tests de positionnement
CREATE TABLE positionnement_test_results (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    score_percentage DECIMAL(5,2) NOT NULL,
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    time_spent_seconds INTEGER NOT NULL,
    started_at TIMESTAMP WITH TIME ZONE NOT NULL,
    completed_at TIMESTAMP WITH TIME ZONE NOT NULL,
    recommended_level VARCHAR(10), -- Niveau recommandé basé sur les résultats
    detailed_results JSONB, -- Résultats détaillés par critère
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES positionnement_tests(id) ON DELETE CASCADE
);

-- Index pour optimiser les performances
CREATE INDEX idx_positionnement_criteria_subject ON positionnement_test_criteria(subject);
CREATE INDEX idx_positionnement_criteria_level ON positionnement_test_criteria(level);
CREATE INDEX idx_positionnement_criteria_active ON positionnement_test_criteria(is_active);

CREATE INDEX idx_positionnement_tests_subject ON positionnement_tests(subject);
CREATE INDEX idx_positionnement_tests_type ON positionnement_tests(test_type);
CREATE INDEX idx_positionnement_tests_status ON positionnement_tests(status);

CREATE INDEX idx_positionnement_questions_test_id ON positionnement_test_questions(test_id);
CREATE INDEX idx_positionnement_questions_criteria_id ON positionnement_test_questions(criteria_id);
CREATE INDEX idx_positionnement_questions_active ON positionnement_test_questions(is_active);

CREATE INDEX idx_positionnement_results_student_id ON positionnement_test_results(student_id);
CREATE INDEX idx_positionnement_results_test_id ON positionnement_test_results(test_id);
CREATE INDEX idx_positionnement_results_subject ON positionnement_test_results(subject);
CREATE INDEX idx_positionnement_results_completed_at ON positionnement_test_results(completed_at);

-- Triggers pour mettre à jour automatiquement updated_at
CREATE TRIGGER update_positionnement_criteria_updated_at BEFORE UPDATE
ON positionnement_test_criteria FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_positionnement_tests_updated_at BEFORE UPDATE
ON positionnement_tests FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_positionnement_questions_updated_at BEFORE UPDATE
ON positionnement_test_questions FOR EACH ROW
EXECUTE FUNCTION update_updated_at_column();

-- Insertion des critères de base pour les tests de positionnement
INSERT INTO positionnement_test_criteria (subject, level, criteria_name, criteria_description, min_score_percentage, max_questions, time_limit_minutes, difficulty_order) VALUES

-- Mathématiques - CE1
('maths', 'CE1', 'Nombres de 1 à 10', 'Reconnaissance et manipulation des nombres de 1 à 10', 80.00, 8, 10, 1),
('maths', 'CE1', 'Addition simple', 'Additions avec des nombres de 1 à 10', 75.00, 10, 12, 2),
('maths', 'CE1', 'Soustraction simple', 'Soustractions avec des nombres de 1 à 10', 75.00, 10, 12, 3),
('maths', 'CE1', 'Formes géométriques', 'Reconnaissance des formes de base', 70.00, 6, 8, 4),

-- Mathématiques - CE2
('maths', 'CE2', 'Nombres de 1 à 100', 'Reconnaissance et manipulation des nombres de 1 à 100', 80.00, 10, 15, 1),
('maths', 'CE2', 'Addition avec retenue', 'Additions avec retenue jusqu\'à 100', 75.00, 12, 15, 2),
('maths', 'CE2', 'Soustraction avec retenue', 'Soustractions avec retenue jusqu\'à 100', 75.00, 12, 15, 3),
('maths', 'CE2', 'Tables de multiplication', 'Tables de multiplication de 2, 3, 4, 5', 70.00, 15, 20, 4),

-- Arabe - CE1
('arabe', 'CE1', 'Lettres de base', 'Reconnaissance des lettres arabes de base', 80.00, 10, 15, 1),
('arabe', 'CE1', 'Voyelles courtes', 'Lecture avec les voyelles courtes (fatha, damma, kasra)', 75.00, 12, 18, 2),
('arabe', 'CE1', 'Mots simples', 'Lecture de mots simples de 2-3 lettres', 70.00, 10, 15, 3),
('arabe', 'CE1', 'Écriture de base', 'Écriture des lettres et mots simples', 65.00, 8, 20, 4),

-- Arabe - CE2
('arabe', 'CE2', 'Lettres avec formes', 'Reconnaissance des lettres dans leurs différentes formes', 80.00, 12, 15, 1),
('arabe', 'CE2', 'Voyelles longues', 'Lecture avec les voyelles longues (alif, waw, ya)', 75.00, 15, 20, 2),
('arabe', 'CE2', 'Mots composés', 'Lecture de mots de 4-5 lettres', 70.00, 12, 18, 3),
('arabe', 'CE2', 'Phrases simples', 'Lecture et compréhension de phrases simples', 65.00, 10, 20, 4),

-- Français - CE1
('francais', 'CE1', 'Lettres de l\'alphabet', 'Reconnaissance des lettres de l\'alphabet français', 80.00, 10, 12, 1),
('francais', 'CE1', 'Sons de base', 'Reconnaissance des sons de base', 75.00, 12, 15, 2),
('francais', 'CE1', 'Mots simples', 'Lecture de mots simples de 2-4 lettres', 70.00, 10, 15, 3),
('francais', 'CE1', 'Écriture de base', 'Écriture des lettres et mots simples', 65.00, 8, 18, 4),

-- Français - CE2
('francais', 'CE2', 'Sons complexes', 'Reconnaissance des sons complexes (ch, ou, an, etc.)', 80.00, 12, 15, 1),
('francais', 'CE2', 'Mots composés', 'Lecture de mots de 5-7 lettres', 75.00, 15, 18, 2),
('francais', 'CE2', 'Phrases simples', 'Lecture et compréhension de phrases simples', 70.00, 12, 20, 3),
('francais', 'CE2', 'Grammaire de base', 'Accords simples et ponctuation', 65.00, 10, 20, 4);

-- Insertion des tests de positionnement de base
INSERT INTO positionnement_tests (test_name, subject, description, total_questions, time_limit_minutes, status) VALUES
('Test de Positionnement - Mathématiques', 'maths', 'Évaluation initiale pour déterminer le niveau en mathématiques', 30, 45, 'active'),
('Test de Positionnement - Arabe', 'arabe', 'Évaluation initiale pour déterminer le niveau en arabe', 35, 50, 'active'),
('Test de Positionnement - Français', 'francais', 'Évaluation initiale pour déterminer le niveau en français', 32, 48, 'draft');

-- Fonction pour calculer le niveau recommandé basé sur les résultats
CREATE OR REPLACE FUNCTION calculate_recommended_level(
    p_subject VARCHAR(50),
    p_score_percentage DECIMAL(5,2)
) RETURNS VARCHAR(10) AS $$
DECLARE
    recommended_level VARCHAR(10);
BEGIN
    -- Logique de calcul du niveau recommandé
    -- Plus le score est élevé, plus le niveau recommandé est avancé
    IF p_score_percentage >= 90 THEN
        recommended_level := 'CE6';
    ELSIF p_score_percentage >= 80 THEN
        recommended_level := 'CE5';
    ELSIF p_score_percentage >= 70 THEN
        recommended_level := 'CE4';
    ELSIF p_score_percentage >= 60 THEN
        recommended_level := 'CE3';
    ELSIF p_score_percentage >= 50 THEN
        recommended_level := 'CE2';
    ELSE
        recommended_level := 'CE1';
    END IF;
    
    RETURN recommended_level;
END;
$$ LANGUAGE plpgsql;

-- Vue pour obtenir les statistiques des tests de positionnement
CREATE VIEW positionnement_test_stats AS
SELECT 
    pt.subject,
    pt.test_name,
    pt.status,
    COUNT(ptr.id) as total_attempts,
    AVG(ptr.score_percentage) as average_score,
    COUNT(CASE WHEN ptr.score_percentage >= pt.passing_score_percentage THEN 1 END) as passed_count,
    ROUND(
        (COUNT(CASE WHEN ptr.score_percentage >= pt.passing_score_percentage THEN 1 END) * 100.0 / COUNT(ptr.id)), 2
    ) as pass_rate
FROM positionnement_tests pt
LEFT JOIN positionnement_test_results ptr ON pt.id = ptr.test_id
GROUP BY pt.id, pt.subject, pt.test_name, pt.status, pt.passing_score_percentage;

-- Commentaires sur les tables
COMMENT ON TABLE positionnement_test_criteria IS 'Critères d''évaluation pour les tests de positionnement par matière et niveau';
COMMENT ON TABLE positionnement_tests IS 'Tests de positionnement disponibles par matière';
COMMENT ON TABLE positionnement_test_questions IS 'Questions des tests de positionnement liées aux critères';
COMMENT ON TABLE positionnement_test_results IS 'Résultats des tests de positionnement des élèves';
COMMENT ON VIEW positionnement_test_stats IS 'Statistiques des tests de positionnement (tentatives, scores moyens, taux de réussite)';
