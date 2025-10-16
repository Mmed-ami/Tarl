-- =====================================================
-- 🎓 MIGRATION VERS NOUVELLE STRUCTURE SIMPLIFIÉE TARL
-- =====================================================
-- Date: 2025-10-12
-- Description: Suppression de l'ancienne structure complexe
--              et création d'une structure simple et efficace
-- =====================================================

-- =====================================================
-- ÉTAPE 1 : SAUVEGARDE DES DONNÉES IMPORTANTES
-- =====================================================

-- Créer une table temporaire pour sauvegarder les données
CREATE TABLE IF NOT EXISTS backup_old_data (
    backup_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    table_name VARCHAR(100),
    data_json JSONB
);

-- Sauvegarder les tests existants
INSERT INTO backup_old_data (table_name, data_json)
SELECT 'placement_tests', jsonb_agg(row_to_json(placement_tests.*))
FROM placement_tests;

-- Sauvegarder les objectifs existants
INSERT INTO backup_old_data (table_name, data_json)
SELECT 'placement_test_objectives', jsonb_agg(row_to_json(placement_test_objectives.*))
FROM placement_test_objectives;

-- Sauvegarder les résultats existants
INSERT INTO backup_old_data (table_name, data_json)
SELECT 'placement_test_results', jsonb_agg(row_to_json(placement_test_results.*))
FROM placement_test_results
WHERE id IS NOT NULL;

-- =====================================================
-- ÉTAPE 2 : SUPPRESSION DES ANCIENNES TABLES
-- =====================================================

-- Désactiver temporairement les contraintes de clés étrangères
SET session_replication_role = 'replica';

-- Supprimer toutes les anciennes tables dans le bon ordre
DROP TABLE IF EXISTS assessment_questions CASCADE;
DROP TABLE IF EXISTS assessments CASCADE;
DROP TABLE IF EXISTS student_responses CASCADE;
DROP TABLE IF EXISTS test_results CASCADE;
DROP TABLE IF EXISTS test_sessions CASCADE;
DROP TABLE IF EXISTS student_levels CASCADE;
DROP TABLE IF EXISTS student_placement_levels CASCADE;
DROP TABLE IF EXISTS placement_test_results CASCADE;
DROP TABLE IF EXISTS placement_test_questions CASCADE;
DROP TABLE IF EXISTS placement_test_objectives CASCADE;
DROP TABLE IF EXISTS placement_test_sessions CASCADE;
DROP TABLE IF EXISTS placement_tests CASCADE;
DROP TABLE IF EXISTS h5p_test_results CASCADE;
DROP TABLE IF EXISTS teacher_h5p_tests CASCADE;
DROP TABLE IF EXISTS teachers CASCADE;

-- Réactiver les contraintes
SET session_replication_role = 'origin';

-- =====================================================
-- ÉTAPE 3 : CRÉATION DE LA NOUVELLE STRUCTURE
-- =====================================================

