-- Ajouter l'entrée admin manquante pour l'utilisateur admin@tarl.ma
INSERT INTO admins (user_id, first_name, last_name, department, access_level, created_at, updated_at)
SELECT 
    u.id,
    'Administrateur',
    'TARL',
    'IT',
    'SUPER',
    NOW(),
    NOW()
FROM users u 
WHERE u.email = 'admin@tarl.ma' 
AND u.role = 'ADMIN'
AND NOT EXISTS (
    SELECT 1 FROM admins a WHERE a.user_id = u.id
);
