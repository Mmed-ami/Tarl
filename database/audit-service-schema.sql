-- Database: tarl_audit
-- Schéma pour les logs d'audit et la traçabilité système
-- Version 1.0 - 19 Octobre 2025

-- =====================================================
-- TABLE: audit_logs
-- Logs d'audit pour toutes les actions système
-- =====================================================
CREATE TABLE IF NOT EXISTS audit_logs (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    user_email VARCHAR(255),
    user_role VARCHAR(50),
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100),
    entity_id BIGINT,
    details JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    status VARCHAR(20) DEFAULT 'SUCCESS',
    error_message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_audit_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_action ON audit_logs(action);
CREATE INDEX idx_audit_entity ON audit_logs(entity_type, entity_id);
CREATE INDEX idx_audit_created_at ON audit_logs(created_at);

COMMENT ON TABLE audit_logs IS 'Logs d''audit pour toutes les actions utilisateurs';
COMMENT ON COLUMN audit_logs.action IS 'Type d''action: LOGIN, LOGOUT, CREATE, UPDATE, DELETE, etc.';
COMMENT ON COLUMN audit_logs.entity_type IS 'Type d''entité modifiée: USER, TEST, QUESTION, etc.';
COMMENT ON COLUMN audit_logs.details IS 'Détails de l''action au format JSON';
COMMENT ON COLUMN audit_logs.status IS 'SUCCESS, FAILURE, ERROR';

