-- Fixer l'encodage des noms de matières
\c tarl_assessments;

-- Supprimer et recréer avec le bon encodage
UPDATE placement_tests SET subject = 'Mathématiques' WHERE subject LIKE 'Math%';
UPDATE placement_tests SET subject = 'Français' WHERE subject LIKE 'Fran%';
UPDATE placement_tests SET subject = 'Arabe' WHERE subject = 'Arabe';

-- Vérification
SELECT level, subject FROM placement_tests ORDER BY level, subject;

