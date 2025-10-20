-- =====================================================
-- VÉRIFICATION COMPLÈTE DU SYSTÈME DE TESTS CE6
-- Vérification et simulation pour l'élève هشام وقاس
-- =====================================================

\echo '══════════════════════════════════════════════════════════════════'
\echo '🚀 VÉRIFICATION COMPLÈTE DU SYSTÈME DE TESTS CE6'
\echo '══════════════════════════════════════════════════════════════════'

-- =====================================================
-- ÉTAPE 1: Vérification des tests CE6
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '📋 ÉTAPE 1: Vérification des tests CE6 dans la base de données'
\echo '══════════════════════════════════════════════════════════════════'

\c tarl_assessments

SELECT 
    '✅ Tests CE6 disponibles:' as "═══════════════════════════════";

SELECT 
    id as "ID",
    subject as "Matière",
    grade_level as "Niveau",
    title as "Titre",
    duration_minutes as "Durée (min)",
    passing_threshold as "Seuil (%)",
    is_active as "Actif"
FROM placement_tests
WHERE grade_level = 'CE6'
ORDER BY subject;

-- =====================================================
-- ÉTAPE 2: Vérification des questions CE6 Maths
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '📋 ÉTAPE 2: Vérification des questions CE6 Maths (30 attendues)'
\echo '══════════════════════════════════════════════════════════════════'

-- Compter les objectifs et questions
SELECT 
    '✅ Statistiques CE6 Maths:' as "═══════════════════════════════";

SELECT 
    COUNT(DISTINCT o.id) as "Objectifs",
    COUNT(DISTINCT q.id) as "Questions"
FROM placement_tests pt
LEFT JOIN objectives o ON pt.id = o.placement_test_id
LEFT JOIN questions q ON o.id = q.objective_id
WHERE pt.grade_level = 'CE6' AND pt.subject = 'maths';

-- Répartition par objectif
SELECT 
    '📊 Répartition par objectif:' as "═══════════════════════════════";

SELECT 
    o.objective_number as "N°",
    o.title as "Titre de l'objectif",
    COUNT(q.id) as "Questions"
FROM objectives o
INNER JOIN placement_tests pt ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE pt.grade_level = 'CE6' AND pt.subject = 'maths'
GROUP BY o.id, o.objective_number, o.title
ORDER BY o.objective_number;

-- =====================================================
-- ÉTAPE 3: Création de l'élève هشام وقاس
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '👤 ÉTAPE 3: Création de l élève هشام وقاس (Hicham Oukas)'
\echo '══════════════════════════════════════════════════════════════════'

\c tarl_users

-- Vérifier si l'élève existe déjà
DO $$
DECLARE
    v_user_id BIGINT;
    v_existing_count INTEGER;
