-- =====================================================
-- Script de génération de résultats de tests de positionnement
-- Génère des résultats réalistes pour 100 étudiants (échantillon)
-- =====================================================

DO $$
DECLARE
    v_student_record RECORD;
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
    
BEGIN
    -- Boucle sur les 100 premiers étudiants
    FOR v_student_record IN 
        SELECT s.id as student_id, u.id as user_id
        FROM students s
        JOIN users u ON s.user_id = u.id
        WHERE u.role = 'STUDENT'
        LIMIT 100
    LOOP
        v_counter := v_counter + 1;
        
        -- Créer une session de test pour l'étudiant
        INSERT INTO placement_test_sessions (
            student_id, 
            subject, 
            starting_level, 
            current_level,
            session_status,
            tests_completed
        ) VALUES (
            v_student_record.student_id,
            'maths',
            'debutant',
            'debutant',
            'active',
            0
        ) RETURNING id INTO v_session_id;
        
        -- Déterminer un niveau aléatoire réaliste basé sur le compteur
        -- Distribution: 20% pre_bases, 30% debutant, 30% intermediaire, 15% avance, 5% excellent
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
        
        -- Créer des résultats pour chaque niveau jusqu'au niveau final
        FOR v_level IN 
            SELECT unnest(ARRAY['pre_bases', 'debutant', 'intermediaire', 'avance', 'excellent']) as level
        LOOP
            -- Récupérer le test_id pour ce niveau
            SELECT id, max_questions INTO v_test_id, v_total_questions
            FROM placement_tests
            WHERE subject = 'maths' AND level = v_level;
            
            -- Calculer le score selon si c'est le niveau final ou non
            IF v_level = v_final_level THEN
                -- Au niveau final: score entre 50-70% (juste avant le seuil)
                v_score := 50 + (RANDOM() * 20);
                v_correct_answers := FLOOR(v_total_questions * v_score / 100);
                v_passed := FALSE;
                
                -- Insérer le résultat
                INSERT INTO placement_test_results (
                    session_id,
                    student_id,
                    test_id,
                    level,
                    total_questions,
                    correct_answers,
                    score_percentage,
                    passed,
                    objectives_passed,
                    objectives_failed,
                    time_spent
                ) VALUES (
                    v_session_id,
                    v_student_record.student_id,
                    v_test_id,
                    v_level,
                    v_total_questions,
                    v_correct_answers,
                    v_score,
                    v_passed,
                    CASE 
                        WHEN v_score >= 70 THEN 3
                        WHEN v_score >= 50 THEN 2
                        ELSE 1
                    END,
                    CASE 
                        WHEN v_score >= 70 THEN 0
                        WHEN v_score >= 50 THEN 1
                        ELSE 2
                    END,
                    300 + FLOOR(RANDOM() * 600)::INTEGER
                );
                
                -- Arrêter la boucle ici (niveau final atteint)
                EXIT;
                
            ELSIF v_level < v_final_level OR v_final_level = 'pre_bases' THEN
                -- Avant le niveau final: score >= 70% (réussite)
                v_score := 70 + (RANDOM() * 30);
                v_correct_answers := FLOOR(v_total_questions * v_score / 100);
                v_passed := TRUE;
                
                -- Insérer le résultat
                INSERT INTO placement_test_results (
                    session_id,
                    student_id,
                    test_id,
                    level,
                    total_questions,
                    correct_answers,
                    score_percentage,
                    passed,
                    objectives_passed,
                    objectives_failed,
                    time_spent
                ) VALUES (
                    v_session_id,
                    v_student_record.student_id,
                    v_test_id,
                    v_level,
                    v_total_questions,
                    v_correct_answers,
                    v_score,
                    v_passed,
                    3,
                    0,
                    300 + FLOOR(RANDOM() * 600)::INTEGER
                );
            END IF;
        END LOOP;
        
        -- Compléter la session avec le niveau final
        UPDATE placement_test_sessions
        SET 
            final_level = v_final_level,
            current_level = v_final_level,
            session_status = 'completed',
            session_end = CURRENT_TIMESTAMP,
            tests_completed = (
                SELECT COUNT(*) 
                FROM placement_test_results 
                WHERE session_id = v_session_id
            )
        WHERE id = v_session_id;
        
        -- Sauvegarder le niveau de placement de l'étudiant
        INSERT INTO student_placement_levels (
            student_id,
            subject,
            level,
            level_display_name,
            placement_date,
            session_id,
            is_current
        ) VALUES (
            v_student_record.student_id,
            'maths',
            v_final_level,
            CASE v_final_level
                WHEN 'pre_bases' THEN 'Pré-bases'
                WHEN 'debutant' THEN 'Débutant'
                WHEN 'intermediaire' THEN 'Intermédiaire'
                WHEN 'avance' THEN 'Avancé'
                WHEN 'excellent' THEN 'Excellent'
            END,
            CURRENT_TIMESTAMP,
            v_session_id,
            TRUE
        );
        
        -- Mettre à jour aussi la table student_levels pour compatibilité
        INSERT INTO student_levels (
            student_id,
            subject,
            level
        ) VALUES (
            v_student_record.student_id,
            'maths',
            v_final_level
        );
        
    END LOOP;
    
    RAISE NOTICE 'Génération terminée: % étudiants testés', v_counter;
    
END $$;

-- Afficher les statistiques
SELECT 
    'Sessions créées' as stat,
    COUNT(*) as count
FROM placement_test_sessions;

SELECT 
    'Résultats générés' as stat,
    COUNT(*) as count
FROM placement_test_results;

SELECT 
    'Niveaux de placement' as stat,
    COUNT(*) as count
FROM student_placement_levels;

-- Distribution des niveaux
SELECT 
    level,
    level_display_name,
    COUNT(*) as students,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM student_placement_levels), 2) as percentage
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

-- Statistiques des scores moyens par niveau
SELECT 
    ptr.level,
    COUNT(*) as total_tests,
    ROUND(AVG(ptr.score_percentage), 2) as avg_score,
    ROUND(AVG(ptr.time_spent)::NUMERIC, 0) as avg_time_seconds
FROM placement_test_results ptr
GROUP BY ptr.level
ORDER BY 
    CASE ptr.level
        WHEN 'pre_bases' THEN 1
        WHEN 'debutant' THEN 2
        WHEN 'intermediaire' THEN 3
        WHEN 'avance' THEN 4
        WHEN 'excellent' THEN 5
    END;

