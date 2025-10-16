-- Script pour remplir la table student_responses avec des réponses variées
-- pour tous les élèves CE6 (scores de 0% à 100%)

-- Supprimer les anciennes réponses de test pour les élèves CE6
DELETE FROM student_responses WHERE level = 'CE6';
DELETE FROM test_results WHERE test_level = 'CE6';

-- Insérer des réponses pour les élèves CE6 avec des scores variés (0 à 10/10)
DO $$
DECLARE
    student_ids INTEGER[] := ARRAY[2,10,11,12,513,514,515,516,517,518,519,520,521,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,537,538,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,554,555,556,557,558,559,560,561,562,563,564,565,566,567,568,569,570,571,572,573,574,575,576,577,578,579,580,581,582,583,584,585,586,587,588,589,590,591,592,593,594,595,596,597,598,599,600,601,602,603,604,605,606,607,608,609,610,611,612,613];
    student_id INTEGER;
    score_pattern INTEGER;
    correct_count INTEGER;
    test_time TIMESTAMP;
    i INTEGER;
    question_correct BOOLEAN;
    idx INTEGER := 0;
BEGIN
    -- Parcourir tous les student_ids
    FOREACH student_id IN ARRAY student_ids
    LOOP
        idx := idx + 1;
        
        -- Score variable entre 0 et 10 bonnes réponses
        -- Utiliser un pattern qui donne une distribution variée
        score_pattern := student_id % 11; -- Donne entre 0 et 10
        
        -- Timestamp unique pour chaque élève (étalé sur les 15 derniers jours)
        test_time := NOW() - INTERVAL '1 day' * ((idx % 15)) - INTERVAL '1 hour' * ((idx % 24));
        
        correct_count := 0;
        
        -- Insérer 10 réponses pour cet élève
        FOR i IN 1..10 LOOP
            -- Déterminer si cette question est correcte
            IF score_pattern = 0 THEN
                -- Score de 0: toutes fausses
                question_correct := false;
            ELSIF score_pattern = 10 THEN
                -- Score de 10/10: toutes correctes
                question_correct := true;
            ELSE
                -- Score partiel: distribuer les bonnes réponses de manière variée
                -- Pattern intelligent pour varier les positions des bonnes réponses
                question_correct := ((i + student_id + idx) % 10) < score_pattern;
            END IF;
            
            IF question_correct THEN
                correct_count := correct_count + 1;
            END IF;
            
            INSERT INTO student_responses (student_id, subject, level, question_number, is_correct, created_at, updated_at)
            VALUES (
                student_id,
                'math',
                'CE6',
                i,
                question_correct,
                test_time + INTERVAL '1 second' * (i * 3),
                test_time + INTERVAL '1 second' * (i * 3)
            );
        END LOOP;
        
        -- Insérer le résultat global dans test_results
        INSERT INTO test_results (
            student_id, 
            subject, 
            test_level, 
            score, 
            passed, 
            correct_answers, 
            total_questions, 
            time_spent, 
            test_date,
            created_at,
            updated_at
        )
        VALUES (
            student_id,
            'math',
            'CE6',
            (correct_count * 10.0), -- Score en pourcentage (0 à 100)
            CASE WHEN correct_count >= 7 THEN true ELSE false END,
            correct_count,
            10,
            180 + (idx % 15) * 20, -- Temps variable entre 180 et 460 secondes
            test_time,
            test_time,
            test_time
        );
        
        -- Afficher la progression tous les 20 élèves
        IF idx % 20 = 0 THEN
            RAISE NOTICE 'Progression: % élèves traités...', idx;
        END IF;
        
    END LOOP;
    
    RAISE NOTICE 'TERMINÉ: % élèves CE6 traités avec succès!', idx;
END $$;

-- Afficher un résumé détaillé
\echo ''
\echo '======================================='
\echo 'RÉSUMÉ DES DONNÉES INSÉRÉES'
\echo '======================================='
\echo ''

SELECT 
    COUNT(DISTINCT student_id) as nb_etudiants_ce6,
    COUNT(*) as nb_reponses_total,
    SUM(CASE WHEN is_correct = true THEN 1 ELSE 0 END) as reponses_correctes,
    SUM(CASE WHEN is_correct = false THEN 1 ELSE 0 END) as reponses_incorrectes
FROM student_responses
WHERE level = 'CE6';

\echo ''
\echo 'RÉPARTITION DES SCORES:'
\echo ''

SELECT 
    correct_answers as score_sur_10,
    CAST(correct_answers * 10 AS INTEGER) || '%' as pourcentage,
    COUNT(*) as nb_etudiants,
    CASE 
        WHEN passed = true THEN 'RÉUSSI ✓'
        ELSE 'NON RÉUSSI ✗'
    END as statut
FROM test_results
WHERE test_level = 'CE6'
GROUP BY correct_answers, passed
ORDER BY correct_answers DESC;

