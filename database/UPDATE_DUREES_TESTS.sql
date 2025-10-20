-- =====================================================
-- MISE À JOUR DES DURÉES DES TESTS TARL
-- =====================================================
-- Date : 17 Octobre 2025
-- Objectif : Ajuster les durées selon les nouvelles spécifications
--   - CE1, CE2, CE3, CE4 : 30 minutes
--   - CE5, CE6 : 40 minutes
-- =====================================================

\c tarl_assessments;

BEGIN;

\echo ''
\echo '========================================='
\echo 'MISE À JOUR DES DURÉES DES TESTS TARL'
\echo '========================================='
\echo ''

-- Afficher les durées actuelles
\echo 'Durées actuelles :'
\echo '-----------------'
SELECT 
    level AS "Niveau",
    subject AS "Matière",
    duration_minutes AS "Durée actuelle (min)"
FROM placement_tests
WHERE subject = 'maths' 
  AND level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;

\echo ''
\echo 'Application des nouvelles durées...'
\echo ''

-- Mettre à jour les durées pour CE1, CE2, CE3, CE4 à 30 minutes
UPDATE placement_tests
SET 
    duration_minutes = 30,
    updated_at = CURRENT_TIMESTAMP
WHERE subject = 'maths' 
  AND level IN ('CE1', 'CE2', 'CE3', 'CE4')
  AND duration_minutes != 30;

\echo '✅ CE1, CE2, CE3, CE4 : Durée mise à jour à 30 minutes'

-- Mettre à jour les durées pour CE5, CE6 à 40 minutes
UPDATE placement_tests
SET 
    duration_minutes = 40,
    updated_at = CURRENT_TIMESTAMP
WHERE subject = 'maths' 
  AND level IN ('CE5', 'CE6')
  AND duration_minutes != 40;

\echo '✅ CE5, CE6 : Durée mise à jour à 40 minutes'

\echo ''
\echo 'Durées après mise à jour :'
\echo '--------------------------'

-- Afficher les durées après mise à jour
SELECT 
    level AS "Niveau",
    subject AS "Matière",
    duration_minutes AS "Nouvelle durée (min)",
    updated_at AS "Mise à jour le"
FROM placement_tests
WHERE subject = 'maths' 
  AND level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;

\echo ''
\echo '========================================='
\echo 'RÉCAPITULATIF DES DURÉES'
\echo '========================================='
\echo ''
\echo 'Niveaux CE1 à CE4 : 30 minutes'
\echo 'Niveaux CE5 et CE6 : 40 minutes'
\echo ''

COMMIT;

\echo ''
\echo '✅ Mise à jour des durées terminée avec succès !'
\echo ''

