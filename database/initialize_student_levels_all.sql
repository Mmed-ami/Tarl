-- ============================================================================
-- SCRIPT POUR INITIALISER LES NIVEAUX DE TOUS LES ÉTUDIANTS
-- ============================================================================
-- Ce script initialise les niveaux (student_levels) pour tous les étudiants
-- dans les 3 matières : maths, français, arabe
-- ============================================================================

\c tarl_assessments;

DO $$
DECLARE
    student_record RECORD;
    total_inserted INTEGER := 0;
    subject_name TEXT;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  INITIALISATION DES NIVEAUX DES ÉTUDIANTS                   ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    
    -- Pour chaque étudiant dans tarl_users.students
    FOR student_record IN 
        SELECT id, first_name, last_name, class_level
        FROM dblink('dbname=tarl_users user=postgres password=postgres123',
                   'SELECT id, first_name, last_name, class_level FROM students WHERE class_level IS NOT NULL')
        AS t(id INTEGER, first_name TEXT, last_name TEXT, class_level TEXT)
    LOOP
        -- Pour chaque matière (maths, français, arabe)
        FOREACH subject_name IN ARRAY ARRAY['maths', 'francais', 'arabe']
        LOOP
            -- Vérifier si le niveau existe déjà
            IF NOT EXISTS (
                SELECT 1 FROM student_levels 
                WHERE student_id = student_record.id 
                AND subject = subject_name
            ) THEN
                -- Créer le niveau pour cette matière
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
                    student_record.class_level,
                    student_record.class_level,
                    CURRENT_TIMESTAMP,
                    CURRENT_TIMESTAMP,
                    CURRENT_TIMESTAMP
                );
                
                total_inserted := total_inserted + 1;
            END IF;
        END LOOP;
        
        -- Afficher la progression tous les 50 élèves
        IF total_inserted % 150 = 0 THEN
            RAISE NOTICE '   ✓ % niveaux créés...', total_inserted;
        END IF;
    END LOOP;
    
    RAISE NOTICE '';
    RAISE NOTICE '══════════════════════════════════════════════════════════════';
    RAISE NOTICE '✅ TOTAL CRÉÉ: % niveaux', total_inserted;
    RAISE NOTICE '══════════════════════════════════════════════════════════════';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

SELECT 
    '📊 RÉPARTITION DES NIVEAUX PAR MATIÈRE ET NIVEAU' AS "Info";

SELECT 
    subject AS "Matière",
    administrative_level AS "Niveau",
    COUNT(*) AS "Nb Étudiants"
FROM student_levels
GROUP BY subject, administrative_level
ORDER BY subject, administrative_level;

SELECT 
    '📈 STATISTIQUES GLOBALES' AS "Info";

SELECT 
    COUNT(DISTINCT student_id) AS "Total Étudiants avec Niveaux",
    COUNT(*) AS "Total Entrées (3 par étudiant)"
FROM student_levels;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ INITIALISATION TERMINÉE                                 ║';
    RAISE NOTICE '║                                                              ║';
    RAISE NOTICE '║  Les étudiants peuvent maintenant passer des tests          ║';
    RAISE NOTICE '║  Les niveaux seront mis à jour automatiquement après tests  ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

