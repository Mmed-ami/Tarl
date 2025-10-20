-- ============================================================================
-- NETTOYAGE DES OBJECTIFS CE1 MATHÉMATIQUES
-- ============================================================================
-- Problème : Les objectifs de Français et Arabe sont assignés au test Maths
-- Solution : Supprimer les objectifs incorrects (ils seront recréés correctement)
-- ============================================================================

\c tarl_assessments;

BEGIN;

-- Supprimer les objectifs avec codes FR et AR du test Mathématiques (test_id=1)
DELETE FROM objectives 
WHERE placement_test_id = 1 
AND (code LIKE 'CE1-FR-%' OR code LIKE 'CE1-AR-%');

\echo '✅ Objectifs incorrects supprimés du test CE1 Mathématiques'

COMMIT;

-- Vérification
SELECT 
    pt.level,
    pt.subject,
    COUNT(o.id) as nombre_objectifs,
    COUNT(q.id) as nombre_questions
FROM placement_tests pt 
LEFT JOIN objectives o ON pt.id = o.placement_test_id 
LEFT JOIN questions q ON o.id = q.objective_id 
WHERE pt.level = 'CE1' 
GROUP BY pt.id, pt.level, pt.subject
ORDER BY pt.subject;

\echo ''
\echo '✅ NETTOYAGE TERMINÉ !'
\echo ''

