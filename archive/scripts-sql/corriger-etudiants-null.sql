-- Corriger les étudiants avec last_name NULL

BEGIN;

-- Afficher les étudiants avec last_name NULL
SELECT id, first_name, last_name, class_level 
FROM students 
WHERE last_name IS NULL;

-- Corriger en leur donnant un nom temporaire
UPDATE students
SET last_name = 'Student'
WHERE last_name IS NULL;

-- Afficher les résultats
SELECT 'Étudiants corrigés' as message, COUNT(*) as nombre
FROM students
WHERE last_name = 'Student';

COMMIT;

SELECT 'Correction terminée!' as message;

