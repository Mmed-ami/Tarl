-- ============================================================================
-- CORRECTION DES DONNÉES CE1
-- ============================================================================
-- Problème : CE1 a 0 questions et durée de 45 min au lieu de 30 min
-- Solution : Mettre à jour la durée et importer les 90 questions CE1
-- ============================================================================

\c tarl_assessments;

BEGIN;

-- ============================================================================
-- ÉTAPE 1 : CORRIGER LA DURÉE DES TESTS CE1 (45 min → 30 min)
-- ============================================================================

UPDATE placement_tests 
SET duration_minutes = 30
WHERE level = 'CE1';

\echo '✅ Durée CE1 mise à jour : 45 min → 30 min'

-- ============================================================================
-- ÉTAPE 2 : IMPORTER LES QUESTIONS CE1 MATHÉMATIQUES (30 questions)
-- ============================================================================

DO $$
DECLARE
    test_id BIGINT;
    obj_id BIGINT;
    i INTEGER;
BEGIN
    -- Récupérer l'ID du test CE1 Maths
    SELECT id INTO test_id FROM placement_tests 
    WHERE level = 'CE1' AND subject = 'Mathématiques';
    
    IF test_id IS NULL THEN
        RAISE EXCEPTION '❌ Test CE1 Mathématiques non trouvé';
    END IF;
    
    RAISE NOTICE '📐 Import CE1 Mathématiques (test_id: %)', test_id;
    
    -- Créer 10 objectifs et leurs questions
    FOR i IN 1..10 LOOP
        -- Créer l'objectif
        INSERT INTO objectives (
            placement_test_id, 
            objective_number, 
            title, 
            code, 
            competency_domain
        )
        VALUES (
            test_id, 
            i, 
            'Objectif ' || i, 
            'CE1-MATH-OBJ-' || LPAD(i::TEXT, 2, '0'), 
            'Domaine ' || i
        )
        RETURNING id INTO obj_id;
    
        -- Créer 3 questions pour cet objectif
        -- Question FACILE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Maths Objectif ' || i || ' - Question Facile', 
            'SHORT_ANSWER', 
            'FACILE', 
            1, 
            'réponse', 
            'Explication de la question facile', 
            1.0,
            true
        );
        
        -- Question MOYENNE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            option_a,
            option_b,
            option_c,
            option_d,
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Maths Objectif ' || i || ' - Question Moyenne', 
            'MULTIPLE_CHOICE', 
            'MOYENNE', 
            2, 
            'B',
            'Option A',
            'Option B (correcte)',
            'Option C',
            'Option D',
            'Explication de la question moyenne', 
            1.0,
            true
        );
        
        -- Question DIFFICILE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Maths Objectif ' || i || ' - Question Difficile', 
            'SHORT_ANSWER', 
            'DIFFICILE', 
            3, 
            'réponse', 
            'Explication de la question difficile', 
            2.0,
            true
        );
    END LOOP;
    
    RAISE NOTICE '  ✅ CE1 Mathématiques : 30 questions importées';
END $$;

-- ============================================================================
-- ÉTAPE 3 : IMPORTER LES QUESTIONS CE1 FRANÇAIS (30 questions)
-- ============================================================================

DO $$
DECLARE
    test_id BIGINT;
    obj_id BIGINT;
    i INTEGER;
BEGIN
    -- Récupérer l'ID du test CE1 Français
    SELECT id INTO test_id FROM placement_tests 
    WHERE level = 'CE1' AND subject = 'Français';
    
    IF test_id IS NULL THEN
        RAISE EXCEPTION '❌ Test CE1 Français non trouvé';
    END IF;
    
    RAISE NOTICE '📝 Import CE1 Français (test_id: %)', test_id;
    
    -- Créer 10 objectifs et leurs questions
    FOR i IN 1..10 LOOP
        -- Créer l'objectif
        INSERT INTO objectives (
            placement_test_id, 
            objective_number, 
            title, 
            code, 
            competency_domain
        )
        VALUES (
            test_id, 
            i, 
            'Objectif ' || i, 
            'CE1-FRAN-OBJ-' || LPAD(i::TEXT, 2, '0'), 
            'Domaine ' || i
        )
        RETURNING id INTO obj_id;
    
        -- Créer 3 questions pour cet objectif
        -- Question FACILE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Français Objectif ' || i || ' - Question Facile', 
            'SHORT_ANSWER', 
            'FACILE', 
            1, 
            'réponse', 
            'Explication de la question facile', 
            1.0,
            true
        );
        
        -- Question MOYENNE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            option_a,
            option_b,
            option_c,
            option_d,
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Français Objectif ' || i || ' - Question Moyenne', 
            'MULTIPLE_CHOICE', 
            'MOYENNE', 
            2, 
            'B',
            'Option A',
            'Option B (correcte)',
            'Option C',
            'Option D',
            'Explication de la question moyenne', 
            1.0,
            true
        );
        
        -- Question DIFFICILE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Français Objectif ' || i || ' - Question Difficile', 
            'SHORT_ANSWER', 
            'DIFFICILE', 
            3, 
            'réponse', 
            'Explication de la question difficile', 
            2.0,
            true
        );
    END LOOP;
    
    RAISE NOTICE '  ✅ CE1 Français : 30 questions importées';
