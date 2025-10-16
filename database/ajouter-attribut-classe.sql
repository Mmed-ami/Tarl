-- =====================================================
-- AJOUTER L'ATTRIBUT "assigned_class" À LA TABLE STUDENTS
-- =====================================================

\echo ''
\echo '========================================='
\echo '   AJOUT DE L''ATTRIBUT CLASSE'
\echo '========================================='
\echo ''

-- 1. Ajouter la colonne assigned_class
\echo '➕ Ajout de la colonne assigned_class...'

ALTER TABLE students 
ADD COLUMN IF NOT EXISTS assigned_class VARCHAR(20);

\echo '✅ Colonne ajoutée !'
\echo ''

-- 2. Mettre à jour les élèves CE6 avec leur classe assignée
\echo '🔄 Mise à jour des classes pour les élèves CE6...'

UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE6';

\echo '✅ Classes mises à jour pour CE6 !'
\echo ''

-- 3. Créer un index pour optimiser les recherches
\echo '📊 Création d''index...'

CREATE INDEX IF NOT EXISTS idx_students_assigned_class ON students(assigned_class);

\echo '✅ Index créé !'
\echo ''

-- 4. Créer une fonction trigger pour synchroniser automatiquement
\echo '⚙️  Création du trigger de synchronisation...'

CREATE OR REPLACE FUNCTION sync_student_assigned_class()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' OR TG_OP = 'UPDATE' THEN
        IF NEW.status = 'ENROLLED' THEN
            UPDATE students 
            SET assigned_class = (
                SELECT class_name 
                FROM classes 
                WHERE id = NEW.class_id
            )
            WHERE id = NEW.student_id;
        END IF;
    ELSIF TG_OP = 'DELETE' THEN
        IF OLD.status = 'ENROLLED' THEN
            UPDATE students 
            SET assigned_class = NULL
            WHERE id = OLD.student_id;
        END IF;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trigger_sync_student_assigned_class ON class_students;

CREATE TRIGGER trigger_sync_student_assigned_class
AFTER INSERT OR UPDATE OR DELETE ON class_students
FOR EACH ROW EXECUTE FUNCTION sync_student_assigned_class();

\echo '✅ Trigger créé !'
\echo ''

-- 5. Afficher les élèves CE6 avec leur classe
\echo '========================================='
\echo '   ÉLÈVES CE6 AVEC LEURS CLASSES'
\echo '========================================='
\echo ''

SELECT 
    s.id AS "ID",
    s.first_name AS "Prénom",
    s.last_name AS "Nom",
    s.class_level AS "Niveau",
    s.assigned_class AS "Classe assignée",
    u.email AS "Email"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE6'
ORDER BY s.assigned_class, s.last_name, s.first_name
LIMIT 20;

\echo ''
\echo '(Affichage des 20 premiers élèves)'
\echo ''

-- 6. Statistiques par classe
\echo '========================================='
\echo '   STATISTIQUES PAR CLASSE'
\echo '========================================='
\echo ''

SELECT 
    assigned_class AS "Classe",
    COUNT(*) AS "Nombre d''élèves"
FROM students
WHERE class_level = 'CE6'
  AND assigned_class IS NOT NULL
GROUP BY assigned_class
ORDER BY assigned_class;

\echo ''
\echo '========================================='
\echo '✅ ATTRIBUT CLASSE AJOUTÉ ET SYNCHRONISÉ !'
\echo '========================================='
\echo ''

