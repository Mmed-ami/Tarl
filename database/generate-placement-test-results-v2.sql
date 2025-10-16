-- =====================================================
-- Script de génération de résultats de tests (Version 2)
-- Utilise des student_ids directs (pas de JOIN cross-database)
-- =====================================================

DO $$
DECLARE
    v_student_id BIGINT;
    v_session_id BIGINT;
    v_test_id BIGINT;
    v_level VARCHAR(20);
    v_score DECIMAL(5,2);
    v_correct_answers INTEGER;
    v_total_questions INTEGER;
    v_passed BOOLEAN;
    v_final_level VARCHAR(20);
    v_counter INTEGER := 0;
    v_random_score INTEGER;
    v_student_ids BIGINT[] := ARRAY[
        1, 2, 3, 4, 5, 6, 7, 8, 9, 10,
        11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
        21, 22, 23, 24, 25, 26, 27, 28, 29, 30,
        31, 32, 33, 34, 35, 36, 37, 38, 39, 40,
        41, 42, 43, 44, 45, 46, 47, 48, 49, 50,
        51, 52, 53, 54, 55, 56, 57, 58, 59, 60,
        61, 62, 63, 64, 65, 66, 67, 68, 69, 70,
        71, 72, 73, 74, 75, 76, 77, 78, 79, 80,
        81, 82, 83, 84, 85, 86, 87, 88, 89, 90,
        91, 92, 93, 94, 95, 96, 97, 98, 99, 100
    ];
    
BEGIN
    -- Boucle sur les student_ids
    FOREACH v_student_id IN ARRAY v_student_ids
    LOOP
        v_counter := v_counter + 1;
        
        -- Créer une session de test
        INSERT INTO placement_test_sessions (
            student_id, 
            subject, 
            starting_level, 
            current_level,
            session_status,
            tests_completed
        ) VALUES (
            v_student_id,
            'maths',
            'debutant',
            'debutant',
            'active',
            0
        ) RETURNING id INTO v_session_id;
        
        -- Distribution réaliste des niveaux
        v_random_score := (v_counter % 100) + 1;
        
        IF v_random_score <= 20 THEN
            v_final_level := 'pre_bases';
        ELSIF v_random_score <= 50 THEN
            v_final_level := 'debutant';
        ELSIF v_random_score <= 80 THEN
            v_final_level := 'intermediaire';
        ELSIF v_random_score <= 95 THEN
            v_final_level := 'avance';
        ELSE
            v_final_level := 'excellent';
        END IF;
        
        -- Créer les résultats pour chaque niveau testé
        FOR v_level IN 
            SELECT unnest(ARRAY['pre_bases', 'debutant', 'intermediaire', 'avance', 'excellent']) as level
        LOOP
            -- Récupérer les infos du test
            SELECT id, max_questions INTO v_test_id, v_total_questions
            FROM placement_tests
            WHERE subject = 'maths' AND level = v_level;
            
            IF v_level = v_final_level THEN
                -- Niveau final: échec (score 50-69%)
                v_score := 50 + (RANDOM() * 20);
                v_correct_answers := FLOOR(v_total_questions * v_score / 100);
                v_passed := FALSE;
                
                INSERT INTO placement_test_results (
                    session_id, student_id, test_id, level,
                    total_questions, correct_answers, score_percentage, passed,
                    objectives_passed, objectives_failed, time_spent
                ) VALUES (
                    v_session_id, v_student_id, v_test_id, v_level,
                    v_total_questions, v_correct_answers, v_score, v_passed,
                    FLOOR(RANDOM() * 2 + 1)::INTEGER,
                    FLOOR(RANDOM() * 2 + 1)::INTEGER,
                    300 + FLOOR(RANDOM() * 600)::INTEGER
                );
                
                EXIT; -- Arrêt au niveau final
                
            ELSIF v_level < v_final_level OR (v_final_level = 'pre_bases' AND v_level = 'pre_bases') THEN
                -- Niveaux précédents: réussite (70-100%)
                v_score := 70 + (RANDOM() * 30);
                v_correct_answers := FLOOR(v_total_questions * v_score / 100);
                v_passed := TRUE;
                
                INSERT INTO placement_test_results (
                    session_id, student_id, test_id, level,
                    total_questions, correct_answers, score_percentage, passed,
                    objectives_passed, objectives_failed, time_spent
                ) VALUES (
                    v_session_id, v_student_id, v_test_id, v_level,
                    v_total_questions, v_correct_answers, v_score, v_passed,
                    3, 0,
                    300 + FLOOR(RANDOM() * 600)::INTEGER
                );
            END IF;
        END LOOP;
        
        -- Compléter la session
        UPDATE placement_test_sessions
        SET 
            final_level = v_final_level,
            current_level = v_final_level,
            session_status = 'completed',
            session_end = CURRENT_TIMESTAMP,
            tests_completed = (SELECT COUNT(*) FROM placement_test_results WHERE session_id = v_session_id)
        WHERE id = v_session_id;
        
        -- Sauvegarder le niveau de placement
        INSERT INTO student_placement_levels (
            student_id, subject, level, level_display_name,
            placement_date, session_id, is_current
        ) VALUES (
            v_student_id, 'maths', v_final_level,
            CASE v_final_level
                WHEN 'pre_bases' THEN 'Pré-bases'
                WHEN 'debutant' THEN 'Débutant'
                WHEN 'intermediaire' THEN 'Intermédiaire'
                WHEN 'avance' THEN 'Avancé'
                WHEN 'excellent' THEN 'Excellent'
            END,
            CURRENT_TIMESTAMP, v_session_id, TRUE
        );
        
        -- Table student_levels pour compatibilité
        INSERT INTO student_levels (student_id, subject, level)
        VALUES (v_student_id, 'maths', v_final_level);
        
    END LOOP;
    
    RAISE NOTICE '✅ Génération terminée: % étudiants testés', v_counter;
    
END $$;

-- 📊 STATISTIQUES
SELECT '🎯 Sessions créées' as info, COUNT(*) as count FROM placement_test_sessions;
SELECT '📝 Résultats générés' as info, COUNT(*) as count FROM placement_test_results;
SELECT '🎓 Niveaux assignés' as info, COUNT(*) as count FROM student_placement_levels;

-- Distribution des niveaux
SELECT 
    '📊 DISTRIBUTION PAR NIVEAU' as title,
    level_display_name as niveau,
    COUNT(*) as étudiants,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM student_placement_levels), 1) || '%' as pourcentage
FROM student_placement_levels
GROUP BY level, level_display_name
ORDER BY 
    CASE level
        WHEN 'pre_bases' THEN 1
        WHEN 'debutant' THEN 2
        WHEN 'intermediaire' THEN 3
        WHEN 'avance' THEN 4
        WHEN 'excellent' THEN 5
    END;

