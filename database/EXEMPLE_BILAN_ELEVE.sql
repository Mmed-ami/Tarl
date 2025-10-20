-- ============================================================================
-- EXEMPLE : Comment le bilan est stocké pour chaque élève
-- ============================================================================
-- Élève : D199090370@tarl.ma (ID: 1208, CE6)
-- ============================================================================

\c tarl_assessments;

-- ============================================================================
-- SCÉNARIO : L'élève 1208 passe le test CE6 Mathématiques
-- ============================================================================

DO $$
DECLARE
    v_session_id BIGINT;
    v_bilan_id BIGINT;
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  EXEMPLE : Enregistrement du bilan pour un élève            ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    RAISE NOTICE '👤 Élève : D199090370@tarl.ma (ID: 1208)';
    RAISE NOTICE '📐 Test : CE6 Mathématiques';
    RAISE NOTICE '';
    
    -- ÉTAPE 1 : Élève commence le test
    INSERT INTO test_sessions (student_id, test_id, subject, level, session_status)
    VALUES (1208, 6, 'maths', 'CE6', 'in_progress')
    RETURNING id INTO v_session_id;
    
    RAISE NOTICE '✅ Session créée : ID %', v_session_id;
    
    -- ÉTAPE 2 : Élève répond aux questions (simulation de 30 réponses)
    -- Simulons 22 bonnes réponses sur 30
    
    -- 10 questions faciles (9 correctes)
    INSERT INTO student_answers (session_id, question_id, student_id, student_answer, is_correct, time_spent_seconds)
    SELECT v_session_id, q.id, 1208, 'reponse_' || q.id, (random() < 0.9), 60 + (random() * 30)::INTEGER
    FROM questions q
    INNER JOIN objectives o ON q.objective_id = o.id
    INNER JOIN placement_tests pt ON o.placement_test_id = pt.id
    WHERE pt.id = 6 AND q.difficulty_level = 'FACILE'
    LIMIT 10;
    
    -- 10 questions moyennes (7 correctes)
    INSERT INTO student_answers (session_id, question_id, student_id, student_answer, is_correct, time_spent_seconds)
    SELECT v_session_id, q.id, 1208, 'reponse_' || q.id, (random() < 0.7), 80 + (random() * 40)::INTEGER
    FROM questions q
    INNER JOIN objectives o ON q.objective_id = o.id
    INNER JOIN placement_tests pt ON o.placement_test_id = pt.id
    WHERE pt.id = 6 AND q.difficulty_level = 'MOYENNE'
    LIMIT 10;
    
    -- 10 questions difficiles (6 correctes)
    INSERT INTO student_answers (session_id, question_id, student_id, student_answer, is_correct, time_spent_seconds)
    SELECT v_session_id, q.id, 1208, 'reponse_' || q.id, (random() < 0.6), 100 + (random() * 60)::INTEGER
    FROM questions q
    INNER JOIN objectives o ON q.objective_id = o.id
    INNER JOIN placement_tests pt ON o.placement_test_id = pt.id
    WHERE pt.id = 6 AND q.difficulty_level = 'DIFFICILE'
    LIMIT 10;
    
    RAISE NOTICE '✅ 30 réponses enregistrées dans student_answers';
    
    -- ÉTAPE 3 : Calculer le temps total
    UPDATE test_sessions 
    SET 
        session_status = 'completed',
        completed_at = CURRENT_TIMESTAMP,
        total_time_seconds = (SELECT SUM(time_spent_seconds) FROM student_answers WHERE session_id = v_session_id)
    WHERE id = v_session_id;
    
    RAISE NOTICE '✅ Session marquée comme terminée';
    
    -- ÉTAPE 4 : Générer le bilan automatiquement
    SELECT generer_bilan_results(v_session_id) INTO v_bilan_id;
    
    RAISE NOTICE '✅ Bilan généré : ID %', v_bilan_id;
    RAISE NOTICE '';
    
END $$;

-- ============================================================================
-- AFFICHER LE BILAN DE L'ÉLÈVE
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📊 BILAN DE L''ÉLÈVE 1208 (D199090370@tarl.ma)'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    id AS "ID Bilan",
    student_id AS "ID Élève",
    level AS "Niveau",
    subject AS "Matière",
    nombre_reponses_correctes AS "Correctes",
    nombre_total_questions AS "Total",
    ROUND(pourcentage_reussite, 2) AS "Score %",
    nombre_erreurs AS "Erreurs",
    ROUND(score_facile, 1) AS "Score Facile",
    ROUND(score_moyenne, 1) AS "Score Moyenne",
    ROUND(score_difficile, 1) AS "Score Difficile",
    temps_total_secondes AS "Temps (sec)",
    ROUND(temps_total_secondes::NUMERIC / 60, 1) AS "Temps (min)"
FROM bilan_results
WHERE student_id = 1208
ORDER BY date_test DESC;

-- Détail des erreurs
\echo ''
\echo '❌ DÉTAIL DES ERREURS (JSON)'
\echo ''

SELECT 
    id,
    jsonb_pretty(questions_avec_erreurs) AS "Questions avec erreurs"
FROM bilan_results
WHERE student_id = 1208
LIMIT 1;

\echo ''
\echo '╔══════════════════════════════════════════════════════════════╗'
\echo '║  ✅ BILAN STOCKÉ AVEC SUCCÈS                                 ║'
\echo '║                                                              ║'
\echo '║  Chaque fois qu''un élève passe un test :                   ║'
\echo '║  → 1 nouvelle ligne dans bilan_results                      ║'
\echo '║  → Toutes les infos demandées enregistrées                  ║'
\echo '╚══════════════════════════════════════════════════════════════╝'
\echo ''