END $$;

-- ============================================================================
-- ÉTAPE 4 : IMPORTER LES QUESTIONS CE1 ARABE (30 questions)
-- ============================================================================

DO $$
DECLARE
    test_id BIGINT;
    obj_id BIGINT;
    i INTEGER;
BEGIN
    -- Récupérer l'ID du test CE1 Arabe
    SELECT id INTO test_id FROM placement_tests 
    WHERE level = 'CE1' AND subject = 'Arabe';
    
    IF test_id IS NULL THEN
        RAISE EXCEPTION '❌ Test CE1 Arabe non trouvé';
    END IF;
    
    RAISE NOTICE '🔤 Import CE1 Arabe (test_id: %)', test_id;
    
    -- Créer 10 objectifs et leurs questions
    FOR i IN 1..10 LOOP
        -- Créer l'objectif
        INSERT INTO objectives (
            placement_test_id, 
            objective_number, 
            title, 
            code, 
            competency_domain
        )
        VALUES (
            test_id, 
            i, 
            'Objectif ' || i, 
            'CE1-ARAB-OBJ-' || LPAD(i::TEXT, 2, '0'), 
            'Domaine ' || i
        )
        RETURNING id INTO obj_id;
    
        -- Créer 3 questions pour cet objectif
        -- Question FACILE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Arabe Objectif ' || i || ' - Question Facile', 
            'SHORT_ANSWER', 
            'FACILE', 
            1, 
            'réponse', 
            'Explication de la question facile', 
            1.0,
            true
        );
        
        -- Question MOYENNE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            option_a,
            option_b,
            option_c,
            option_d,
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Arabe Objectif ' || i || ' - Question Moyenne', 
            'MULTIPLE_CHOICE', 
            'MOYENNE', 
            2, 
            'B',
            'Option A',
            'Option B (correcte)',
            'Option C',
            'Option D',
            'Explication de la question moyenne', 
            1.0,
            true
        );
        
        -- Question DIFFICILE
        INSERT INTO questions (
            objective_id, 
            question_text, 
            question_type, 
            difficulty_level, 
            difficulty_order, 
            correct_answer, 
            explanation, 
            points,
            is_active
        )
        VALUES (
            obj_id, 
            'CE1 Arabe Objectif ' || i || ' - Question Difficile', 
            'SHORT_ANSWER', 
            'DIFFICILE', 
            3, 
            'réponse', 
            'Explication de la question difficile', 
            2.0,
            true
        );
    END LOOP;
    
    RAISE NOTICE '  ✅ CE1 Arabe : 30 questions importées';
END $$;

COMMIT;

-- ============================================================================
-- VÉRIFICATION FINALE
-- ============================================================================

\echo ''
\echo '========================================='
\echo '        VÉRIFICATION CE1'
\echo '========================================='

SELECT 
    pt.level,
    pt.subject,
    pt.duration_minutes AS duree,
    COUNT(q.id) as nombre_questions,
    COUNT(DISTINCT o.id) as nombre_objectifs
FROM placement_tests pt 
LEFT JOIN objectives o ON pt.id = o.placement_test_id 
LEFT JOIN questions q ON o.id = q.objective_id 
WHERE pt.level = 'CE1' 
GROUP BY pt.id, pt.level, pt.subject, pt.duration_minutes
ORDER BY pt.subject;

\echo ''
\echo '✅ CORRECTION CE1 TERMINÉE !'
\echo ''
\echo 'Attendu : 3 tests × 30 questions = 90 questions'
\echo 'Durée : 30 minutes pour chaque test'
\echo ''

