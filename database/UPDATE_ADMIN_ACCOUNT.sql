-- ============================================================================
-- Script de mise à jour du compte administrateur
-- ============================================================================
-- Ce script met à jour le compte admin principal :
--   Ancien email : elbouhaliadmin@tarl.ma
--   Nouvel email : elbouhalimohammedamine@tarl.ma
--   Nom : elbouhali
--   Prénom : Mohammed Amine
--   Mot de passe : 123456 (inchangé)
-- ============================================================================

-- Étape 1 : Mettre à jour l'email et le mot de passe dans la table users
UPDATE users
SET email = 'elbouhalimohammedamine@tarl.ma',
    password = '123456'
WHERE email = 'elbouhaliadmin@tarl.ma';

-- Étape 2 : Mettre à jour le prénom et nom dans la table admins
UPDATE admins
SET first_name = 'Mohammed Amine',
    last_name = 'elbouhali',
    updated_at = NOW()
WHERE user_id = (SELECT id FROM users WHERE email = 'elbouhalimohammedamine@tarl.ma');

-- Vérification : Afficher le compte mis à jour
SELECT 
    u.id,
    u.email,
    u.password,
    u.role,
    a.first_name,
    a.last_name,
    a.department,
    a.access_level
FROM users u
LEFT JOIN admins a ON u.id = a.user_id
WHERE u.email = 'elbouhalimohammedamine@tarl.ma';

-- ============================================================================
-- Résultat attendu :
-- id | email                              | password | role  | first_name     | last_name | department | access_level
-- ---|------------------------------------|---------:|-------|----------------|-----------|------------|-------------
-- XX | elbouhalimohammedamine@tarl.ma     | 123456   | ADMIN | Mohammed Amine | elbouhali | IT         | SUPER
-- ============================================================================

