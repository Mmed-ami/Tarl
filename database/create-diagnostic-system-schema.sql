-- =====================================================
-- SCHÉMA SYSTÈME DE DIAGNOSTIC IA - CE6
-- Test diagnostic + Clustering IA + Recommandations
-- =====================================================

-- =====================================================
-- 1. TESTS DIAGNOSTICS
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_tests (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    target_level VARCHAR(10) NOT NULL, -- CE6
    total_points INTEGER NOT NULL DEFAULT 100,
    total_questions INTEGER NOT NULL DEFAULT 25,
    duration_minutes INTEGER NOT NULL DEFAULT 45,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 2. DOMAINES D'ÉVALUATION
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_domains (
    id BIGSERIAL PRIMARY KEY,
    code VARCHAR(50) NOT NULL UNIQUE, -- calcul, geometrie, mesures, numeration, problemes
    name VARCHAR(100) NOT NULL,
    name_ar VARCHAR(100),
    description TEXT,
    weight_percentage DECIMAL(5,2) DEFAULT 20.00, -- 20% chacun
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 3. QUESTIONS DIAGNOSTIQUES
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_questions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES diagnostic_tests(id) ON DELETE CASCADE,
    domain_id BIGINT NOT NULL REFERENCES diagnostic_domains(id),
    question_number INTEGER NOT NULL,
    question_text TEXT NOT NULL,
    question_text_ar TEXT,
    question_type VARCHAR(50) NOT NULL, -- multiple_choice, numeric, open
    options JSONB, -- Pour choix multiples
    correct_answer TEXT NOT NULL,
    points DECIMAL(5,2) DEFAULT 4.00,
    difficulty VARCHAR(20) DEFAULT 'medium', -- easy, medium, hard
    competency VARCHAR(255), -- Compétence évaluée
    time_limit_seconds INTEGER DEFAULT 120,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. SESSIONS DE TEST
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_sessions (
    id BIGSERIAL PRIMARY KEY,
    test_id BIGINT NOT NULL REFERENCES diagnostic_tests(id),
    name VARCHAR(255) NOT NULL, -- "Session CE6 - Octobre 2025"
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'active', -- active, completed, archived
    total_students INTEGER DEFAULT 0,
    created_by BIGINT, -- teacher_id
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 5. RÉSULTATS INDIVIDUELS
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_results (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL REFERENCES diagnostic_sessions(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL REFERENCES diagnostic_tests(id),
    test_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_score DECIMAL(5,2) NOT NULL, -- Score global /100
    time_spent INTEGER, -- Secondes
    status VARCHAR(20) DEFAULT 'completed', -- in_progress, completed, abandoned
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 6. RÉPONSES AUX QUESTIONS
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_answers (
    id BIGSERIAL PRIMARY KEY,
    result_id BIGINT NOT NULL REFERENCES diagnostic_results(id) ON DELETE CASCADE,
    question_id BIGINT NOT NULL REFERENCES diagnostic_questions(id),
    student_answer TEXT,
    is_correct BOOLEAN NOT NULL,
    score_obtained DECIMAL(5,2) NOT NULL,
    time_spent INTEGER, -- Secondes pour cette question
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 7. SCORES PAR DOMAINE
-- =====================================================

CREATE TABLE IF NOT EXISTS diagnostic_domain_scores (
    id BIGSERIAL PRIMARY KEY,
    result_id BIGINT NOT NULL REFERENCES diagnostic_results(id) ON DELETE CASCADE,
    domain_id BIGINT NOT NULL REFERENCES diagnostic_domains(id),
    domain_code VARCHAR(50) NOT NULL,
    total_questions INTEGER NOT NULL,
    correct_answers INTEGER NOT NULL,
    score_percentage DECIMAL(5,2) NOT NULL,
    level VARCHAR(20), -- faible (<50), moyen (50-69), bon (70-84), excellent (85+)
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(result_id, domain_id)
);

-- =====================================================
-- 8. GROUPES IA (CLUSTERING)
-- =====================================================

CREATE TABLE IF NOT EXISTS ai_groups (
    id BIGSERIAL PRIMARY KEY,
    session_id BIGINT NOT NULL REFERENCES diagnostic_sessions(id) ON DELETE CASCADE,
    group_number INTEGER NOT NULL,
    name VARCHAR(255) NOT NULL, -- "Renforcement Calcul"
    description TEXT,
    effectif INTEGER NOT NULL DEFAULT 0,
    profile JSONB NOT NULL, -- {calcul: 42.5, geometrie: 68.2, ...}
    lacunes_principales TEXT[], -- ["calcul", "problemes"]
    niveau_global VARCHAR(20), -- faible, moyen, bon, excellent
    clustering_algorithm VARCHAR(50) DEFAULT 'k-means',
    silhouette_score DECIMAL(5,4), -- Qualité du clustering
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(session_id, group_number)
);

-- =====================================================
-- 9. MEMBRES DES GROUPES
-- =====================================================

CREATE TABLE IF NOT EXISTS ai_group_members (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES ai_groups(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL,
    result_id BIGINT NOT NULL REFERENCES diagnostic_results(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    distance_to_centroid DECIMAL(8,4), -- Distance au centre du cluster
    is_active BOOLEAN DEFAULT TRUE,
    left_date TIMESTAMP WITH TIME ZONE,
    reason_left TEXT,
    UNIQUE(group_id, student_id)
);

-- =====================================================
-- 10. RECOMMANDATIONS IA
-- =====================================================

CREATE TABLE IF NOT EXISTS ai_recommendations (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES ai_groups(id) ON DELETE CASCADE,
    parcours_json JSONB NOT NULL, -- Structure complète du parcours
    priority_domains TEXT[], -- Domaines prioritaires
    estimated_duration_weeks INTEGER, -- Durée estimée
    target_score DECIMAL(5,2) DEFAULT 70.00, -- Objectif à atteindre
    generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    algorithm_version VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

-- =====================================================
-- 11. CONTENUS RECOMMANDÉS
-- =====================================================

CREATE TABLE IF NOT EXISTS recommended_contents (
    id BIGSERIAL PRIMARY KEY,
    recommendation_id BIGINT NOT NULL REFERENCES ai_recommendations(id) ON DELETE CASCADE,
    domain_code VARCHAR(50) NOT NULL,
    week_number INTEGER NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    content_type VARCHAR(50), -- H5P, Video, PDF, Exercise
    duration_minutes INTEGER,
    priority INTEGER, -- 1 = haute, 2 = moyenne, 3 = basse
    url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 12. PROGRESSION DES GROUPES
-- =====================================================

CREATE TABLE IF NOT EXISTS group_progression (
    id BIGSERIAL PRIMARY KEY,
    group_id BIGINT NOT NULL REFERENCES ai_groups(id) ON DELETE CASCADE,
    month_number INTEGER NOT NULL, -- 1, 2, 3...
    test_date DATE NOT NULL,
    avg_improvement DECIMAL(5,2), -- Pourcentage d'amélioration moyenne
    domain_improvements JSONB, -- {calcul: +15%, geometrie: +5%, ...}
    students_reached_goal INTEGER, -- Nombre ayant atteint 70%
    students_total INTEGER,
    success_rate DECIMAL(5,2), -- Taux de réussite
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 13. ALERTES INDIVIDUELLES
-- =====================================================

CREATE TABLE IF NOT EXISTS student_alerts (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    group_id BIGINT REFERENCES ai_groups(id) ON DELETE CASCADE,
    alert_type VARCHAR(50) NOT NULL, -- stagnation, regression, difficulty
    severity VARCHAR(20) NOT NULL, -- low, medium, high, critical
    message TEXT NOT NULL,
    recommendation TEXT,
    is_resolved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    resolved_at TIMESTAMP WITH TIME ZONE,
    resolved_by BIGINT -- teacher_id
);

-- =====================================================
-- INDEX
-- =====================================================

CREATE INDEX idx_diagnostic_questions_test_domain ON diagnostic_questions(test_id, domain_id);
CREATE INDEX idx_diagnostic_results_session ON diagnostic_results(session_id);
CREATE INDEX idx_diagnostic_results_student ON diagnostic_results(student_id);
CREATE INDEX idx_diagnostic_answers_result ON diagnostic_answers(result_id);
CREATE INDEX idx_diagnostic_domain_scores_result ON diagnostic_domain_scores(result_id);
CREATE INDEX idx_ai_groups_session ON ai_groups(session_id);
CREATE INDEX idx_ai_group_members_group ON ai_group_members(group_id);
CREATE INDEX idx_ai_group_members_student ON ai_group_members(student_id);
CREATE INDEX idx_recommended_contents_recommendation ON recommended_contents(recommendation_id);
CREATE INDEX idx_group_progression_group ON group_progression(group_id);
CREATE INDEX idx_student_alerts_student ON student_alerts(student_id);
CREATE INDEX idx_student_alerts_unresolved ON student_alerts(student_id, is_resolved) WHERE is_resolved = FALSE;

-- =====================================================
-- TRIGGERS
-- =====================================================

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_diagnostic_tests_updated_at BEFORE UPDATE ON diagnostic_tests
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_diagnostic_questions_updated_at BEFORE UPDATE ON diagnostic_questions
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_diagnostic_sessions_updated_at BEFORE UPDATE ON diagnostic_sessions
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_diagnostic_results_updated_at BEFORE UPDATE ON diagnostic_results
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_ai_groups_updated_at BEFORE UPDATE ON ai_groups
FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- VUES UTILES
-- =====================================================

-- Vue: Résumé des résultats par session
CREATE OR REPLACE VIEW v_session_summary AS
SELECT 
    ds.id as session_id,
    ds.name as session_name,
    ds.start_date,
    COUNT(DISTINCT dr.student_id) as total_students,
    ROUND(AVG(dr.total_score), 2) as avg_score,
    COUNT(DISTINCT ag.id) as number_of_groups
FROM diagnostic_sessions ds
LEFT JOIN diagnostic_results dr ON ds.id = dr.session_id
LEFT JOIN ai_groups ag ON ds.id = ag.session_id
GROUP BY ds.id, ds.name, ds.start_date;

-- Vue: Profil des groupes
CREATE OR REPLACE VIEW v_group_profiles AS
SELECT 
    ag.id as group_id,
    ag.session_id,
    ag.name as group_name,
    ag.effectif,
    ag.profile,
    ag.lacunes_principales,
    COUNT(agm.id) as actual_members
FROM ai_groups ag
LEFT JOIN ai_group_members agm ON ag.id = agm.group_id AND agm.is_active = TRUE
GROUP BY ag.id, ag.session_id, ag.name, ag.effectif, ag.profile, ag.lacunes_principales;

-- Commentaires
COMMENT ON TABLE diagnostic_tests IS 'Tests diagnostiques par niveau (CE6, etc.)';
COMMENT ON TABLE diagnostic_domains IS 'Domaines d''évaluation (Calcul, Géométrie, etc.)';
COMMENT ON TABLE ai_groups IS 'Groupes formés automatiquement par l''IA via clustering';
COMMENT ON TABLE ai_recommendations IS 'Recommandations de parcours pédagogiques générées par l''IA';
COMMENT ON TABLE group_progression IS 'Suivi mensuel de la progression des groupes';