BEGIN
    -- Compter les élèves existants
    SELECT COUNT(*) INTO v_existing_count
    FROM users u
    INNER JOIN students s ON u.id = s.user_id
    WHERE s.first_name = 'هشام' AND s.last_name = 'وقاس';
    
    IF v_existing_count > 0 THEN
        RAISE NOTICE '✅ L''élève هشام وقاس existe déjà';
    ELSE
        -- Créer l'utilisateur
        INSERT INTO users (email, password, role, is_active, failed_login_attempts, created_at, updated_at)
        VALUES ('hicham.oukas@tarl.ma', 'oukas2025!', 'STUDENT', true, 0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
        RETURNING id INTO v_user_id;
        
        -- Créer l'élève
        INSERT INTO students (
            user_id, first_name, last_name, date_of_birth, class_level, school,
            parent_phone, parent_email, parent_name, address, enrollment_date, status,
            created_at, updated_at
        )
        VALUES (
            v_user_id, 'هشام', 'وقاس', '2013-05-15', 'CE6', 'École Fakih Abdessalam Ezzahraoui',
            '0661234567', 'parent.hicham@gmail.com', 'محمد وقاس', 'Rabat', CURRENT_DATE, 'ACTIVE',
            CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
        );
        
        RAISE NOTICE '✅ Élève هشام وقاس créé avec succès (ID: %)', v_user_id;
    END IF;
END $$;

-- Afficher l'élève
SELECT 
    '✅ Informations de l''élève:' as "═══════════════════════════════";

SELECT 
    u.id as "ID",
    s.first_name as "Prénom",
    s.last_name as "Nom",
    s.class_level as "Niveau",
    s.school as "École",
    u.email as "Email",
    s.status as "Statut"
FROM users u
INNER JOIN students s ON u.id = s.user_id
WHERE s.first_name = 'هشام' AND s.last_name = 'وقاس';

-- =====================================================
-- ÉTAPE 4: Simulation du passage du test CE6 Maths
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '🎯 ÉTAPE 4: Simulation du passage du test CE6 Maths'
\echo '══════════════════════════════════════════════════════════════════'

\c tarl_assessments

DO $$
DECLARE
    v_student_id BIGINT;
    v_test_id BIGINT;
    v_result_id BIGINT;
    v_question RECORD;
    v_is_correct BOOLEAN;
    v_correct_count INTEGER := 0;
    v_total_count INTEGER := 0;
    v_total_points DECIMAL := 0;
    v_earned_points DECIMAL := 0;
    v_score_percentage DECIMAL;
    v_random DECIMAL;
    v_success_prob DECIMAL;
BEGIN
    -- Récupérer l'ID de l'élève (depuis tarl_users)
    -- Note: Dans un environnement réel, on utiliserait dblink pour croiser les bases
    -- Pour cette simulation, on suppose que l'ID est connu
    
    -- Obtenir l'ID du test CE6 Maths
    SELECT id INTO v_test_id
    FROM placement_tests
    WHERE grade_level = 'CE6' AND subject = 'maths'
    LIMIT 1;
    
    IF v_test_id IS NULL THEN
        RAISE EXCEPTION 'Test CE6 Maths non trouvé';
    END IF;
    
    RAISE NOTICE '✅ Test CE6 Maths trouvé: ID %', v_test_id;
    
    -- Pour cette simulation, on utilise un ID d'élève existant ou on en crée un temporaire
    -- Dans la vraie base, il faudra remplacer par l'ID réel de هشام وقاس
    v_student_id := 9999; -- ID temporaire pour la simulation
    
    -- Créer un résultat de test
    INSERT INTO test_results (
        student_id, placement_test_id, start_time, status,
        created_at, updated_at
    )
    VALUES (
        v_student_id, v_test_id, CURRENT_TIMESTAMP, 'in_progress',
        CURRENT_TIMESTAMP, CURRENT_TIMESTAMP
    )
    RETURNING id INTO v_result_id;
    
    RAISE NOTICE '✅ Session de test créée: ID %', v_result_id;
    RAISE NOTICE '📊 Simulation des réponses...';
    
    -- Simuler les réponses pour chaque question
    FOR v_question IN (
        SELECT 
            q.id as question_id,
            q.question_text,
            q.question_type,
            q.correct_answer,
            q.difficulty_level,
            q.points,
            o.objective_number
        FROM questions q
        INNER JOIN objectives o ON q.objective_id = o.id
        WHERE o.placement_test_id = v_test_id
        ORDER BY o.objective_number, q.difficulty_order
    ) LOOP
        -- Probabilité de réussite basée sur la difficulté
        v_success_prob := CASE v_question.difficulty_level
            WHEN 'FACILE' THEN 0.95
            WHEN 'MOYENNE' THEN 0.85
            WHEN 'DIFFICILE' THEN 0.70
            ELSE 0.80
        END;
        
        -- Générer un nombre aléatoire pour déterminer la réussite
        v_random := random();
        v_is_correct := v_random < v_success_prob;
        
        -- Enregistrer la réponse
        INSERT INTO student_answers (
            test_result_id, question_id, student_answer, is_correct,
            points_earned, time_spent_seconds, created_at
        )
        VALUES (
            v_result_id,
            v_question.question_id,
            CASE WHEN v_is_correct THEN v_question.correct_answer ELSE 'wrong_answer' END,
            v_is_correct,
            CASE WHEN v_is_correct THEN v_question.points ELSE 0 END,
            60 + floor(random() * 60)::INTEGER, -- Temps entre 60 et 120 secondes
            CURRENT_TIMESTAMP
        );
        
        v_total_count := v_total_count + 1;
        v_total_points := v_total_points + v_question.points;
        
        IF v_is_correct THEN
            v_correct_count := v_correct_count + 1;
            v_earned_points := v_earned_points + v_question.points;
        END IF;
        
        -- Log de progression
        IF v_total_count % 5 = 0 THEN
            RAISE NOTICE '   ... % questions traitées', v_total_count;
        END IF;
    END LOOP;
    
    -- Calculer le score
    v_score_percentage := (v_earned_points / v_total_points * 100);
    
    -- Mettre à jour le résultat du test
    UPDATE test_results
    SET 
        end_time = CURRENT_TIMESTAMP,
        status = 'completed',
        score_percentage = ROUND(v_score_percentage, 2),
        total_questions = v_total_count,
        correct_answers = v_correct_count,
        total_points = v_total_points,
        earned_points = v_earned_points,
        passed = v_score_percentage >= 70.0,
        updated_at = CURRENT_TIMESTAMP
    WHERE id = v_result_id;
    
    -- Calculer et enregistrer les scores par objectif
    INSERT INTO objective_results (
        test_result_id, objective_id, score_percentage, passed,
        questions_attempted, questions_correct, created_at
    )
    SELECT 
        v_result_id,
        o.id,
        ROUND((SUM(CASE WHEN sa.is_correct THEN 1 ELSE 0 END)::DECIMAL / COUNT(*) * 100), 2),
        (SUM(CASE WHEN sa.is_correct THEN 1 ELSE 0 END)::DECIMAL / COUNT(*) * 100) >= 70.0,
        COUNT(*),
        SUM(CASE WHEN sa.is_correct THEN 1 ELSE 0 END),
        CURRENT_TIMESTAMP
    FROM objectives o
    INNER JOIN questions q ON q.objective_id = o.id
    INNER JOIN student_answers sa ON sa.question_id = q.id
    WHERE o.placement_test_id = v_test_id
      AND sa.test_result_id = v_result_id
    GROUP BY o.id;
    
    RAISE NOTICE '';
    RAISE NOTICE '✅ Test complété avec succès!';
    RAISE NOTICE '   📊 Score: %.1f%%', v_score_percentage;
    RAISE NOTICE '   ✓ Bonnes réponses: %/%', v_correct_count, v_total_count;
    RAISE NOTICE '   🎯 Points: %.1f/%.1f', v_earned_points, v_total_points;
    RAISE NOTICE '   %', CASE WHEN v_score_percentage >= 70 THEN '✅ TEST RÉUSSI' ELSE '❌ TEST ÉCHOUÉ' END;
    
END $$;

-- =====================================================
-- ÉTAPE 5: Vérification des résultats enregistrés
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '✅ ÉTAPE 5: Vérification de l enregistrement des résultats'
\echo '══════════════════════════════════════════════════════════════════'

-- Résultat principal
SELECT 
    '✅ Résultat du test:' as "═══════════════════════════════";

SELECT 
    tr.id as "ID Résultat",
    tr.student_id as "ID Élève",
    pt.title as "Test",
    tr.score_percentage as "Score (%)",
    tr.correct_answers || '/' || tr.total_questions as "Réponses",
    ROUND(tr.earned_points, 1) || '/' || ROUND(tr.total_points, 1) as "Points",
    CASE WHEN tr.passed THEN 'Oui ✅' ELSE 'Non ❌' END as "Réussi",
    tr.status as "Statut"
FROM test_results tr
INNER JOIN placement_tests pt ON tr.placement_test_id = pt.id
WHERE pt.grade_level = 'CE6' AND pt.subject = 'maths'
ORDER BY tr.created_at DESC
LIMIT 1;

-- Scores par objectif
SELECT 
    '📊 Scores par objectif:' as "═══════════════════════════════";

SELECT 
    o.objective_number as "N°",
    o.title as "Titre de l'objectif",
    orr.score_percentage as "Score (%)",
    orr.questions_correct || '/' || orr.questions_attempted as "Correct",
    CASE WHEN orr.passed THEN '✅' ELSE '❌' END as "Réussi"
FROM test_results tr
INNER JOIN placement_tests pt ON tr.placement_test_id = pt.id
INNER JOIN objective_results orr ON orr.test_result_id = tr.id
INNER JOIN objectives o ON orr.objective_id = o.id
WHERE pt.grade_level = 'CE6' AND pt.subject = 'maths'
  AND tr.id = (
      SELECT id FROM test_results
      WHERE placement_test_id IN (
          SELECT id FROM placement_tests 
          WHERE grade_level = 'CE6' AND subject = 'maths'
      )
      ORDER BY created_at DESC
      LIMIT 1
  )
ORDER BY o.objective_number;

-- =====================================================
-- ÉTAPE 6: Vérification du parcours d'apprentissage
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '🎓 ÉTAPE 6: Vérification du parcours d apprentissage'
\echo '══════════════════════════════════════════════════════════════════'

-- Vérifier si un parcours existe
SELECT 
    CASE 
        WHEN COUNT(*) > 0 THEN '✅ Parcours d''apprentissage trouvé'
        ELSE '⚠️  Aucun parcours trouvé (sera créé par le service AI)'
    END as "═══════════════════════════════"
FROM learning_paths
WHERE subject = 'maths';

SELECT 
    lp.id as "ID",
    lp.student_id as "Élève",
    lp.subject as "Matière",
    lp.target_level as "Niveau cible",
    lp.status as "Statut",
    lp.progress_percentage as "Progression (%)"
FROM learning_paths lp
WHERE lp.subject = 'maths'
ORDER BY lp.created_at DESC
LIMIT 5;

-- =====================================================
-- RÉSUMÉ FINAL
-- =====================================================
\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '📊 RÉSUMÉ DES VÉRIFICATIONS'
\echo '══════════════════════════════════════════════════════════════════'

SELECT 
    '✅ Vérifications complétées' as "Résumé";

-- Compter les tests CE6
WITH ce6_stats AS (
    SELECT COUNT(*) as test_count FROM placement_tests WHERE grade_level = 'CE6'
),
questions_stats AS (
    SELECT COUNT(DISTINCT q.id) as question_count
    FROM questions q
    INNER JOIN objectives o ON q.objective_id = o.id
    INNER JOIN placement_tests pt ON o.placement_test_id = pt.id
    WHERE pt.grade_level = 'CE6' AND pt.subject = 'maths'
),
results_stats AS (
    SELECT COUNT(*) as result_count FROM test_results
    WHERE placement_test_id IN (
        SELECT id FROM placement_tests WHERE grade_level = 'CE6' AND subject = 'maths'
    )
)
SELECT 
    ce6_stats.test_count as "Tests CE6",
    questions_stats.question_count as "Questions Maths CE6",
    results_stats.result_count as "Tests passés"
FROM ce6_stats, questions_stats, results_stats;

\echo ''
\echo '══════════════════════════════════════════════════════════════════'
\echo '🎉 VÉRIFICATION TERMINÉE'
\echo '══════════════════════════════════════════════════════════════════'

