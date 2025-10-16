-- =====================================================
-- 🧪 INSERTION DE DONNÉES DE TEST
-- =====================================================
-- Date: 2025-10-12
-- Description: Données fictives pour tester le système
-- =====================================================

-- =====================================================
-- SESSIONS DE TEST
-- =====================================================

-- Session 1 : Élève réussit et monte de niveau
INSERT INTO tarl_sessions (student_id, subject, starting_level, current_level, final_level, session_status, tests_completed, total_time_spent, session_start, session_end)
VALUES (1001, 'Mathématiques', 'CE3', 'CE4', 'CE4', 'completed', 2, 3600, CURRENT_TIMESTAMP - INTERVAL '2 hours', CURRENT_TIMESTAMP - INTERVAL '1 hour');

-- Session 2 : Élève échoue et descend de niveau
INSERT INTO tarl_sessions (student_id, subject, starting_level, current_level, final_level, session_status, tests_completed, total_time_spent, session_start, session_end)
VALUES (1002, 'Français', 'CE4', 'CE2', 'CE2', 'completed', 3, 5400, CURRENT_TIMESTAMP - INTERVAL '3 hours', CURRENT_TIMESTAMP - INTERVAL '30 minutes');

-- Session 3 : Élève en cours de test
INSERT INTO tarl_sessions (student_id, subject, starting_level, current_level, session_status, tests_completed, total_time_spent, session_start)
VALUES (1003, 'Arabe', 'CE5', 'CE5', 'active', 1, 900, CURRENT_TIMESTAMP - INTERVAL '15 minutes');

-- Session 4 : Test CE6 réussi
INSERT INTO tarl_sessions (student_id, subject, starting_level, current_level, final_level, session_status, tests_completed, total_time_spent, session_start, session_end)
VALUES (1004, 'Mathématiques', 'CE6', 'CE6', 'CE6', 'completed', 1, 1800, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP - INTERVAL '23 hours');

-- Session 5 : Test abandonné
INSERT INTO tarl_sessions (student_id, subject, starting_level, current_level, session_status, tests_completed, total_time_spent, session_start)
VALUES (1005, 'Français', 'CE3', 'CE3', 'abandoned', 0, 300, CURRENT_TIMESTAMP - INTERVAL '2 days');

-- =====================================================
-- RÉSULTATS DE TEST
-- =====================================================

-- Résultat 1 : CE3 Maths - Réussite (Session 1)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, objectives_results, level_recommendation, 
    parcours_recommendation, time_spent_seconds, passed, date_taken
) VALUES (
    1001,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Mathématiques'),
    85.00,
    10,
    9,
    1,
    '{"calcul": 1}'::jsonb,
    '{"objectif_1": 100, "objectif_2": 100, "objectif_3": 80, "objectif_4": 90, "objectif_5": 100, "objectif_6": 90, "objectif_7": 80, "objectif_8": 100, "objectif_9": 70, "objectif_10": 90}'::jsonb,
    'CE4',
    'Parcours 3',
    1800,
    TRUE,
    CURRENT_TIMESTAMP - INTERVAL '2 hours'
);

-- Résultat 2 : CE4 Maths - Réussite (Session 1)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, objectives_results, level_recommendation, 
    parcours_recommendation, time_spent_seconds, passed, date_taken
) VALUES (
    1001,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Mathématiques'),
    72.00,
    10,
    7,
    3,
    '{"fractions": 2, "périmètre": 1}'::jsonb,
    '{"objectif_1": 90, "objectif_2": 70, "objectif_3": 60, "objectif_4": 80, "objectif_5": 70, "objectif_6": 90, "objectif_7": 80, "objectif_8": 50, "objectif_9": 70, "objectif_10": 80}'::jsonb,
    'CE4',
    'Parcours 2',
    1800,
    TRUE,
    CURRENT_TIMESTAMP - INTERVAL '1 hour 30 minutes'
);