-- =====================================================
-- 1️⃣ TABLE : tarl_assessments (Tests TARL)
-- =====================================================
CREATE TABLE tarl_assessments (
    assessment_id SERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')),
    subject VARCHAR(50) NOT NULL CHECK (subject IN ('Mathématiques', 'Français', 'Arabe')),
    title VARCHAR(100) NOT NULL,
    description TEXT,
    objectives JSONB NOT NULL, -- Liste des 10 objectifs pédagogiques
    h5p_link TEXT, -- Lien vers le contenu H5P interactif
    duration_minutes INTEGER DEFAULT 30,
    max_questions INTEGER DEFAULT 10,
    passing_threshold DECIMAL(5,2) DEFAULT 70.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index pour optimisation
CREATE INDEX idx_tarl_assessments_level ON tarl_assessments(level);
CREATE INDEX idx_tarl_assessments_subject ON tarl_assessments(subject);
CREATE INDEX idx_tarl_assessments_active ON tarl_assessments(is_active);
CREATE UNIQUE INDEX idx_tarl_assessments_level_subject ON tarl_assessments(level, subject);

-- =====================================================
-- 2️⃣ TABLE : tarl_results (Résultats des élèves)
-- =====================================================
CREATE TABLE tarl_results (
    result_id SERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    assessment_id INTEGER NOT NULL REFERENCES tarl_assessments(assessment_id) ON DELETE CASCADE,
    date_taken TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    score DECIMAL(5,2) NOT NULL,
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    errors_count INTEGER DEFAULT 0,
    error_types JSONB, -- {"lecture":2, "comprehension":1, "calcul":3}
    objectives_results JSONB, -- {"objectif_1":80, "objectif_2":50, ...}
    level_recommendation VARCHAR(10),
    next_test_id INTEGER REFERENCES tarl_assessments(assessment_id),
    parcours_recommendation VARCHAR(50), -- "Parcours 1", "Parcours 2", "Parcours 3"
    time_spent_seconds INTEGER,
    passed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index pour optimisation
CREATE INDEX idx_tarl_results_student ON tarl_results(student_id);
CREATE INDEX idx_tarl_results_assessment ON tarl_results(assessment_id);
CREATE INDEX idx_tarl_results_date ON tarl_results(date_taken);
CREATE INDEX idx_tarl_results_level_rec ON tarl_results(level_recommendation);

-- =====================================================
-- 3️⃣ TABLE : tarl_objectives (Objectifs réutilisables)
-- =====================================================
CREATE TABLE tarl_objectives (
    objective_id SERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')),
    subject VARCHAR(50) NOT NULL CHECK (subject IN ('Mathématiques', 'Français', 'Arabe')),
    objective_number INTEGER NOT NULL CHECK (objective_number BETWEEN 1 AND 10),
    objective_text TEXT NOT NULL,
    objective_text_ar TEXT, -- Texte en arabe si besoin
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(level, subject, objective_number)
);

-- Index pour optimisation
CREATE INDEX idx_tarl_objectives_level_subject ON tarl_objectives(level, subject);

-- =====================================================
-- 4️⃣ TABLE : tarl_questions (Questions des tests)
-- =====================================================
CREATE TABLE tarl_questions (
    question_id SERIAL PRIMARY KEY,
    assessment_id INTEGER NOT NULL REFERENCES tarl_assessments(assessment_id) ON DELETE CASCADE,
    objective_number INTEGER NOT NULL CHECK (objective_number BETWEEN 1 AND 10),
    question_number INTEGER NOT NULL,
    question_text TEXT NOT NULL,
    question_type VARCHAR(50) DEFAULT 'MULTIPLE_CHOICE' CHECK (question_type IN ('MULTIPLE_CHOICE', 'TRUE_FALSE', 'FILL_BLANK', 'DRAG_DROP')),
    options JSONB, -- {"A":"option1", "B":"option2", "C":"option3", "D":"option4"}
    correct_answer VARCHAR(255) NOT NULL,
    explanation TEXT,
    difficulty_level VARCHAR(20) DEFAULT 'medium' CHECK (difficulty_level IN ('easy', 'medium', 'hard')),
    points DECIMAL(5,2) DEFAULT 1.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index pour optimisation
CREATE INDEX idx_tarl_questions_assessment ON tarl_questions(assessment_id);
CREATE INDEX idx_tarl_questions_objective ON tarl_questions(objective_number);

-- =====================================================
-- 5️⃣ TABLE : tarl_sessions (Sessions d'évaluation)
-- =====================================================
CREATE TABLE tarl_sessions (
    session_id SERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    starting_level VARCHAR(10) NOT NULL,
    current_level VARCHAR(10),
    final_level VARCHAR(10),
    session_status VARCHAR(20) DEFAULT 'active' CHECK (session_status IN ('active', 'completed', 'abandoned')),
    tests_completed INTEGER DEFAULT 0,
    total_time_spent INTEGER DEFAULT 0,
    session_start TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_end TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Index pour optimisation
CREATE INDEX idx_tarl_sessions_student ON tarl_sessions(student_id);
CREATE INDEX idx_tarl_sessions_status ON tarl_sessions(session_status);

-- =====================================================
-- 6️⃣ TABLE : tarl_student_levels (Niveaux validés)
-- =====================================================
CREATE TABLE tarl_student_levels (
    level_id SERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    subject VARCHAR(50) NOT NULL,
    validated_level VARCHAR(10) NOT NULL,
    level_display_name VARCHAR(100),
    validation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_id INTEGER REFERENCES tarl_sessions(session_id) ON DELETE SET NULL,
    is_current BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(student_id, subject, is_current)
);

-- Index pour optimisation
CREATE INDEX idx_tarl_student_levels_student ON tarl_student_levels(student_id);
CREATE INDEX idx_tarl_student_levels_subject ON tarl_student_levels(subject);
CREATE INDEX idx_tarl_student_levels_current ON tarl_student_levels(is_current);

-- =====================================================
-- ÉTAPE 4 : TRIGGERS POUR MISE À JOUR AUTOMATIQUE
-- =====================================================

-- Fonction pour mettre à jour updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Appliquer le trigger sur toutes les tables
CREATE TRIGGER update_tarl_assessments_updated_at
    BEFORE UPDATE ON tarl_assessments
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tarl_results_updated_at
    BEFORE UPDATE ON tarl_results
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tarl_objectives_updated_at
    BEFORE UPDATE ON tarl_objectives
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tarl_questions_updated_at
    BEFORE UPDATE ON tarl_questions
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tarl_sessions_updated_at
    BEFORE UPDATE ON tarl_sessions
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_tarl_student_levels_updated_at
    BEFORE UPDATE ON tarl_student_levels
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- ÉTAPE 5 : DONNÉES INITIALES - OBJECTIFS PAR NIVEAU
-- =====================================================

-- CE6 - Mathématiques
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE6', 'Mathématiques', 1, 'Résoudre des équations simples à une inconnue'),
('CE6', 'Mathématiques', 2, 'Comprendre la notion de proportionnalité'),
('CE6', 'Mathématiques', 3, 'Utiliser les fractions dans des contextes concrets'),
('CE6', 'Mathématiques', 4, 'Calculer des aires et périmètres de figures composées'),
('CE6', 'Mathématiques', 5, 'Lire et interpréter des graphiques et tableaux'),
('CE6', 'Mathématiques', 6, 'Effectuer des conversions d''unités'),
('CE6', 'Mathématiques', 7, 'Identifier les types d''angles et de triangles'),
('CE6', 'Mathématiques', 8, 'Résoudre des problèmes de logique mathématique'),
('CE6', 'Mathématiques', 9, 'Appliquer les règles de priorités des opérations'),
('CE6', 'Mathématiques', 10, 'Comprendre la notion de pourcentage');

-- CE6 - Français
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text) VALUES
('CE6', 'Français', 1, 'Identifier le sujet et le verbe dans une phrase'),
('CE6', 'Français', 2, 'Conjuguer les verbes au passé composé'),
('CE6', 'Français', 3, 'Comprendre un texte narratif'),
('CE6', 'Français', 4, 'Identifier les types de phrases'),
('CE6', 'Français', 5, 'Utiliser les accords en genre et en nombre'),
('CE6', 'Français', 6, 'Employer correctement les homophones grammaticaux'),
('CE6', 'Français', 7, 'Enrichir le vocabulaire à travers la lecture'),
('CE6', 'Français', 8, 'Rédiger un court texte descriptif'),
('CE6', 'Français', 9, 'Identifier les compléments circonstanciels'),
('CE6', 'Français', 10, 'Lire à haute voix avec fluidité');

-- CE6 - Arabe
INSERT INTO tarl_objectives (level, subject, objective_number, objective_text, objective_text_ar) VALUES
('CE6', 'Arabe', 1, 'Lire les textes avec fluidité et compréhension', 'قراءة النصوص بطلاقة وفهمها'),
('CE6', 'Arabe', 2, 'Identifier l''idée principale et les idées secondaires', 'تحديد الفكرة العامة والأفكار الجزئية'),
('CE6', 'Arabe', 3, 'Utiliser les règles grammaticales de base', 'استعمال قواعد النحو الأساسية'),
('CE6', 'Arabe', 4, 'Distinguer les types de phrases (verbales/nominales)', 'التمييز بين أنواع الجمل (فعلية/اسمية)'),
('CE6', 'Arabe', 5, 'Conjuguer les verbes au passé et au présent', 'تصريف الأفعال في الزمن الماضي والمضارع'),
('CE6', 'Arabe', 6, 'Enrichir le vocabulaire avec de nouveaux mots', 'إثراء الرصيد اللغوي بالمفردات الجديدة'),
('CE6', 'Arabe', 7, 'Rédiger un court paragraphe sur un sujet donné', 'كتابة فقرة قصيرة حول موضوع محدد'),
('CE6', 'Arabe', 8, 'Extraire des informations des textes', 'استخراج المعلومات من النصوص'),
('CE6', 'Arabe', 9, 'Utiliser la ponctuation appropriée', 'توظيف علامات الترقيم المناسبة'),
('CE6', 'Arabe', 10, 'Lire la poésie et en déduire les significations', 'قراءة الشعر واستنتاج معانيه');

-- =====================================================
-- ÉTAPE 6 : CRÉATION DES TESTS INITIAUX
-- =====================================================

-- Test CE6 - Mathématiques
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE6',
    'Mathématiques',
    'Test de positionnement CE6 - Mathématiques',
    'Évaluation des compétences mathématiques de niveau CE6',
    '["Résoudre des équations simples à une inconnue", "Comprendre la notion de proportionnalité", "Utiliser les fractions dans des contextes concrets", "Calculer des aires et périmètres de figures composées", "Lire et interpréter des graphiques et tableaux", "Effectuer des conversions d''unités", "Identifier les types d''angles et de triangles", "Résoudre des problèmes de logique mathématique", "Appliquer les règles de priorités des opérations", "Comprendre la notion de pourcentage"]'::jsonb,
    30,
    10,
    70.00
);

-- Test CE6 - Français
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE6',
    'Français',
    'Test de positionnement CE6 - Français',
    'Évaluation des compétences en français de niveau CE6',
    '["Identifier le sujet et le verbe dans une phrase", "Conjuguer les verbes au passé composé", "Comprendre un texte narratif", "Identifier les types de phrases", "Utiliser les accords en genre et en nombre", "Employer correctement les homophones grammaticaux", "Enrichir le vocabulaire à travers la lecture", "Rédiger un court texte descriptif", "Identifier les compléments circonstanciels", "Lire à haute voix avec fluidité"]'::jsonb,
    30,
    10,
    70.00
);

-- Test CE6 - Arabe
INSERT INTO tarl_assessments (level, subject, title, description, objectives, duration_minutes, max_questions, passing_threshold)
VALUES (
    'CE6',
    'Arabe',
    'Test de positionnement CE6 - Arabe',
    'تقييم الكفاءات في اللغة العربية للمستوى CE6',
    '["قراءة النصوص بطلاقة وفهمها", "تحديد الفكرة العامة والأفكار الجزئية", "استعمال قواعد النحو الأساسية", "التمييز بين أنواع الجمل (فعلية/اسمية)", "تصريف الأفعال في الزمن الماضي والمضارع", "إثراء الرصيد اللغوي بالمفردات الجديدة", "كتابة فقرة قصيرة حول موضوع محدد", "استخراج المعلومات من النصوص", "توظيف علامات الترقيم المناسبة", "قراءة الشعر واستنتاج معانيه"]'::jsonb,
    30,
    10,
    70.00
);

-- =====================================================
-- ÉTAPE 7 : VUES UTILES
-- =====================================================

-- Vue pour les statistiques par élève
CREATE OR REPLACE VIEW v_student_statistics AS
SELECT 
    r.student_id,
    r.assessment_id,
    a.level,
    a.subject,
    COUNT(r.result_id) as total_attempts,
    AVG(r.score) as average_score,
    MAX(r.score) as best_score,
    SUM(CASE WHEN r.passed THEN 1 ELSE 0 END) as passed_count,
    MAX(r.date_taken) as last_attempt_date
FROM tarl_results r
JOIN tarl_assessments a ON r.assessment_id = a.assessment_id
GROUP BY r.student_id, r.assessment_id, a.level, a.subject;

-- Vue pour les niveaux actuels des élèves
CREATE OR REPLACE VIEW v_current_student_levels AS
SELECT 
    student_id,
    subject,
    validated_level,
    validation_date
FROM tarl_student_levels
WHERE is_current = TRUE;

-- =====================================================
-- ÉTAPE 8 : FONCTIONS UTILES
-- =====================================================

-- Fonction pour calculer le parcours recommandé
CREATE OR REPLACE FUNCTION calculate_parcours_recommendation(
    p_errors_count INTEGER,
    p_score DECIMAL(5,2)
)
RETURNS VARCHAR(50) AS $$
BEGIN
    IF p_score >= 80 AND p_errors_count <= 2 THEN
        RETURN 'Parcours 3'; -- Avancé
    ELSIF p_score >= 60 AND p_errors_count <= 5 THEN
        RETURN 'Parcours 2'; -- Intermédiaire
    ELSE
        RETURN 'Parcours 1'; -- Basique
    END IF;
END;
$$ LANGUAGE plpgsql;

-- Fonction pour déterminer le prochain test
CREATE OR REPLACE FUNCTION get_next_test_recommendation(
    p_current_level VARCHAR(10),
    p_passed BOOLEAN
)
RETURNS VARCHAR(10) AS $$
BEGIN
    IF p_passed THEN
        -- Monter d'un niveau si réussi
        RETURN CASE p_current_level
            WHEN 'CE1' THEN 'CE2'
            WHEN 'CE2' THEN 'CE3'
            WHEN 'CE3' THEN 'CE4'
            WHEN 'CE4' THEN 'CE5'
            WHEN 'CE5' THEN 'CE6'
            ELSE p_current_level
        END;
    ELSE
        -- Descendre d'un niveau si échoué
        RETURN CASE p_current_level
            WHEN 'CE6' THEN 'CE5'
            WHEN 'CE5' THEN 'CE4'
            WHEN 'CE4' THEN 'CE3'
            WHEN 'CE3' THEN 'CE2'
            WHEN 'CE2' THEN 'CE1'
            ELSE p_current_level
        END;
    END IF;
END;
$$ LANGUAGE plpgsql;

-- =====================================================
-- FIN DE LA MIGRATION
-- =====================================================

-- Afficher un résumé de la migration
SELECT 'Migration terminée avec succès!' as status;
SELECT 'Nombre de tests créés: ' || COUNT(*) FROM tarl_assessments;
SELECT 'Nombre d''objectifs créés: ' || COUNT(*) FROM tarl_objectives;

