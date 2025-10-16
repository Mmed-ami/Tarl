-- Créer un utilisateur admin avec des données complètes
INSERT INTO users (email, password, role, firstName, lastName, isActive, createdAt, updatedAt)
VALUES (
    'admin@tarl.ma',
    'admin2025!',
    'ADMIN',
    'Administrateur',
    'TARL',
    true,
    NOW(),
    NOW()
)
ON DUPLICATE KEY UPDATE
    firstName = 'Administrateur',
    lastName = 'TARL',
    password = 'admin2025!',
    updatedAt = NOW();
