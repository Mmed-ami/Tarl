-- ================================================================
-- REMPLACEMENT DE KARIMA BENNANI PAR OUMAIMA ELJAOUHARI
-- ================================================================

BEGIN;

-- Mettre a jour le nom dans la table teachers
UPDATE teachers
SET 
    first_name = 'Oumaima',
    last_name = 'Eljaouhari',
    updated_at = CURRENT_TIMESTAMP
WHERE id = 53;

-- Mettre a jour l'email dans la table users
UPDATE users
SET 
    email = 'oumaima.eljaouhari-teacher@tarl.ma',
    updated_at = CURRENT_TIMESTAMP
WHERE id = 55;

COMMIT;

-- Afficher le resultat
SELECT 
    u.email,
    t.first_name,
    t.last_name,
    t.subject,
    t.grade_level,
    t.school
FROM users u
JOIN teachers t ON u.id = t.user_id
WHERE u.id = 55;

