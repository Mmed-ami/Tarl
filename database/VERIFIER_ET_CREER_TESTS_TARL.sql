-- ============================================
-- Script de vérification et création de tests TARL
-- ============================================

USE tarl_db;

-- 1. Vérifier les tests existants
SELECT '=== TESTS EXISTANTS ===' AS '';
SELECT 
    id,
    name,
    grade_level,
    subject,
    active,
    duration,
    max_duration,
    created_at
FROM placement_tests
ORDER BY grade_level, subject;

-- 2. Compter les tests par niveau et matière
SELECT '=== NOMBRE DE TESTS PAR NIVEAU/MATIERE ===' AS '';
SELECT 
    grade_level,
    subject,
    COUNT(*) as nombre_tests,
    SUM(CASE WHEN active = 1 THEN 1 ELSE 0 END) as tests_actifs
FROM placement_tests
GROUP BY grade_level, subject
ORDER BY grade_level, subject;

-- 3. Vérifier les questions par test
SELECT '=== QUESTIONS PAR TEST ===' AS '';
SELECT 
    pt.id as test_id,
    pt.name as test_name,
    pt.grade_level,
    pt.subject,
    COUNT(DISTINCT o.id) as nombre_objectifs,
    COUNT(q.id) as nombre_questions
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id
WHERE pt.active = 1
GROUP BY pt.id, pt.name, pt.grade_level, pt.subject
ORDER BY pt.grade_level, pt.subject;

-- 4. Si aucun test CE6 Maths n'existe, en créer un
INSERT INTO placement_tests (name, grade_level, subject, active, duration, max_duration, description, created_at, updated_at)
SELECT 
    'Test TARL CE6 - Mathématiques',
    'CE6',
    'maths',
    1,
    30,
    45,
    'Test de positionnement en mathématiques pour le niveau CE6',
    NOW(),
    NOW()
WHERE NOT EXISTS (
    SELECT 1 FROM placement_tests 
    WHERE grade_level = 'CE6' AND subject = 'maths'
);

-- 5. Si aucun test CE6 Français n'existe, en créer un
INSERT INTO placement_tests (name, grade_level, subject, active, duration, max_duration, description, created_at, updated_at)
SELECT 
    'Test TARL CE6 - Français',
    'CE6',
    'francais',
    1,
    30,
    45,
    'Test de positionnement en français pour le niveau CE6',
    NOW(),
    NOW()
WHERE NOT EXISTS (
    SELECT 1 FROM placement_tests 
    WHERE grade_level = 'CE6' AND subject = 'francais'
);

-- 6. Si aucun test CE6 Arabe n'existe, en créer un
INSERT INTO placement_tests (name, grade_level, subject, active, duration, max_duration, description, created_at, updated_at)
SELECT 
    'Test TARL CE6 - Arabe',
    'CE6',
    'arabe',
    1,
    30,
    45,
    'Test de positionnement en arabe pour le niveau CE6',
    NOW(),
    NOW()
WHERE NOT EXISTS (
    SELECT 1 FROM placement_tests 
    WHERE grade_level = 'CE6' AND subject = 'arabe'
);

-- 7. Créer des tests pour tous les niveaux CE1-CE6 en Maths
INSERT INTO placement_tests (name, grade_level, subject, active, duration, max_duration, description, created_at, updated_at)
SELECT 
    CONCAT('Test TARL ', level, ' - Mathématiques'),
    level,
    'maths',
    1,
    30,
    45,
    CONCAT('Test de positionnement en mathématiques pour le niveau ', level),
    NOW(),
    NOW()
FROM (
    SELECT 'CE1' as level UNION ALL
    SELECT 'CE2' UNION ALL
    SELECT 'CE3' UNION ALL
    SELECT 'CE4' UNION ALL
    SELECT 'CE5' UNION ALL
    SELECT 'CE6'
) levels
WHERE NOT EXISTS (
    SELECT 1 FROM placement_tests 
    WHERE grade_level = levels.level AND subject = 'maths'
);

-- 8. Créer des tests pour tous les niveaux CE1-CE6 en Français
INSERT INTO placement_tests (name, grade_level, subject, active, duration, max_duration, description, created_at, updated_at)
SELECT 
    CONCAT('Test TARL ', level, ' - Français'),
    level,
    'francais',
    1,
    30,
    45,
    CONCAT('Test de positionnement en français pour le niveau ', level),
    NOW(),
    NOW()
FROM (
    SELECT 'CE1' as level UNION ALL
    SELECT 'CE2' UNION ALL
    SELECT 'CE3' UNION ALL
    SELECT 'CE4' UNION ALL
    SELECT 'CE5' UNION ALL
    SELECT 'CE6'
) levels
WHERE NOT EXISTS (
    SELECT 1 FROM placement_tests 
    WHERE grade_level = levels.level AND subject = 'francais'
);

-- 9. Créer des tests pour tous les niveaux CE1-CE6 en Arabe
INSERT INTO placement_tests (name, grade_level, subject, active, duration, max_duration, description, created_at, updated_at)
SELECT 
    CONCAT('Test TARL ', level, ' - Arabe'),
    level,
    'arabe',
    1,
    30,
    45,
    CONCAT('Test de positionnement en arabe pour le niveau ', level),
    NOW(),
    NOW()
FROM (
    SELECT 'CE1' as level UNION ALL
    SELECT 'CE2' UNION ALL
    SELECT 'CE3' UNION ALL
    SELECT 'CE4' UNION ALL
    SELECT 'CE5' UNION ALL
    SELECT 'CE6'
) levels
WHERE NOT EXISTS (
    SELECT 1 FROM placement_tests 
    WHERE grade_level = levels.level AND subject = 'arabe'
);

-- 10. Vérifier les tests après création
SELECT '=== TESTS APRES CREATION ===' AS '';
SELECT 
    id,
    name,
    grade_level,
    subject,
    active,
    duration,
    max_duration
FROM placement_tests
ORDER BY 
    FIELD(grade_level, 'CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'),
    FIELD(subject, 'maths', 'francais', 'arabe');

-- 11. Résumé final
SELECT '=== RESUME FINAL ===' AS '';
SELECT 
    COUNT(*) as total_tests,
    SUM(CASE WHEN active = 1 THEN 1 ELSE 0 END) as tests_actifs,
    COUNT(DISTINCT grade_level) as niveaux,
    COUNT(DISTINCT subject) as matieres
FROM placement_tests;

