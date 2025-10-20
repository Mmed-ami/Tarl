-- ============================================
-- INSERT TESTS FOR ALL CE LEVELS AND SUBJECTS
-- Using correct table names matching Java entities
-- ============================================

-- Connect to the correct database
\c tarl_db;

-- ============================================
-- 1. INSERT PLACEMENT TESTS
-- ============================================

-- CE1 Tests (30 questions, 45 minutes)
INSERT INTO placement_tests (level, subject, test_name, description, is_active, duration_minutes, passing_score, created_at, updated_at)
VALUES 
('CE1', 'mathematiques', 'Test de Positionnement CE1 - Mathématiques', 'Test de positionnement en mathématiques pour le niveau CE1 - 30 questions', true, 45, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE1', 'francais', 'Test de Positionnement CE1 - Français', 'Test de positionnement en français pour le niveau CE1 - 30 questions', true, 45, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE1', 'arabe', 'Test de Positionnement CE1 - Arabe', 'Test de positionnement en arabe pour le niveau CE1 - 30 questions', true, 45, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;

-- CE2 Tests (30 questions, 50 minutes)
INSERT INTO placement_tests (level, subject, test_name, description, is_active, duration_minutes, passing_score, created_at, updated_at)
VALUES 
('CE2', 'mathematiques', 'Test de Positionnement CE2 - Mathématiques', 'Test de positionnement en mathématiques pour le niveau CE2 - 30 questions', true, 50, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE2', 'francais', 'Test de Positionnement CE2 - Français', 'Test de positionnement en français pour le niveau CE2 - 30 questions', true, 50, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE2', 'arabe', 'Test de Positionnement CE2 - Arabe', 'Test de positionnement en arabe pour le niveau CE2 - 30 questions', true, 50, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;

-- CE3 Tests (30 questions, 55 minutes)
INSERT INTO placement_tests (level, subject, test_name, description, is_active, duration_minutes, passing_score, created_at, updated_at)
VALUES 
('CE3', 'mathematiques', 'Test de Positionnement CE3 - Mathématiques', 'Test de positionnement en mathématiques pour le niveau CE3 - 30 questions', true, 55, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE3', 'francais', 'Test de Positionnement CE3 - Français', 'Test de positionnement en français pour le niveau CE3 - 30 questions', true, 55, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE3', 'arabe', 'Test de Positionnement CE3 - Arabe', 'Test de positionnement en arabe pour le niveau CE3 - 30 questions', true, 55, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;

-- CE4 Tests (30 questions, 60 minutes)
INSERT INTO placement_tests (level, subject, test_name, description, is_active, duration_minutes, passing_score, created_at, updated_at)
VALUES 
('CE4', 'mathematiques', 'Test de Positionnement CE4 - Mathématiques', 'Test de positionnement en mathématiques pour le niveau CE4 - 30 questions', true, 60, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE4', 'francais', 'Test de Positionnement CE4 - Français', 'Test de positionnement en français pour le niveau CE4 - 30 questions', true, 60, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE4', 'arabe', 'Test de Positionnement CE4 - Arabe', 'Test de positionnement en arabe pour le niveau CE4 - 30 questions', true, 60, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;

-- CE5 Tests (30 questions, 65 minutes)
INSERT INTO placement_tests (level, subject, test_name, description, is_active, duration_minutes, passing_score, created_at, updated_at)
VALUES 
('CE5', 'mathematiques', 'Test de Positionnement CE5 - Mathématiques', 'Test de positionnement en mathématiques pour le niveau CE5 - 30 questions', true, 65, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE5', 'francais', 'Test de Positionnement CE5 - Français', 'Test de positionnement en français pour le niveau CE5 - 30 questions', true, 65, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE5', 'arabe', 'Test de Positionnement CE5 - Arabe', 'Test de positionnement en arabe pour le niveau CE5 - 30 questions', true, 65, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;

-- CE6 Tests (30 questions, 70 minutes)
INSERT INTO placement_tests (level, subject, test_name, description, is_active, duration_minutes, passing_score, created_at, updated_at)
VALUES 
('CE6', 'mathematiques', 'Test de Positionnement CE6 - Mathématiques', 'Test de positionnement en mathématiques pour le niveau CE6 - 30 questions', true, 70, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE6', 'francais', 'Test de Positionnement CE6 - Français', 'Test de positionnement en français pour le niveau CE6 - 30 questions', true, 70, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
('CE6', 'arabe', 'Test de Positionnement CE6 - Arabe', 'Test de positionnement en arabe pour le niveau CE6 - 30 questions', true, 70, 60.0, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
ON CONFLICT DO NOTHING;

-- ============================================
-- 2. INSERT OBJECTIVES FOR CE6 MATHEMATICS
-- ============================================

DO $$
DECLARE
    test_id_ce6_math INTEGER;
    obj1_id INTEGER;
BEGIN
    -- Get the CE6 Mathematics test ID
    SELECT id INTO test_id_ce6_math FROM placement_tests WHERE level = 'CE6' AND subject = 'mathematiques';
    
    IF test_id_ce6_math IS NOT NULL THEN
        -- Insert Objective 1
        INSERT INTO objectives (placement_test_id, objective_number, title, title_ar, description, code, competency_domain, created_at, updated_at)
        VALUES (
            test_id_ce6_math,
            1,
            'Numération et Sens du Nombre',
            'العد والإحساس بالعدد',
            'Lire, écrire, comparer les nombres entiers et décimaux',
            'CE6-MATH-OBJ-01',
            'Numération',
            CURRENT_TIMESTAMP,
            CURRENT_TIMESTAMP
        )
        RETURNING id INTO obj1_id;
        
        -- Insert a sample question for this objective
        INSERT INTO questions (
            objective_id,
            question_text,
            question_text_ar,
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
            time_limit_seconds,
            is_active,
            created_at,
            updated_at
        ) VALUES (
            obj1_id,
            'Écris en chiffres le nombre suivant : quatre mille vingt-trois',
            'اكتب بالأرقام العدد التالي: أربعة آلاف وثلاثة وعشرون',
            'MULTIPLE_CHOICE',
            'FACILE',
            1,
            '4023',
            '4023',
            '4203',
            '4032',
            '4230',
            'Le nombre quatre mille vingt-trois s''écrit 4023',
            1.0,
            120,
            true,
            CURRENT_TIMESTAMP,
            CURRENT_TIMESTAMP
        );
        
        RAISE NOTICE 'CE6 Mathematics test created with ID: %', test_id_ce6_math;
    END IF;
END $$;

-- ============================================
-- VERIFICATION
-- ============================================

SELECT 
    '✓ Placement Tests' as "Type",
    COUNT(*) as "Count"
FROM placement_tests;

SELECT 
    '✓ Objectives' as "Type",
    COUNT(*) as "Count"
FROM objectives;

SELECT 
    '✓ Questions' as "Type",
    COUNT(*) as "Count"
FROM questions;

\echo ''
\echo '╔════════════════════════════════════════════╗'
\echo '║   Tests Created Successfully!              ║'
\echo '╚════════════════════════════════════════════╝'
\echo ''

