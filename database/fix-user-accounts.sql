-- Script de correction des comptes utilisateurs
-- À exécuter dans la base de données tarl_users

-- 1. Déverrouiller le compte admin
UPDATE users 
SET failed_login_attempts = 0, 
    locked_until = NULL 
WHERE email = 'admin@tarl.ma';

-- 2. Créer le compte de test s'il n'existe pas déjà
INSERT INTO users (email, password, role, is_active, created_at, updated_at, gender)
VALUES ('test@tarl.com', 'password123', 'STUDENT', true, NOW(), NOW(), NULL)
ON CONFLICT (email) DO NOTHING;

-- 3. Vérifier les comptes créés
SELECT id, email, role, is_active, failed_login_attempts, locked_until 
FROM users 
WHERE email IN ('admin@tarl.ma', 'test@tarl.com');


