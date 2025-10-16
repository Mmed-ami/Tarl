-- Script pour remplir la table student_responses avec des réponses variées
-- pour tous les élèves CE6 comme s'ils avaient passé le test de maths CE6
-- Scores de 0% à 100% (0 à 10 bonnes réponses)

-- Supprimer les anciennes réponses de test pour les élèves CE6
DELETE FROM student_responses WHERE student_id IN (SELECT id FROM students WHERE class_level = 'CE6');
DELETE FROM test_results WHERE student_id IN (SELECT id FROM students WHERE class_level = 'CE6');

-- Insérer des réponses pour chaque élève CE6
DO $$
DECLARE
    student_record RECORD;
    score_pattern INTEGER;
    correct_count INTEGER;
    test_time TIMESTAMP;
    i INTEGER;
    question_correct BOOLEAN;
BEGIN
    -- Parcourir tous les élèves CE6
    FOR student_record IN 
        SELECT id FROM students WHERE class_level = 'CE6' ORDER BY id
    LOOP
        -- Score aléatoire entre 0 et 10 bonnes réponses
        score_pattern := student_record.id % 11; -- Donne entre 0 et 10
        
        -- Timestamp unique pour chaque élève (étalé sur les 10 derniers jours)
        test_time := NOW() - INTERVAL '1 day' * ((student_record.id % 10));
        
        correct_count := 0;
        
        -- Insérer 10 réponses pour cet élève
        FOR i IN 1..10 LOOP
            -- Déterminer si cette question est correcte
            -- On distribue les bonnes réponses de manière variée
            IF score_pattern = 0 THEN
                -- Score de 0: toutes fausses
                question_correct := false;
            ELSIF score_pattern = 10 THEN
                -- Score de 10: toutes correctes
                question_correct := true;
            ELSE
                -- Score partiel: distribuer les bonnes réponses de manière variée
                -- Utiliser un pattern pour varier les positions des bonnes réponses
                question_correct := ((i + student_record.id) % 10) < score_pattern;
            END IF;
            
            IF question_correct THEN
                correct_count := correct_count + 1;
            END IF;
            
            INSERT INTO student_responses (student_id, subject, level, question_number, is_correct, created_at, updated_at)
            VALUES (
                student_record.id,
                'math',
                'CE6',
                i,
                question_correct,
                test_time + INTERVAL '1 second' * (i * 2),
                test_time + INTERVAL '1 second' * (i * 2)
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
            student_record.id,
            'math',
            'CE6',
            (correct_count * 100.0 / 10), -- Score en pourcentage
            CASE WHEN correct_count >= 7 THEN true ELSE false END, -- Réussi si >= 70%
            correct_count,
            10,
            250 + (student_record.id % 10) * 25, -- Temps variable entre 250 et 475 secondes
            test_time,
            test_time,
            test_time
        );
        
    END LOOP;
    
    -- Message de confirmation
    RAISE NOTICE 'Réponses insérées avec succès pour tous les élèves CE6';
END $$;

-- Afficher un résumé des données insérées
SELECT 
    'RÉSUMÉ GLOBAL' as info,
    COUNT(DISTINCT student_id) as nb_etudiants,
    COUNT(*) as nb_reponses_total,
    SUM(CASE WHEN is_correct = true THEN 1 ELSE 0 END) as reponses_correctes,
    SUM(CASE WHEN is_correct = false THEN 1 ELSE 0 END) as reponses_incorrectes,
    ROUND(AVG(CASE WHEN is_correct = true THEN 100.0 ELSE 0 END), 1) || '%' as taux_reussite
FROM student_responses
WHERE level = 'CE6';

-- Afficher la répartition des scores
SELECT 
    correct_answers || '/10 (' || ROUND(score, 0) || '%)' as score,
    COUNT(*) as nb_etudiants,
    CASE 
        WHEN passed = true THEN 'RÉUSSI ✓'
        ELSE 'NON RÉUSSI ✗'
    END as statut
FROM test_results
WHERE test_level = 'CE6'
GROUP BY correct_answers, score, passed
ORDER BY correct_answers DESC;

-- Afficher quelques exemples d'étudiants
SELECT 
    s.id,
    s.first_name || ' ' || s.last_name as nom_complet,
    tr.correct_answers || '/10' as score,
    ROUND(tr.score, 0) || '%' as pourcentage,
    CASE WHEN tr.passed = true THEN 'RÉUSSI ✓' ELSE 'NON RÉUSSI ✗' END as statut,
    tr.test_date
FROM students s
JOIN test_results tr ON s.id = tr.student_id
WHERE s.class_level = 'CE6' AND tr.test_level = 'CE6'
ORDER BY tr.score DESC
LIMIT 15;

