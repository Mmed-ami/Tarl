-- =====================================================
-- MIGRATION COMPLÈTE - ÉLÈVES CE6
-- Script consolidé pour réappliquer toutes les modifications
-- Date: 10 Octobre 2025
-- =====================================================

\echo ''
\echo '========================================='
\echo '   MIGRATION COMPLÈTE CE6'
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 1: CRÉER LES TABLES SI NÉCESSAIRE
-- =====================================================

\echo '📋 Étape 1/5: Vérification des tables...'

-- Créer la table classes si elle n'existe pas
CREATE TABLE IF NOT EXISTS classes (
    id BIGSERIAL PRIMARY KEY,
    class_name VARCHAR(20) NOT NULL UNIQUE,
    level VARCHAR(10) NOT NULL CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')),
    group_number INTEGER NOT NULL,
    teacher_id BIGINT REFERENCES teachers(id) ON DELETE SET NULL,
    max_students INTEGER DEFAULT 30,
    current_students INTEGER DEFAULT 0,
    school VARCHAR(255) DEFAULT 'École TARL',
    academic_year VARCHAR(20) DEFAULT '2024-2025',
    status VARCHAR(20) DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE', 'ARCHIVED')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(level, group_number, academic_year)
);

-- Créer la table class_students si elle n'existe pas
CREATE TABLE IF NOT EXISTS class_students (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL REFERENCES classes(id) ON DELETE CASCADE,
    student_id BIGINT NOT NULL REFERENCES students(id) ON DELETE CASCADE,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'ENROLLED' CHECK (status IN ('ENROLLED', 'TRANSFERRED', 'GRADUATED', 'DROPPED')),
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(class_id, student_id)
);

\echo '✅ Tables vérifiées'

-- =====================================================
-- ÉTAPE 2: MODIFIER LA CONTRAINTE POUR 5 GROUPES
-- =====================================================

\echo '📋 Étape 2/5: Modification des contraintes...'

-- Supprimer l'ancienne contrainte et en créer une nouvelle
DO $$ 
BEGIN
    -- Supprimer la contrainte si elle existe
    ALTER TABLE classes DROP CONSTRAINT IF EXISTS classes_group_number_check;
    
    -- Ajouter la nouvelle contrainte avec 5 groupes
    ALTER TABLE classes ADD CONSTRAINT classes_group_number_check 
        CHECK (group_number IN (1, 2, 3, 4, 5));
    
    RAISE NOTICE 'Contrainte mise à jour pour 5 groupes';
EXCEPTION
    WHEN OTHERS THEN
        RAISE NOTICE 'Erreur lors de la modification de la contrainte: %', SQLERRM;
END $$;

\echo '✅ Contraintes modifiées'

-- =====================================================
-- ÉTAPE 3: CRÉER LES 5 CLASSES CE6
-- =====================================================

\echo '📋 Étape 3/5: Création des classes CE6...'

-- Insérer les 5 classes CE6
INSERT INTO classes (class_name, level, group_number, max_students, school, academic_year, status)
VALUES 
    ('6AEP1', 'CE6', 1, 35, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP2', 'CE6', 2, 35, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP3', 'CE6', 3, 35, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP4', 'CE6', 4, 35, 'École TARL', '2024-2025', 'ACTIVE'),
    ('6AEP5', 'CE6', 5, 35, 'École TARL', '2024-2025', 'ACTIVE')
ON CONFLICT (class_name) 
DO UPDATE SET 
    max_students = EXCLUDED.max_students,
    status = EXCLUDED.status;

\echo '✅ Classes CE6 créées'

-- =====================================================
-- ÉTAPE 4: AJOUTER L'ATTRIBUT assigned_class
-- =====================================================

\echo '📋 Étape 4/5: Ajout de l''attribut assigned_class...'

-- Ajouter la colonne assigned_class si elle n'existe pas
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM information_schema.columns 
        WHERE table_name = 'students' AND column_name = 'assigned_class'
    ) THEN
        ALTER TABLE students ADD COLUMN assigned_class VARCHAR(20);
        RAISE NOTICE 'Colonne assigned_class ajoutée';
    ELSE
        RAISE NOTICE 'Colonne assigned_class existe déjà';
    END IF;