-- Résultat 3 : CE4 Français - Échec (Session 2)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, objectives_results, level_recommendation, 
    parcours_recommendation, time_spent_seconds, passed, date_taken
) VALUES (
    1002,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Français'),
    55.00,
    10,
    6,
    4,
    '{"conjugaison": 2, "orthographe": 2}'::jsonb,
    '{"objectif_1": 60, "objectif_2": 40, "objectif_3": 70, "objectif_4": 50, "objectif_5": 60, "objectif_6": 30, "objectif_7": 70, "objectif_8": 50, "objectif_9": 60, "objectif_10": 70}'::jsonb,
    'CE3',
    'Parcours 1',
    1800,
    FALSE,
    CURRENT_TIMESTAMP - INTERVAL '2 hours 30 minutes'
);

-- Résultat 4 : CE3 Français - Échec (Session 2)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, objectives_results, level_recommendation, 
    parcours_recommendation, time_spent_seconds, passed, date_taken
) VALUES (
    1002,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'),
    60.00,
    10,
    6,
    4,
    '{"verbe": 2, "sujet": 2}'::jsonb,
    '{"objectif_1": 50, "objectif_2": 60, "objectif_3": 70, "objectif_4": 60, "objectif_5": 50, "objectif_6": 70, "objectif_7": 60, "objectif_8": 60, "objectif_9": 50, "objectif_10": 70}'::jsonb,
    'CE2',
    'Parcours 1',
    1800,
    FALSE,
    CURRENT_TIMESTAMP - INTERVAL '1 hour 30 minutes'
);

-- Résultat 5 : CE2 Français - Réussite (Session 2)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, objectives_results, level_recommendation, 
    parcours_recommendation, time_spent_seconds, passed, date_taken
) VALUES (
    1002,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Français'),
    78.00,
    10,
    8,
    2,
    '{"voyelles": 1, "syllabes": 1}'::jsonb,
    '{"objectif_1": 90, "objectif_2": 80, "objectif_3": 70, "objectif_4": 80, "objectif_5": 90, "objectif_6": 60, "objectif_7": 80, "objectif_8": 70, "objectif_9": 90, "objectif_10": 80}'::jsonb,
    'CE2',
    'Parcours 2',
    1800,
    TRUE,
    CURRENT_TIMESTAMP - INTERVAL '45 minutes'
);

-- Résultat 6 : CE5 Arabe - En cours (Session 3)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, time_spent_seconds, passed, date_taken
) VALUES (
    1003,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Arabe'),
    0,
    10,
    0,
    0,
    '{}'::jsonb,
    900,
    FALSE,
    CURRENT_TIMESTAMP - INTERVAL '15 minutes'
);

-- Résultat 7 : CE6 Maths - Excellent (Session 4)
INSERT INTO tarl_results (
    student_id, assessment_id, score, total_questions, correct_answers, 
    errors_count, error_types, objectives_results, level_recommendation, 
    parcours_recommendation, time_spent_seconds, passed, date_taken
) VALUES (
    1004,
    (SELECT assessment_id FROM tarl_assessments WHERE level='CE6' AND subject='Mathématiques'),
    95.00,
    10,
    10,
    0,
    '{}'::jsonb,
    '{"objectif_1": 100, "objectif_2": 100, "objectif_3": 90, "objectif_4": 100, "objectif_5": 90, "objectif_6": 100, "objectif_7": 90, "objectif_8": 100, "objectif_9": 90, "objectif_10": 90}'::jsonb,
    'CE6',
    'Parcours 3',
    1800,
    TRUE,
    CURRENT_TIMESTAMP - INTERVAL '23 hours'
);

