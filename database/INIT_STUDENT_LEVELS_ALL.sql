-- Script pour initialiser les niveaux de tous les étudiants qui n'en ont pas encore
-- Cela élimine les erreurs 404 lors de la première connexion des étudiants
-- ============================================================================

-- Afficher le nombre d'étudiants sans niveaux
SELECT 
    COUNT(DISTINCT s.id) as "Étudiants sans niveaux"
FROM students s
LEFT JOIN student_levels sl ON s.id = sl.student_id
WHERE sl.id IS NULL;

-- Créer les niveaux pour tous les étudiants qui n'en ont pas
-- Pour chaque matière (maths, français, arabe)
DO $$
DECLARE
    student_record RECORD;
    subject_name TEXT;
BEGIN
    -- Pour chaque étudiant
    FOR student_record IN 
        SELECT DISTINCT s.id, s.class_level
        FROM students s
    LOOP
        -- Pour chaque matière
        FOREACH subject_name IN ARRAY ARRAY['maths', 'français', 'arabe']
        LOOP
            -- Vérifier si le niveau existe déjà
            IF NOT EXISTS (
                SELECT 1 
                FROM student_levels 
                WHERE student_id = student_record.id 
                AND subject = subject_name
            ) THEN
                -- Créer le niveau
                INSERT INTO student_levels (
                    student_id,
                    subject,
                    administrative_level,
                    pedagogical_level,
                    last_updated,
                    created_at,
                    updated_at
                ) VALUES (
                    student_record.id,
                    subject_name,
                    student_record.class_level::TEXT,  -- Niveau administratif = niveau de classe
                    NULL,                               -- Niveau pédagogique sera défini après les tests
                    NOW(),
                    NOW(),
                    NOW()
                );
                
                RAISE NOTICE 'Niveau créé pour étudiant % en % (classe: %)', 
                    student_record.id, 
                    subject_name, 
                    student_record.class_level;
            END IF;
        END LOOP;
    END LOOP;
    
    RAISE NOTICE '✅ Initialisation terminée!';
END $$;

-- Vérifier le résultat
SELECT 
    'Total étudiants' as "Type",
    COUNT(DISTINCT id) as "Nombre"
FROM students
UNION ALL
SELECT 
    'Étudiants avec niveaux' as "Type",
    COUNT(DISTINCT student_id) as "Nombre"
FROM student_levels
UNION ALL
SELECT 
    'Niveaux créés' as "Type",
    COUNT(*) as "Nombre"
FROM student_levels;

-- Afficher un échantillon des niveaux créés
SELECT 
    s.id as "ID Étudiant",
    s.first_name || ' ' || s.last_name as "Nom",
    s.class_level as "Classe",
    sl.subject as "Matière",
    sl.administrative_level as "Niveau Admin",
    sl.pedagogical_level as "Niveau Péda"
FROM students s
JOIN student_levels sl ON s.id = sl.student_id
ORDER BY s.id, sl.subject
LIMIT 20;

