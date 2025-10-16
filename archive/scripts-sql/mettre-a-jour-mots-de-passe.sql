-- Script pour mettre à jour les mots de passe des étudiants
-- Format: nom_de_famille_minuscule + "2025!"
-- Exemple: alami2025!, bennani2025!, etc.

BEGIN;

-- Afficher les informations avant mise à jour
SELECT 
    'Avant mise à jour' as statut,
    COUNT(*) as "Total étudiants"
FROM students;

-- Mettre à jour les mots de passe en fonction des nouveaux noms de famille
UPDATE users u
SET password = LOWER(REPLACE(s.last_name, ' ', '')) || '2025!',
    updated_at = CURRENT_TIMESTAMP
FROM students s
WHERE u.id = s.user_id
  AND u.role = 'STUDENT'
  AND u.password != LOWER(REPLACE(s.last_name, ' ', '')) || '2025!';

-- Afficher les résultats
SELECT 
    'Mots de passe mis à jour' as message,
    COUNT(*) as nombre
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.role = 'STUDENT';

-- Afficher quelques exemples (sans afficher les vrais mots de passe pour la sécurité)
SELECT 
    s.first_name as "Prénom",
    s.last_name as "Nom",
    LOWER(REPLACE(s.last_name, ' ', '')) || '2025!' as "Format attendu du mot de passe",
    s.class_level as "Niveau"
FROM students s
JOIN users u ON s.user_id = u.id
ORDER BY s.id
LIMIT 10;

COMMIT;

SELECT 'Mise à jour des mots de passe terminée!' as message;
SELECT 'Format: nom_de_famille_minuscule + 2025!' as "Format du mot de passe";
SELECT 'Exemple: alami2025!, bennani2025!, guessous2025!' as "Exemples";