-- Résultats supplémentaires pour statistiques
INSERT INTO tarl_results (student_id, assessment_id, score, total_questions, correct_answers, errors_count, error_types, passed, date_taken) VALUES
(1006, (SELECT assessment_id FROM tarl_assessments WHERE level='CE1' AND subject='Mathématiques'), 65.00, 10, 7, 3, '{"comptage": 2, "addition": 1}'::jsonb, FALSE, CURRENT_TIMESTAMP - INTERVAL '3 days'),
(1007, (SELECT assessment_id FROM tarl_assessments WHERE level='CE2' AND subject='Mathématiques'), 88.00, 10, 9, 1, '{"soustraction": 1}'::jsonb, TRUE, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(1008, (SELECT assessment_id FROM tarl_assessments WHERE level='CE3' AND subject='Français'), 92.00, 10, 9, 1, '{"conjugaison": 1}'::jsonb, TRUE, CURRENT_TIMESTAMP - INTERVAL '1 day'),
(1009, (SELECT assessment_id FROM tarl_assessments WHERE level='CE4' AND subject='Arabe'), 45.00, 10, 5, 5, '{"قراءة": 3, "نحو": 2}'::jsonb, FALSE, CURRENT_TIMESTAMP - INTERVAL '4 hours'),
(1010, (SELECT assessment_id FROM tarl_assessments WHERE level='CE5' AND subject='Mathématiques'), 78.00, 10, 8, 2, '{"décimaux": 1, "pourcentages": 1}'::jsonb, TRUE, CURRENT_TIMESTAMP - INTERVAL '6 hours');

-- =====================================================
-- NIVEAUX VALIDÉS
-- =====================================================

-- Élève 1001 : Niveau CE4 validé en Mathématiques
INSERT INTO tarl_student_levels (student_id, subject, validated_level, level_display_name, session_id, is_current, validation_date)
VALUES (1001, 'Mathématiques', 'CE4', 'Cours Élémentaire 4', 1, TRUE, CURRENT_TIMESTAMP - INTERVAL '1 hour');

-- Élève 1002 : Niveau CE2 validé en Français
INSERT INTO tarl_student_levels (student_id, subject, validated_level, level_display_name, session_id, is_current, validation_date)
VALUES (1002, 'Français', 'CE2', 'Cours Élémentaire 2', 2, TRUE, CURRENT_TIMESTAMP - INTERVAL '30 minutes');

-- Élève 1004 : Niveau CE6 validé en Mathématiques
INSERT INTO tarl_student_levels (student_id, subject, validated_level, level_display_name, session_id, is_current, validation_date)
VALUES (1004, 'Mathématiques', 'CE6', 'Cours Élémentaire 6', 4, TRUE, CURRENT_TIMESTAMP - INTERVAL '23 hours');

-- Autres niveaux validés
INSERT INTO tarl_student_levels (student_id, subject, validated_level, is_current, validation_date) VALUES
(1007, 'Mathématiques', 'CE2', TRUE, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(1008, 'Français', 'CE3', TRUE, CURRENT_TIMESTAMP - INTERVAL '1 day'),
(1010, 'Mathématiques', 'CE5', TRUE, CURRENT_TIMESTAMP - INTERVAL '6 hours');

-- =====================================================
-- VÉRIFICATION
-- =====================================================

SELECT '✅ Données de test insérées avec succès!' as status;

SELECT '📊 Résumé des données de test:' as info;
SELECT COUNT(*) || ' sessions créées' FROM tarl_sessions;
SELECT COUNT(*) || ' résultats enregistrés' FROM tarl_results;
SELECT COUNT(*) || ' niveaux validés' FROM tarl_student_levels;

SELECT '🎯 Distribution des résultats:' as info;
SELECT 
    CASE WHEN passed THEN 'Réussis' ELSE 'Échoués' END as statut,
    COUNT(*) as nombre
FROM tarl_results
GROUP BY passed;

SELECT '📈 Niveaux validés par élève:' as info;
SELECT student_id, subject, validated_level
FROM tarl_student_levels
WHERE is_current = TRUE
ORDER BY student_id;

