-- ========================================
-- 🔍 DIAGNOSTIC: Questions CE1 manquantes
-- ========================================

-- 1️⃣ Vérifier si les tests CE1 existent
SELECT 
    id, 
    level, 
    subject, 
    test_name,
    is_active,
    (SELECT COUNT(*) FROM objectives WHERE placement_test_id = pt.id) as nb_objectifs,
    (SELECT COUNT(*) 
     FROM questions q 
     JOIN objectives o ON q.objective_id = o.id 
     WHERE o.placement_test_id = pt.id) as nb_questions
FROM placement_tests pt
WHERE level = 'CE1'
ORDER BY subject;

-- 2️⃣ Vérifier les objectifs CE1
SELECT 
    o.id,
    o.placement_test_id,
    pt.level,
    pt.subject,
    o.objective_number,
    o.title,
    (SELECT COUNT(*) FROM questions WHERE objective_id = o.id) as nb_questions
FROM objectives o
JOIN placement_tests pt ON o.placement_test_id = pt.id
WHERE pt.level = 'CE1'
ORDER BY pt.subject, o.objective_number;

-- 3️⃣ Vérifier les questions CE1
SELECT 
    pt.id as test_id,
    pt.level,
    pt.subject,
    o.objective_number,
    q.id as question_id,
    q.question_text,
    q.is_active
FROM questions q
JOIN objectives o ON q.objective_id = o.id
JOIN placement_tests pt ON o.placement_test_id = pt.id
WHERE pt.level = 'CE1'
ORDER BY pt.subject, o.objective_number, q.difficulty_order
LIMIT 20;

-- 4️⃣ Compter les questions par niveau pour tous les niveaux
SELECT 
    pt.level,
    pt.subject,
    pt.id as test_id,
    COUNT(DISTINCT o.id) as nb_objectifs,
    COUNT(q.id) as nb_questions,
    COUNT(CASE WHEN q.is_active = true THEN 1 END) as nb_questions_actives
FROM placement_tests pt
LEFT JOIN objectives o ON o.placement_test_id = pt.id
LEFT JOIN questions q ON q.objective_id = o.id
GROUP BY pt.level, pt.subject, pt.id
ORDER BY pt.level, pt.subject;

-- 5️⃣ Vérifier s'il y a des questions orphelines (sans objective ou avec objective invalide)
SELECT 
    q.id,
    q.question_text,
    q.objective_id,
    CASE 
        WHEN o.id IS NULL THEN '❌ Objectif inexistant'
        WHEN pt.id IS NULL THEN '❌ Test inexistant'
        ELSE '✅ OK'
    END as statut
FROM questions q
LEFT JOIN objectives o ON q.objective_id = o.id
LEFT JOIN placement_tests pt ON o.placement_test_id = pt.id
WHERE o.id IS NULL OR pt.id IS NULL
LIMIT 10;

-- 6️⃣ Afficher les IDs de tests pour chaque niveau (pour le mapping frontend)
SELECT 
    level,
    subject,
    id as test_id,
    test_name
FROM placement_tests
ORDER BY level, subject;

