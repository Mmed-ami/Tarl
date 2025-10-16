-- Créer un utilisateur admin pour les tests
-- Supprimer si existe déjà
DELETE FROM admins WHERE user_id IN (SELECT id FROM users WHERE email = 'testadmin@tarl.ma');
DELETE FROM users WHERE email = 'testadmin@tarl.ma';

-- Créer le user
INSERT INTO users (email, password, role, is_active, failed_login_attempts, locked_until, created_at, updated_at)
VALUES ('testadmin@tarl.ma', 'admin123', 'ADMIN', true, 0, NULL, NOW(), NOW());

-- Créer l'admin
INSERT INTO admins (user_id, first_name, last_name, phone, created_at, updated_at)
SELECT id, 'Test', 'Admin', NULL, NOW(), NOW()
FROM users
WHERE email = 'testadmin@tarl.ma';

-- Vérifier
SELECT u.id, u.email, u.role, a.first_name, a.last_name
FROM users u
LEFT JOIN admins a ON u.id = a.user_id
WHERE u.email = 'testadmin@tarl.ma';

