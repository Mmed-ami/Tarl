-- =====================================================
-- SCHEMA POUR LES LOGS D'AUDIT
-- =====================================================

-- Table audit_logs
CREATE TABLE IF NOT EXISTS audit_logs (
    id BIGSERIAL PRIMARY KEY,
    action VARCHAR(50) NOT NULL,
    entity_type VARCHAR(50) NOT NULL,
    entity_id BIGINT,
    user_id BIGINT,
    user_email VARCHAR(255),
    details TEXT,
    ip_address VARCHAR(45),
    timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    success BOOLEAN DEFAULT true,
    error_message TEXT
);

-- Index pour améliorer les performances
CREATE INDEX idx_audit_logs_action ON audit_logs(action);
CREATE INDEX idx_audit_logs_entity_type ON audit_logs(entity_type);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp DESC);
CREATE INDEX idx_audit_logs_user_email ON audit_logs(user_email);

-- Index composite pour les recherches fréquentes
CREATE INDEX idx_audit_logs_action_entity ON audit_logs(action, entity_type);
CREATE INDEX idx_audit_logs_user_timestamp ON audit_logs(user_id, timestamp DESC);

-- Commentaires
COMMENT ON TABLE audit_logs IS 'Journal d''audit pour la traçabilité des actions';
COMMENT ON COLUMN audit_logs.action IS 'Type d''action (CREATE, UPDATE, DELETE, LOGIN, LOGOUT, EXPORT, IMPORT)';
COMMENT ON COLUMN audit_logs.entity_type IS 'Type d''entité concernée (USER, STUDENT, TEACHER, ADMIN, etc.)';
COMMENT ON COLUMN audit_logs.entity_id IS 'ID de l''entité concernée';
COMMENT ON COLUMN audit_logs.user_id IS 'ID de l''utilisateur qui a effectué l''action';
COMMENT ON COLUMN audit_logs.user_email IS 'Email de l''utilisateur';
COMMENT ON COLUMN audit_logs.details IS 'Détails de l''action au format JSON';
COMMENT ON COLUMN audit_logs.ip_address IS 'Adresse IP du client';
COMMENT ON COLUMN audit_logs.timestamp IS 'Date et heure de l''action';
COMMENT ON COLUMN audit_logs.success IS 'Indicateur de succès de l''action';
COMMENT ON COLUMN audit_logs.error_message IS 'Message d''erreur en cas d''échec';

-- Fonction pour nettoyer automatiquement les anciens logs (plus de 90 jours)
CREATE OR REPLACE FUNCTION cleanup_old_audit_logs()
RETURNS void AS $$
BEGIN
    DELETE FROM audit_logs 
    WHERE timestamp < NOW() - INTERVAL '90 days';
END;
$$ LANGUAGE plpgsql;

-- Trigger pour la mise à jour automatique du timestamp
CREATE OR REPLACE FUNCTION update_audit_log_timestamp()
RETURNS TRIGGER AS $$
BEGIN
    NEW.timestamp = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_update_audit_log_timestamp
BEFORE INSERT ON audit_logs
FOR EACH ROW
EXECUTE FUNCTION update_audit_log_timestamp();

-- Vue pour les logs récents (dernières 24h)
CREATE OR REPLACE VIEW recent_audit_logs AS
SELECT 
    id,
    action,
    entity_type,
    entity_id,
    user_email,
    details,
    timestamp,
    success
FROM audit_logs
WHERE timestamp >= NOW() - INTERVAL '24 hours'
ORDER BY timestamp DESC;

-- Vue pour les statistiques quotidiennes
CREATE OR REPLACE VIEW daily_audit_stats AS
SELECT 
    DATE(timestamp) as date,
    action,
    entity_type,
    COUNT(*) as count,
    SUM(CASE WHEN success THEN 1 ELSE 0 END) as successful,
    SUM(CASE WHEN NOT success THEN 1 ELSE 0 END) as failed
FROM audit_logs
WHERE timestamp >= NOW() - INTERVAL '30 days'
GROUP BY DATE(timestamp), action, entity_type
ORDER BY date DESC, count DESC;

-- Exemple d'insertion de logs
INSERT INTO audit_logs (action, entity_type, entity_id, user_id, user_email, details, ip_address, success) VALUES
('LOGIN', 'USER', 1, 1, 'admin@tarl.ma', '{"message": "Connexion réussie"}', '192.168.1.1', true),
('CREATE', 'STUDENT', 100, 1, 'admin@tarl.ma', '{"entityName": "Ahmed Bennani", "message": "Création d''élève"}', '192.168.1.1', true),
('DELETE', 'STUDENT', 100, 1, 'admin@tarl.ma', '{"entityName": "Ahmed Bennani", "message": "Suppression d''élève"}', '192.168.1.1', true),
('EXPORT', 'STUDENT', NULL, 1, 'admin@tarl.ma', '{"count": 50, "format": "CSV", "message": "Export de 50 élèves"}', '192.168.1.1', true);

-- Requêtes utiles pour l'analyse

-- Logs par utilisateur
SELECT user_email, COUNT(*) as actions_count
FROM audit_logs
GROUP BY user_email
ORDER BY actions_count DESC;

-- Actions récentes par type
SELECT action, COUNT(*) as count
FROM audit_logs
WHERE timestamp >= NOW() - INTERVAL '7 days'
GROUP BY action
ORDER BY count DESC;

-- Logs d'erreur
SELECT *
FROM audit_logs
WHERE success = false
ORDER BY timestamp DESC;

-- Activité par heure de la journée
SELECT 
    EXTRACT(HOUR FROM timestamp) as hour,
    COUNT(*) as activity
FROM audit_logs
WHERE timestamp >= NOW() - INTERVAL '7 days'
GROUP BY EXTRACT(HOUR FROM timestamp)
ORDER BY hour;

