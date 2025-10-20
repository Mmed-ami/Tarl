-- =====================================================
-- MISE À JOUR DES DURÉES RÉELLES DES TESTS TARL
-- =====================================================
-- Date : 17 Octobre 2025
-- Objectif : Ajuster les durées pour refléter des valeurs réalistes
-- Basé sur : 30 questions par test (10 objectifs × 3 questions)
-- Temps moyen par question : ~2 minutes (varie selon le niveau)
-- =====================================================
-- DURÉES STANDARDISÉES :
--   CE1 : 45 minutes (1min30 par question)
--   CE2 : 50 minutes (1min40 par question)
--   CE3 : 55 minutes (1min50 par question)
--   CE4 : 60 minutes (2min par question)
--   CE5 : 65 minutes (2min10 par question)
--   CE6 : 70 minutes (2min20 par question)
-- =====================================================

\c tarl_assessments;

BEGIN;

\echo ''
\echo '========================================='
\echo 'MISE À JOUR DES DURÉES RÉELLES - TESTS TARL'
\echo '========================================='
\echo ''
\echo 'Durées standardisées basées sur 30 questions par test :'
\echo '  CE1 : 45 minutes (1min30 par question)'
\echo '  CE2 : 50 minutes (1min40 par question)'
\echo '  CE3 : 55 minutes (1min50 par question)'
\echo '  CE4 : 60 minutes (2min par question)'
\echo '  CE5 : 65 minutes (2min10 par question)'
\echo '  CE6 : 70 minutes (2min20 par question)'
\echo ''
\echo '-----------------------------------------'
\echo ''

-- Afficher les durées actuelles
\echo 'Durées actuelles avant mise à jour :'
\echo ''
SELECT 
    level AS "Niveau",
    subject AS "Matière",
    duration_minutes AS "Durée actuelle (min)"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject;

\echo ''
\echo 'Application des nouvelles durées...'
\echo ''

-- CE1 : 45 minutes
UPDATE placement_tests
SET 
    duration_minutes = 45,
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE1'
  AND duration_minutes != 45;

\echo '✅ CE1 : Durée mise à jour à 45 minutes'

-- CE2 : 50 minutes
UPDATE placement_tests
SET 
    duration_minutes = 50,
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE2'
  AND duration_minutes != 50;

\echo '✅ CE2 : Durée mise à jour à 50 minutes'

-- CE3 : 55 minutes
UPDATE placement_tests
SET 
    duration_minutes = 55,
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE3'
  AND duration_minutes != 55;

\echo '✅ CE3 : Durée mise à jour à 55 minutes'

-- CE4 : 60 minutes
UPDATE placement_tests
SET 
    duration_minutes = 60,
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE4'
  AND duration_minutes != 60;

\echo '✅ CE4 : Durée mise à jour à 60 minutes'

-- CE5 : 65 minutes
UPDATE placement_tests
SET 
    duration_minutes = 65,
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE5'
  AND duration_minutes != 65;

\echo '✅ CE5 : Durée mise à jour à 65 minutes'

-- CE6 : 70 minutes
UPDATE placement_tests
SET 
    duration_minutes = 70,
    updated_at = CURRENT_TIMESTAMP
WHERE level = 'CE6'
  AND duration_minutes != 70;

\echo '✅ CE6 : Durée mise à jour à 70 minutes'

\echo ''
\echo 'Durées après mise à jour :'
\echo ''

-- Afficher les durées après mise à jour avec le nombre de questions
SELECT 
    level AS "Niveau",
    subject AS "Matière",
    duration_minutes AS "Durée (min)",
    ROUND(duration_minutes::DECIMAL / 30, 2) AS "Min/Question",
    '30' AS "Questions",
    updated_at AS "Mise à jour le"
FROM placement_tests
WHERE level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END,
    subject;

\echo ''
\echo '========================================='
\echo 'RÉCAPITULATIF DES NOUVELLES DURÉES'
\echo '========================================='
\echo ''
\echo '┌────────┬──────────┬────────────────────┐'
\echo '│ Niveau │ Durée    │ Temps par Question │'
\echo '├────────┼──────────┼────────────────────┤'
\echo '│ CE1    │ 45 min   │ 1min30             │'
\echo '│ CE2    │ 50 min   │ 1min40             │'
\echo '│ CE3    │ 55 min   │ 1min50             │'
\echo '│ CE4    │ 60 min   │ 2min00             │'
\echo '│ CE5    │ 65 min   │ 2min10             │'
\echo '│ CE6    │ 70 min   │ 2min20             │'
\echo '└────────┴──────────┴────────────────────┘'
\echo ''
\echo 'Tous les tests contiennent 30 questions'
\echo '(10 objectifs × 3 niveaux de difficulté)'
\echo ''

COMMIT;

\echo ''
\echo '✅ Mise à jour des durées réelles terminée avec succès !'
\echo ''

