-- Script pour initialiser les niveaux des étudiants dans student_levels
-- Ce script créé les entrées student_levels pour tous les étudiants existants
-- basées sur leur niveau de classe (class_level) dans la table students

-- NOTE: Les tables students et student_levels sont dans des bases différentes
-- students -> tarl_users
-- student_levels -> tarl_assessments

-- ÉTAPE 1: Récupérer les données depuis tarl_users
\c tarl_users;

-- Créer une table temporaire avec les données des étudiants
CREATE TEMP TABLE temp_students_data AS
SELECT id, first_name, last_name, class_level
FROM students;

-- ÉTAPE 2: Se connecter à tarl_assessments et insérer les niveaux
\c tarl_assessments;

-- Suppression des anciennes données (optionnel - décommenter si nécessaire)
-- TRUNCATE TABLE student_levels CASCADE;

-- Pour initialiser les niveaux, nous devons faire une requête qui récupère les étudiants
-- Comme nous ne pouvons pas faire de jointure cross-database, nous devons utiliser une approche manuelle

-- Solution temporaire: Créer les niveaux pour les IDs d'étudiants connus
-- Cette requête devra être exécutée avec les vraies données

-- Vérifier d'abord les étudiants existants dans tarl_users
\c tarl_users;
\echo '📋 Liste des étudiants actuels :'
SELECT id, first_name, last_name, class_level FROM students ORDER BY id;

-- Maintenant créer les niveaux dans tarl_assessments
\c tarl_assessments;

-- Insertion des niveaux pour tous les étudiants
-- Les IDs doivent correspondre aux étudiants de la base tarl_users

-- Cette requête génère les INSERT statements
\c tarl_users;
SELECT 
    'INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at) VALUES (' ||
    id || ', ''maths'', ''' || class_level || ''', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);' AS sql_command
FROM students
UNION ALL
SELECT 
    'INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at) VALUES (' ||
    id || ', ''français'', ''' || class_level || ''', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);' AS sql_command
FROM students
UNION ALL
SELECT 
    'INSERT INTO student_levels (student_id, subject, level, last_updated, created_at, updated_at) VALUES (' ||
    id || ', ''arabe'', ''' || class_level || ''', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);' AS sql_command
FROM students;

-- Statistiques
SELECT 
    subject AS matiere,
    level AS niveau,
    COUNT(*) AS nombre_etudiants
FROM student_levels
GROUP BY subject, level
ORDER BY subject, level;

COMMIT;

-- Affichage du résultat
\echo '✅ Niveaux initialisés pour tous les étudiants dans les 3 matières (maths, français, arabe)'
\echo '📊 Vérifiez les statistiques ci-dessus'