END $$;

-- Créer l'index si nécessaire
CREATE INDEX IF NOT EXISTS idx_students_assigned_class ON students(assigned_class);

\echo '✅ Attribut assigned_class ajouté'

-- =====================================================
-- ÉTAPE 5: RÉPARTIR LES ÉLÈVES
-- =====================================================

\echo '📋 Étape 5/5: Répartition des élèves...'

-- Supprimer les anciennes assignations CE6
DELETE FROM class_students 
WHERE class_id IN (SELECT id FROM classes WHERE level = 'CE6');

-- Répartir les élèves sur les 5 classes
WITH numbered_students AS (
    SELECT 
        id,
        ROW_NUMBER() OVER (ORDER BY last_name, first_name) AS rn
    FROM students
    WHERE class_level = 'CE6'
),
ce6_classes AS (
    SELECT 
        id AS class_id,
        ROW_NUMBER() OVER (ORDER BY group_number) AS class_rn
    FROM classes
    WHERE level = 'CE6' AND status = 'ACTIVE'
)
INSERT INTO class_students (class_id, student_id, enrollment_date, status)
SELECT 
    (SELECT class_id FROM ce6_classes WHERE class_rn = ((ns.rn - 1) % 5) + 1),
    ns.id,
    CURRENT_DATE,
    'ENROLLED'
FROM numbered_students ns
ON CONFLICT (class_id, student_id) DO NOTHING;

-- Mettre à jour assigned_class pour tous les élèves CE6
UPDATE students s
SET assigned_class = c.class_name
FROM class_students cs
JOIN classes c ON cs.class_id = c.id
WHERE s.id = cs.student_id 
  AND cs.status = 'ENROLLED'
  AND c.level = 'CE6';

-- Mettre à jour les compteurs
UPDATE classes c
SET current_students = (
    SELECT COUNT(*)
    FROM class_students cs
    WHERE cs.class_id = c.id AND cs.status = 'ENROLLED'
)
WHERE c.level = 'CE6';

\echo '✅ Élèves répartis'

-- =====================================================
-- ÉTAPE 6: CRÉER LE TRIGGER DE SYNCHRONISATION
-- =====================================================

\echo '📋 Création du trigger de synchronisation...'

-- Créer la fonction trigger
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

-- Supprimer l'ancien trigger s'il existe
DROP TRIGGER IF EXISTS trigger_sync_student_assigned_class ON class_students;

-- Créer le trigger
CREATE TRIGGER trigger_sync_student_assigned_class
AFTER INSERT OR UPDATE OR DELETE ON class_students
FOR EACH ROW EXECUTE FUNCTION sync_student_assigned_class();

\echo '✅ Trigger créé'

-- =====================================================
-- RÉSUMÉ FINAL
-- =====================================================

\echo ''
\echo '========================================='
\echo '   RÉSUMÉ DE LA MIGRATION'
\echo '========================================='
\echo ''

SELECT 
    'Classes CE6 créées' AS "Étape",
    COUNT(*) AS "Nombre"
FROM classes
WHERE level = 'CE6'

UNION ALL

SELECT 
    'Élèves CE6 total' AS "Étape",
    COUNT(*) AS "Nombre"
FROM students
WHERE class_level = 'CE6'

UNION ALL

SELECT 
    'Élèves assignés' AS "Étape",
    COUNT(*) AS "Nombre"
FROM students
WHERE class_level = 'CE6' AND assigned_class IS NOT NULL;

\echo ''
\echo 'Répartition par classe :'
SELECT 
    assigned_class AS "Classe",
    COUNT(*) AS "Nb élèves"
FROM students
WHERE class_level = 'CE6' AND assigned_class IS NOT NULL
GROUP BY assigned_class
ORDER BY assigned_class;

\echo ''
\echo '========================================='
\echo '✅ MIGRATION TERMINÉE AVEC SUCCÈS !'
\echo '========================================='
\echo ''

