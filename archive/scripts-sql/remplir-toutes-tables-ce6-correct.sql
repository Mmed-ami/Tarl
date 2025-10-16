-- Script COMPLET pour remplir toutes les tables liées aux tests CE6
-- Version corrigée avec les bonnes colonnes

-- Nettoyer les anciennes données
DELETE FROM student_responses WHERE level = 'CE6';
DELETE FROM test_results WHERE test_level = 'CE6';
DELETE FROM test_sessions WHERE subject = 'math';
DELETE FROM student_levels WHERE subject = 'math';

-- Remplir toutes les tables
DO $$
DECLARE
    student_ids INTEGER[] := ARRAY[2,10,11,12,513,514,515,516,517,518,519,520,521,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,537,538,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,554,555,556,557,558,559,560,561,562,563,564,565,566,567,568,569,570,571,572,573,574,575,576,577,578,579,580,581,582,583,584,585,586,587,588,589,590,591,592,593,594,595,596,597,598,599,600,601,602,603,604,605,606,607,608,609,610,611,612,613];
    student_id INTEGER;
    score_pattern INTEGER;
    correct_count INTEGER;
    test_time TIMESTAMP;
    session_start TIMESTAMP;
    session_end TIMESTAMP;
    i INTEGER;
    question_correct BOOLEAN;
    idx INTEGER := 0;
    test_duration INTEGER;
    final_level VARCHAR(10);
BEGIN
    FOREACH student_id IN ARRAY student_ids
    LOOP
        idx := idx + 1;
        score_pattern := student_id % 11;
        test_duration := 180 + (idx % 20) * 15;
        session_start := NOW() - INTERVAL '1 day' * ((idx % 15)) - INTERVAL '1 hour' * ((idx % 24));
        test_time := session_start + INTERVAL '2 minutes';
        session_end := test_time + INTERVAL '1 second' * test_duration;
        correct_count := 0;
        
        -- Déterminer le niveau final selon le score
        IF score_pattern >= 7 THEN
            final_level := 'CE6'; -- Niveau validé
        ELSIF score_pattern >= 4 THEN
            final_level := 'CE5'; -- Doit redescendre
        ELSE
            final_level := 'CE4'; -- Doit beaucoup redescendre
        END IF;
        
        -- 1. SESSION DE TEST
        INSERT INTO test_sessions (
            student_id, subject, starting_level, current_level, final_level,
            tests_taken, session_start, session_end, completed, created_at, updated_at
        )
        VALUES (
            student_id, 'math', 'CE6', 'CE6', final_level, 1,
            session_start, session_end, true, session_start, session_end
        );
        
        -- 2. RÉPONSES INDIVIDUELLES
        FOR i IN 1..10 LOOP
            IF score_pattern = 0 THEN
                question_correct := false;
            ELSIF score_pattern = 10 THEN
                question_correct := true;
            ELSE
                question_correct := ((i + student_id + idx) % 10) < score_pattern;
            END IF;
            
            IF question_correct THEN
                correct_count := correct_count + 1;
            END IF;
            
            INSERT INTO student_responses (
                student_id, subject, level, question_number, is_correct, created_at, updated_at
            )
            VALUES (
                student_id, 'math', 'CE6', i, question_correct,
                test_time + INTERVAL '1 second' * (i * 3),
                test_time + INTERVAL '1 second' * (i * 3)
            );
        END LOOP;
        
        -- 3. RÉSULTAT GLOBAL
        INSERT INTO test_results (
            student_id, subject, test_level, score, passed, 
            correct_answers, total_questions, time_spent, 
            test_date, created_at, updated_at
        )
        VALUES (
            student_id, 'math', 'CE6', (correct_count * 10.0),
            CASE WHEN correct_count >= 7 THEN true ELSE false END,
            correct_count, 10, test_duration, test_time, test_time, test_time
        );
        
        -- 4. NIVEAU DE L'ÉLÈVE
        INSERT INTO student_levels (
            student_id, subject, level, last_updated, created_at, updated_at
        )
        VALUES (
            student_id, 'math', final_level, test_time, test_time, test_time
        );
        
        IF idx % 25 = 0 THEN
            RAISE NOTICE '%/105 élèves traités', idx;
        END IF;
    END LOOP;
    
    RAISE NOTICE '✓ TERMINÉ: % élèves!', idx;
END $$;

-- RÉSUMÉS
SELECT '1. student_responses' as table_name, COUNT(DISTINCT student_id) as nb_eleves, COUNT(*) as nb_lignes FROM student_responses WHERE level = 'CE6'
UNION ALL
SELECT '2. test_results', COUNT(DISTINCT student_id), COUNT(*) FROM test_results WHERE test_level = 'CE6'
UNION ALL
SELECT '3. test_sessions', COUNT(DISTINCT student_id), COUNT(*) FROM test_sessions WHERE subject = 'math'
UNION ALL
SELECT '4. student_levels', COUNT(DISTINCT student_id), COUNT(*) FROM student_levels WHERE subject = 'math';

SELECT 
    correct_answers || '/10 (' || CAST(correct_answers * 10 AS INTEGER) || '%)' as score,
    COUNT(*) as nb_eleves,
    CASE WHEN passed THEN '✓ RÉUSSI' ELSE '✗ ÉCHEC' END as statut
FROM test_results
WHERE test_level = 'CE6'
GROUP BY correct_answers, passed
ORDER BY correct_answers DESC;