-- =====================================================
-- TABLE: system_logs
-- Logs système pour monitoring et debugging
-- =====================================================
CREATE TABLE IF NOT EXISTS system_logs (
    id BIGSERIAL PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    log_level VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    exception_type VARCHAR(255),
    stack_trace TEXT,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_system_service ON system_logs(service_name);
CREATE INDEX idx_system_level ON system_logs(log_level);
CREATE INDEX idx_system_created_at ON system_logs(created_at);

COMMENT ON TABLE system_logs IS 'Logs système pour monitoring et debugging';
COMMENT ON COLUMN system_logs.log_level IS 'DEBUG, INFO, WARN, ERROR, FATAL';
COMMENT ON COLUMN system_logs.service_name IS 'Nom du microservice: user-service, assessment-service, etc.';

-- =====================================================
-- TABLE: api_calls
-- Traçabilité des appels API
-- =====================================================
CREATE TABLE IF NOT EXISTS api_calls (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    endpoint VARCHAR(500) NOT NULL,
    http_method VARCHAR(10) NOT NULL,
    status_code INTEGER,
    request_body TEXT,
    response_body TEXT,
    duration_ms INTEGER,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_api_user_id ON api_calls(user_id);
CREATE INDEX idx_api_endpoint ON api_calls(endpoint);
CREATE INDEX idx_api_status ON api_calls(status_code);
CREATE INDEX idx_api_created_at ON api_calls(created_at);

COMMENT ON TABLE api_calls IS 'Traçabilité de tous les appels API';
COMMENT ON COLUMN api_calls.duration_ms IS 'Durée de l''appel en millisecondes';

-- =====================================================
-- TABLE: data_changes
-- Historique des modifications de données
-- =====================================================
CREATE TABLE IF NOT EXISTS data_changes (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    operation VARCHAR(20) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    changed_fields TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_data_table ON data_changes(table_name);
CREATE INDEX idx_data_record ON data_changes(table_name, record_id);
CREATE INDEX idx_data_operation ON data_changes(operation);
CREATE INDEX idx_data_created_at ON data_changes(created_at);

COMMENT ON TABLE data_changes IS 'Historique complet des modifications de données';
COMMENT ON COLUMN data_changes.operation IS 'INSERT, UPDATE, DELETE';
COMMENT ON COLUMN data_changes.old_values IS 'Valeurs avant modification';
COMMENT ON COLUMN data_changes.new_values IS 'Valeurs après modification';

-- =====================================================
-- TABLE: login_history
-- Historique des connexions
-- =====================================================
CREATE TABLE IF NOT EXISTS login_history (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    email VARCHAR(255) NOT NULL,
    login_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    logout_time TIMESTAMP WITH TIME ZONE,
    ip_address VARCHAR(45),
    user_agent TEXT,
    location_country VARCHAR(100),
    location_city VARCHAR(100),
    success BOOLEAN DEFAULT true,
    failure_reason TEXT,
    session_duration_seconds INTEGER
);

CREATE INDEX idx_login_user_id ON login_history(user_id);
CREATE INDEX idx_login_email ON login_history(email);
CREATE INDEX idx_login_time ON login_history(login_time);
CREATE INDEX idx_login_success ON login_history(success);

COMMENT ON TABLE login_history IS 'Historique de toutes les tentatives de connexion';
COMMENT ON COLUMN login_history.session_duration_seconds IS 'Durée de la session en secondes';

-- =====================================================
-- TABLE: test_activity
-- Traçabilité des activités de tests
-- =====================================================
CREATE TABLE IF NOT EXISTS test_activity (
    id BIGSERIAL PRIMARY KEY,
    student_id BIGINT NOT NULL,
    test_id BIGINT NOT NULL,
    session_id BIGINT,
    activity_type VARCHAR(50) NOT NULL,
    question_id BIGINT,
    action_details JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_test_student ON test_activity(student_id);
CREATE INDEX idx_test_test_id ON test_activity(test_id);
CREATE INDEX idx_test_session ON test_activity(session_id);
CREATE INDEX idx_test_activity_type ON test_activity(activity_type);
CREATE INDEX idx_test_created_at ON test_activity(created_at);

COMMENT ON TABLE test_activity IS 'Traçabilité détaillée des activités pendant les tests';
COMMENT ON COLUMN test_activity.activity_type IS 'START_TEST, ANSWER_QUESTION, SKIP_QUESTION, SUBMIT_TEST, etc.';

-- =====================================================
-- TABLE: security_events
-- Événements de sécurité
-- =====================================================
CREATE TABLE IF NOT EXISTS security_events (
    id BIGSERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    severity VARCHAR(20) NOT NULL,
    user_id BIGINT,
    ip_address VARCHAR(45),
    description TEXT NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_security_type ON security_events(event_type);
CREATE INDEX idx_security_severity ON security_events(severity);
CREATE INDEX idx_security_user ON security_events(user_id);
CREATE INDEX idx_security_created_at ON security_events(created_at);

COMMENT ON TABLE security_events IS 'Événements de sécurité et tentatives d''intrusion';
COMMENT ON COLUMN security_events.event_type IS 'FAILED_LOGIN, BRUTE_FORCE, UNAUTHORIZED_ACCESS, etc.';
COMMENT ON COLUMN security_events.severity IS 'LOW, MEDIUM, HIGH, CRITICAL';

-- =====================================================
-- TABLE: performance_metrics
-- Métriques de performance
-- =====================================================
CREATE TABLE IF NOT EXISTS performance_metrics (
    id BIGSERIAL PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    metric_name VARCHAR(100) NOT NULL,
    metric_value DECIMAL(15,2),
    unit VARCHAR(50),
    tags JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_perf_service ON performance_metrics(service_name);
CREATE INDEX idx_perf_metric ON performance_metrics(metric_name);
CREATE INDEX idx_perf_created_at ON performance_metrics(created_at);

COMMENT ON TABLE performance_metrics IS 'Métriques de performance des services';
COMMENT ON COLUMN performance_metrics.metric_name IS 'response_time, memory_usage, cpu_usage, etc.';
COMMENT ON COLUMN performance_metrics.unit IS 'ms, MB, %, etc.';

-- =====================================================
-- VUES UTILES
-- =====================================================

-- Vue des actions utilisateurs récentes
CREATE OR REPLACE VIEW recent_user_actions AS
SELECT 
    al.id,
    al.user_email,
    al.user_role,
    al.action,
    al.entity_type,
    al.entity_id,
    al.status,
    al.created_at
FROM audit_logs al
WHERE al.created_at > NOW() - INTERVAL '7 days'
ORDER BY al.created_at DESC;

-- Vue des erreurs système récentes
CREATE OR REPLACE VIEW recent_errors AS
SELECT 
    sl.id,
    sl.service_name,
    sl.log_level,
    sl.message,
    sl.exception_type,
    sl.created_at
FROM system_logs sl
WHERE sl.log_level IN ('ERROR', 'FATAL')
  AND sl.created_at > NOW() - INTERVAL '24 hours'
ORDER BY sl.created_at DESC;

-- Vue des connexions échouées
CREATE OR REPLACE VIEW failed_logins AS
SELECT 
    lh.id,
    lh.email,
    lh.login_time,
    lh.ip_address,
    lh.failure_reason
FROM login_history lh
WHERE lh.success = false
  AND lh.login_time > NOW() - INTERVAL '24 hours'
ORDER BY lh.login_time DESC;

-- Vue des événements de sécurité critiques
CREATE OR REPLACE VIEW critical_security_events AS
SELECT 
    se.id,
    se.event_type,
    se.severity,
    se.user_id,
    se.ip_address,
    se.description,
    se.created_at
FROM security_events se
WHERE se.severity IN ('HIGH', 'CRITICAL')
  AND se.created_at > NOW() - INTERVAL '7 days'
ORDER BY se.created_at DESC;

-- =====================================================
-- FONCTIONS UTILITAIRES
-- =====================================================

-- Fonction pour nettoyer les vieux logs (> 90 jours)
CREATE OR REPLACE FUNCTION cleanup_old_logs()
RETURNS void AS $$
BEGIN
    DELETE FROM audit_logs WHERE created_at < NOW() - INTERVAL '90 days';
    DELETE FROM system_logs WHERE created_at < NOW() - INTERVAL '90 days';
    DELETE FROM api_calls WHERE created_at < NOW() - INTERVAL '90 days';
    DELETE FROM login_history WHERE login_time < NOW() - INTERVAL '90 days';
    DELETE FROM test_activity WHERE created_at < NOW() - INTERVAL '90 days';
    
    RAISE NOTICE 'Old logs cleaned up successfully';
END;
$$ LANGUAGE plpgsql;

COMMENT ON FUNCTION cleanup_old_logs() IS 'Nettoie les logs de plus de 90 jours';

-- =====================================================
-- PERMISSIONS
-- =====================================================

-- Accorder les permissions de base
-- GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_reader;
-- GRANT INSERT ON ALL TABLES IN SCHEMA public TO audit_writer;

-- =====================================================
-- DONNÉES INITIALES
-- =====================================================

-- Insérer un log système initial
INSERT INTO system_logs (service_name, log_level, message, metadata)
VALUES ('audit-service', 'INFO', 'Audit database initialized', '{"version": "1.0", "date": "2025-10-19"}');

-- Insérer une métrique de performance initiale
INSERT INTO performance_metrics (service_name, metric_name, metric_value, unit, tags)
VALUES ('audit-service', 'initialization_time', 0.5, 'seconds', '{"status": "success"}');

-- =====================================================
-- INDEXES ADDITIONNELS POUR PERFORMANCE
-- =====================================================

-- Index composites pour requêtes fréquentes
CREATE INDEX IF NOT EXISTS idx_audit_user_action_date ON audit_logs(user_id, action, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_system_service_level_date ON system_logs(service_name, log_level, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_data_table_record_date ON data_changes(table_name, record_id, created_at DESC);

-- Index pour les recherches de texte
CREATE INDEX IF NOT EXISTS idx_system_message_text ON system_logs USING gin(to_tsvector('french', message));
CREATE INDEX IF NOT EXISTS idx_security_desc_text ON security_events USING gin(to_tsvector('french', description));

COMMENT ON INDEX idx_audit_user_action_date IS 'Index composite pour recherche d''actions utilisateur';
COMMENT ON INDEX idx_system_service_level_date IS 'Index composite pour recherche de logs système';

-- =====================================================
-- FIN DU SCHÉMA tarl_audit
-- =====================================================

-- Afficher un message de confirmation
DO $$
BEGIN
    RAISE NOTICE 'tarl_audit database schema created successfully!';
    RAISE NOTICE 'Tables: audit_logs, system_logs, api_calls, data_changes, login_history, test_activity, security_events, performance_metrics';
    RAISE NOTICE 'Views: recent_user_actions, recent_errors, failed_logins, critical_security_events';
END $$;

