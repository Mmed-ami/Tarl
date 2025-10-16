-- Suggestions d'optimisation pour la structure actuelle

-- 1. Ajouter des contraintes de validation
ALTER TABLE users ADD CONSTRAINT check_student_fields 
CHECK (
    (role = 'STUDENT' AND class_level IS NOT NULL AND school = 'École TARL') OR
    (role = 'TEACHER' AND class_level IS NULL AND school != 'École TARL')
);

-- 2. Créer des index pour améliorer les performances
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_class_level ON users(class_level) WHERE role = 'STUDENT';
CREATE INDEX idx_users_school ON users(school) WHERE role = 'TEACHER';

-- 3. Ajouter des vues pour simplifier les requêtes
CREATE VIEW students_view AS
SELECT id, email, first_name, last_name, class_level, school, created_at
FROM users WHERE role = 'STUDENT';

CREATE VIEW teachers_view AS
SELECT id, email, first_name, last_name, school as subject, created_at
FROM users WHERE role = 'TEACHER';

-- 4. Ajouter des colonnes manquantes si nécessaire
ALTER TABLE users ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS date_of_birth DATE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS address TEXT;

