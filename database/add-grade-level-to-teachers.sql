-- Migration: Ajouter grade_level à la table teachers
-- Objectif: Permettre aux enseignants d'être assignés à un niveau spécifique (CE1-CE6)

-- 1. Ajouter la colonne grade_level à la table teachers
ALTER TABLE teachers 
ADD COLUMN IF NOT EXISTS grade_level VARCHAR(10) CHECK (grade_level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'));

-- 2. Ajouter un index pour améliorer les performances de recherche
CREATE INDEX IF NOT EXISTS idx_teachers_grade_level ON teachers(grade_level);

-- 3. Ajouter un index composite pour les requêtes courantes (subject + grade_level)
CREATE INDEX IF NOT EXISTS idx_teachers_subject_level ON teachers(subject, grade_level);

-- 4. Mettre à jour les enseignants existants avec un niveau par défaut
-- Cette étape nécessite d'être adaptée selon vos données
COMMENT ON COLUMN teachers.grade_level IS 'Niveau d''enseignement principal de l''enseignant (CE1 à CE6)';

-- 5. Afficher les enseignants pour vérification
SELECT 
    id, 
    first_name, 
    last_name, 
    subject, 
    grade_level,
    school
FROM teachers
ORDER BY grade_level, subject;

-- Note: Après cette migration, vous devrez mettre à jour manuellement 
-- le grade_level pour chaque enseignant existant

