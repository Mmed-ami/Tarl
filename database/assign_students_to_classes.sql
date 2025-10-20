-- ============================================================================
-- SCRIPT POUR ASSIGNER LES ÉLÈVES AUX CLASSES
-- ============================================================================
-- Ce script assigne automatiquement les élèves aux classes en fonction de
-- leur class_level (CE1, CE2, CE3, CE4, CE5, CE6)
-- ============================================================================

\c tarl_users;

DO $$
DECLARE
    total_students_assigned INTEGER := 0;
    students_per_class INTEGER;
    current_level TEXT;
    level_student_count INTEGER;
    level_class_count INTEGER;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ASSIGNATION DES ÉLÈVES AUX CLASSES                         ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    
    -- Pour chaque niveau (CE1 à CE6)
    FOR current_level IN 
        SELECT DISTINCT level FROM classes ORDER BY level
    LOOP
        -- Compter les élèves de ce niveau sans classe
        SELECT COUNT(*) INTO level_student_count
        FROM students
        WHERE class_level = current_level AND class_id IS NULL;
        
        -- Compter le nombre de classes pour ce niveau
        SELECT COUNT(*) INTO level_class_count
        FROM classes
        WHERE level = current_level;
        
        IF level_student_count > 0 AND level_class_count > 0 THEN
            RAISE NOTICE '📚 Niveau %: % élèves → % classes', 
                current_level, level_student_count, level_class_count;
            
            -- Assigner les élèves aux classes de manière équitable
            -- Utilise ROW_NUMBER() pour distribuer équitablement
            WITH numbered_students AS (
                SELECT 
                    s.id,
                    ROW_NUMBER() OVER (ORDER BY s.id) as student_num
                FROM students s
                WHERE s.class_level = current_level 
                AND s.class_id IS NULL
            ),
            numbered_classes AS (
                SELECT 
                    c.id,
                    ROW_NUMBER() OVER (ORDER BY c.id) as class_num
                FROM classes c
                WHERE c.level = current_level
            )
            UPDATE students
            SET class_id = numbered_classes.id,
                updated_at = CURRENT_TIMESTAMP
            FROM numbered_students
            CROSS JOIN LATERAL (
                SELECT id 
                FROM numbered_classes
                WHERE class_num = ((student_num - 1) % level_class_count) + 1
            ) AS numbered_classes
            WHERE students.id = numbered_students.id;
            
            GET DIAGNOSTICS students_per_class = ROW_COUNT;
            total_students_assigned := total_students_assigned + students_per_class;
            
            RAISE NOTICE '   ✓ % élèves assignés', students_per_class;
        ELSE
            IF level_student_count = 0 THEN
                RAISE NOTICE '⚠️  Niveau %: Aucun élève à assigner', current_level;
            ELSE
                RAISE NOTICE '❌ Niveau %: Pas de classes disponibles', current_level;
            END IF;
        END IF;
        
        RAISE NOTICE '';
    END LOOP;
    
    RAISE NOTICE '══════════════════════════════════════════════════════════════';
    RAISE NOTICE '✅ TOTAL ASSIGNÉ: % élèves', total_students_assigned;
    RAISE NOTICE '══════════════════════════════════════════════════════════════';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

SELECT 
    '📊 RÉPARTITION DES ÉLÈVES PAR CLASSE' AS "Info";

SELECT 
    c.id as "ID Classe",
    c.level as "Niveau",
    COUNT(s.id) as "Nb Élèves"
FROM classes c
LEFT JOIN students s ON c.id = s.class_id
GROUP BY c.id, c.level
ORDER BY c.level, c.id;

SELECT 
    '📈 STATISTIQUES GLOBALES' AS "Info";

SELECT 
    COUNT(*) as "Total Élèves",
    COUNT(class_id) as "Élèves avec Classe",
    COUNT(*) - COUNT(class_id) as "Élèves sans Classe"
FROM students;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ ASSIGNATION TERMINÉE                                    ║';
    RAISE NOTICE '║                                                              ║';
    RAISE NOTICE '║  Les élèves sont maintenant assignés aux classes            ║';
    RAISE NOTICE '║  Vous pouvez maintenant initialiser les niveaux (student_levels) ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

