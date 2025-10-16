-- Script COMPLET pour remplir toutes les tables liées aux tests CE6
-- Remplit: student_responses, test_results, test_sessions, student_levels

-- Nettoyer les anciennes données CE6
DELETE FROM student_responses WHERE level = 'CE6';
DELETE FROM test_results WHERE test_level = 'CE6';
DELETE FROM test_sessions WHERE current_level = 'CE6' OR final_level = 'CE6';
DELETE FROM student_levels WHERE subject = 'math';

-- Remplir toutes les tables pour les 105 élèves CE6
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
    session_id BIGINT;
    test_duration INTEGER;
BEGIN
    FOREACH student_id IN ARRAY student_ids
    LOOP
        idx := idx + 1;
        
        -- Score entre 0 et 10 (0% à 100%)
        score_pattern := student_id % 11;
        
        -- Temps de test variable
        test_duration := 180 + (idx % 20) * 15;
        
        -- Timestamps étalés sur 15 jours
        session_start := NOW() - INTERVAL '1 day' * ((idx % 15)) - INTERVAL '1 hour' * ((idx % 24));
        test_time := session_start + INTERVAL '2 minutes';
        session_end := test_time + INTERVAL '1 second' * test_duration;
        
        correct_count := 0;
        
        -- 1. CRÉER LA SESSION DE TEST
        INSERT INTO test_sessions (
            student_id,
            subject,
            starting_level,
            current_level,
            final_level,
            tests_taken,
            session_start,
            session_end,
            completed,
            created_at,
            updated_at
        )
        VALUES (
            student_id,
            'math',
            'CE6',
            'CE6',
            'CE6',
            1,
            session_start,
            session_end,
            true,
            session_start,
            session_end
        )
        RETURNING id INTO session_id;
        
        -- 2. INSÉRER LES 10 RÉPONSES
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
                student_id, 
                subject, 
                level, 
                question_number, 
                is_correct, 
                created_at, 
                updated_at
            )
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
        
        -- 3. INSÉRER LE RÉSULTAT GLOBAL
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
            (correct_count * 10.0),
            CASE WHEN correct_count >= 7 THEN true ELSE false END,
            correct_count,
            10,
            test_duration,
            test_time,
            test_time,
            test_time
        );
        
        -- 4. ENREGISTRER LE NIVEAU DE L'ÉLÈVE
        INSERT INTO student_levels (
            student_id,
            subject,
            current_level,
            is_validated,
            last_test_date,
            created_at,
            updated_at
        )
        VALUES (
            student_id,
            'math',
            'CE6',
            CASE WHEN correct_count >= 7 THEN true ELSE false END,
            test_time,
            test_time,
            test_time
        );
        
        IF idx % 25 = 0 THEN
            RAISE NOTICE 'Progression: %/105 élèves traités', idx;
        END IF;
        
    END LOOP;
    
    RAISE NOTICE '✓ TERMINÉ: % élèves CE6 traités!', idx;
END $$;

-- AFFICHER LES RÉSUMÉS
\echo ''
\echo '========================================='
\echo 'RÉSUMÉ DES DONNÉES INSÉRÉES'
\echo '========================================='

\echo ''
\echo '1. student_responses (réponses détaillées):'
SELECT 
    COUNT(DISTINCT student_id) || ' élèves' as etudiants,
    COUNT(*) || ' réponses' as total_reponses,
    SUM(CASE WHEN is_correct THEN 1 ELSE 0 END) || ' correctes' as correctes,
    SUM(CASE WHEN NOT is_correct THEN 1 ELSE 0 END) || ' incorrectes' as incorrectes
FROM student_responses WHERE level = 'CE6';

\echo ''
\echo '2. test_results (résultats globaux):'
SELECT 
    COUNT(*) || ' tests' as total_tests,
    COUNT(CASE WHEN passed THEN 1 END) || ' réussis' as reussis,
    COUNT(CASE WHEN NOT passed THEN 1 END) || ' échoués' as echoues,
    CAST(AVG(score) AS INTEGER) || '%' as score_moyen
FROM test_results WHERE test_level = 'CE6';

\echo ''
\echo '3. test_sessions (sessions de test):'
SELECT 
    COUNT(*) || ' sessions' as total_sessions,
    COUNT(CASE WHEN completed THEN 1 END) || ' complétées' as completees
FROM test_sessions WHERE final_level = 'CE6';

\echo ''
\echo '4. student_levels (niveaux des élèves):'
SELECT 
    COUNT(*) || ' élèves' as total,
    COUNT(CASE WHEN is_validated THEN 1 END) || ' validés' as valides,
    COUNT(CASE WHEN NOT is_validated THEN 1 END) || ' non validés' as non_valides
FROM student_levels WHERE current_level = 'CE6' AND subject = 'math';

\echo ''
\echo 'RÉPARTITION DES SCORES:'
SELECT 
    correct_answers || '/10' as score,
    CAST(correct_answers * 10 AS INTEGER) || '%' as pct,
    COUNT(*) as nb_eleves,
    CASE WHEN passed THEN '✓' ELSE '✗' END as ok
FROM test_results
WHERE test_level = 'CE6'
GROUP BY correct_answers, passed
ORDER BY correct_answers DESC;

