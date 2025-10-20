-- ============================================================================
-- SCRIPT SIMPLE POUR INITIALISER LES NIVEAUX DE TOUS LES ÉTUDIANTS
-- ============================================================================
-- Version simplifiée qui fonctionne sans dblink
-- ============================================================================

\c tarl_assessments;

-- Nettoyer d'abord les doublons potentiels
DELETE FROM student_levels 
WHERE id IN (
    SELECT id FROM (
        SELECT id, ROW_NUMBER() OVER (PARTITION BY student_id, subject ORDER BY id) as rn
        FROM student_levels
    ) t
    WHERE rn > 1
);

DO $$
DECLARE
    student_id_val INTEGER;
    class_level_val TEXT;
    total_inserted INTEGER := 0;
    subject_name TEXT;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  INITIALISATION DES NIVEAUX DES ÉTUDIANTS                   ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    
    -- Boucle sur les ID d'étudiants de 1 à 1000 (couvre tous les étudiants actuels)
    FOR student_id_val IN 1..1000 LOOP
        -- Pour chaque matière
        FOREACH subject_name IN ARRAY ARRAY['maths', 'francais', 'arabe'] LOOP
            -- Insérer seulement s'il n'existe pas déjà
            INSERT INTO student_levels (
                student_id,
                subject,
                administrative_level,
                pedagogical_level,
                last_updated,
                created_at,
                updated_at
            )
            SELECT 
                student_id_val,
                subject_name,
                'CE1',  -- Niveau par défaut, sera remplacé ci-dessous
                'CE1',  -- Niveau par défaut, sera remplacé ci-dessous
                CURRENT_TIMESTAMP,
                CURRENT_TIMESTAMP,
                CURRENT_TIMESTAMP
            WHERE NOT EXISTS (
                SELECT 1 FROM student_levels 
                WHERE student_id = student_id_val 
                AND subject = subject_name
            )
            -- Vérifier que l'étudiant existe dans tarl_users (on suppose qu'il existe si l'ID est valide)
            AND student_id_val IN (
                -- Cette sous-requête serait idéalement cross-database mais pour simplifier
                -- on va juste créer pour tous les IDs et nettoyer après
                SELECT generate_series(1, 1000)
            );
            
            IF FOUND THEN
                total_inserted := total_inserted + 1;
            END IF;
        END LOOP;
        
        -- Afficher la progression
        IF student_id_val % 100 = 0 THEN
            RAISE NOTICE '   ✓ Traité % étudiants...', student_id_val;
        END IF;
    END LOOP;
    
    RAISE NOTICE '';
    RAISE NOTICE '══════════════════════════════════════════════════════════════';
    RAISE NOTICE '✅ TOTAL CRÉÉ: % niveaux', total_inserted;
    RAISE NOTICE '';
    RAISE NOTICE 'ℹ️  Mise à jour des niveaux selon class_level...';
END $$;

-- Mettre à jour les niveaux selon la classe de l'étudiant
-- On utilise une table temporaire pour stocker les infos des étudiants
\c tarl_users;

-- Exporter les données vers un fichier temporaire
\copy (SELECT id, class_level FROM students WHERE class_level IS NOT NULL) TO '/tmp/student_class_levels.csv' WITH CSV;

\c tarl_assessments;

-- Créer une table temporaire et importer les données
CREATE TEMP TABLE temp_student_class (
    student_id INTEGER,
    class_level TEXT
);

\copy temp_student_class FROM '/tmp/student_class_levels.csv' WITH CSV;

-- Mettre à jour les niveaux
UPDATE student_levels sl
SET 
    administrative_level = tsc.class_level,
    pedagogical_level = tsc.class_level,
    updated_at = CURRENT_TIMESTAMP
FROM temp_student_class tsc
WHERE sl.student_id = tsc.student_id;

-- Nettoyer les niveaux pour les étudiants qui n'existent pas
DELETE FROM student_levels 
WHERE student_id NOT IN (SELECT student_id FROM temp_student_class);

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
    COUNT(*) AS "Total Entrées"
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

-- Nettoyer le fichier temporaire
\! rm -f /tmp/student_class_levels.csv
DROP TABLE IF EXISTS temp_student_class;

