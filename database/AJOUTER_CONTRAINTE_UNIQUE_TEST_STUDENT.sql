-- ============================================================================
-- CONTRAINTE UNIQUE : Empêcher un élève de passer 2 fois le même test
-- ============================================================================

\c tarl_assessments

\echo '======================================================================'
\echo '🔒 AJOUT CONTRAINTE UNIQUE (test_id, student_id)'
\echo '======================================================================'

-- Vérifier s'il y a des doublons existants
\echo ''
\echo '🔍 Vérification des doublons existants...'

SELECT 
    test_id, 
    student_id, 
    COUNT(*) as nb_tests
FROM test_results
GROUP BY test_id, student_id
HAVING COUNT(*) > 1;

-- Si des doublons existent, les afficher
DO $$
DECLARE
    v_doublon_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO v_doublon_count
    FROM (
        SELECT test_id, student_id, COUNT(*) as nb
        FROM test_results
        GROUP BY test_id, student_id
        HAVING COUNT(*) > 1
    ) doublons;
    
    IF v_doublon_count > 0 THEN
        RAISE NOTICE '⚠️  % doublons détectés', v_doublon_count;
        RAISE NOTICE '⚠️  Nettoyage requis avant d''ajouter la contrainte';
    ELSE
        RAISE NOTICE '✅ Aucun doublon détecté';
    END IF;
END $$;

-- Ajouter la contrainte UNIQUE
\echo ''
\echo '🔒 Ajout de la contrainte unique...'

ALTER TABLE test_results 
ADD CONSTRAINT uk_test_student UNIQUE (test_id, student_id);

\echo '✅ Contrainte uk_test_student ajoutée'

-- Vérifier la contrainte
\echo ''
\echo '🔍 Vérification de la contrainte...'

SELECT 
    conname as constraint_name,
    pg_get_constraintdef(oid) as constraint_definition
FROM pg_constraint
WHERE conname = 'uk_test_student';

\echo ''
\echo '======================================================================'
\echo '✅ CONTRAINTE AJOUTÉE AVEC SUCCÈS'
\echo '======================================================================'
\echo ''
\echo 'Protection activée:'
\echo '  - Un élève ne peut passer qu''une seule fois chaque test'
\echo '  - Tentative de dupliquer = ERREUR BD (impossible)'
\echo '  - Protection au niveau le plus bas (BD)'
\echo ''
\echo 'Test de la contrainte:'
\echo '  1. Essayer d''insérer un doublon:'
\echo '     INSERT INTO test_results (test_id, student_id, ...) VALUES (6, 979, ...);'
\echo '     → Devrait échouer avec "duplicate key value violates constraint"'
\echo ''

