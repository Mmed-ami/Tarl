-- Ajouter les colonnes manquantes à la table students

BEGIN;

-- Vérifier et ajouter parent_name si elle n'existe pas
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='students' AND column_name='parent_name') THEN
        ALTER TABLE students ADD COLUMN parent_name VARCHAR(200);
    END IF;
END $$;

-- Vérifier et ajouter emergency_contact si elle n'existe pas
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='students' AND column_name='emergency_contact') THEN
        ALTER TABLE students ADD COLUMN emergency_contact VARCHAR(20);
    END IF;
END $$;

-- Vérifier et ajouter medical_info si elle n'existe pas
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='students' AND column_name='medical_info') THEN
        ALTER TABLE students ADD COLUMN medical_info TEXT;
    END IF;
END $$;

-- Vérifier et ajouter enrollment_date si elle n'existe pas
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='students' AND column_name='enrollment_date') THEN
        ALTER TABLE students ADD COLUMN enrollment_date DATE DEFAULT CURRENT_DATE;
    END IF;
END $$;

-- Vérifier et ajouter status si elle n'existe pas
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns 
                   WHERE table_name='students' AND column_name='status') THEN
        ALTER TABLE students ADD COLUMN status VARCHAR(20) DEFAULT 'ACTIVE';
        ALTER TABLE students ADD CONSTRAINT students_status_check 
            CHECK (status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED', 'GRADUATED'));
    END IF;
END $$;

COMMIT;

-- Afficher la structure finale
\d students

