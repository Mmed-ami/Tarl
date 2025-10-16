-- =====================================================
-- CRÉER UNE VUE POUR PROFESSEURS ET LEURS CLASSES
-- =====================================================

\echo ''
\echo '========================================='
\echo '   CRÉATION VUE PROFESSEURS-CLASSES'
\echo '========================================='
\echo ''

-- Créer une vue qui montre les classes de chaque professeur selon son niveau
CREATE OR REPLACE VIEW teacher_classes AS
SELECT 
    t.id AS teacher_id,
    t.first_name || ' ' || t.last_name AS teacher_name,
    u.email AS teacher_email,
    t.subject,
    t.grade_level,
    c.id AS class_id,
    c.class_name,
    c.group_number,
    c.current_students,
    c.max_students,
    c.status AS class_status
FROM teachers t
JOIN users u ON t.user_id = u.id
LEFT JOIN classes c ON c.level = t.grade_level
WHERE t.status = 'ACTIVE' AND t.grade_level IS NOT NULL
ORDER BY t.grade_level, t.subject, c.class_name;

\echo '✅ Vue créée !'
\echo ''

-- Afficher tous les professeurs de maths avec leurs classes
\echo '========================================='
\echo '   PROFESSEURS DE MATHS ET LEURS CLASSES'
\echo '========================================='
\echo ''

SELECT 
    teacher_name AS "Professeur",
    grade_level AS "Niveau",
    subject AS "Matière",
    STRING_AGG(class_name, ', ' ORDER BY class_name) AS "Classes assignées",
    COUNT(class_id) AS "Nb classes",
    SUM(current_students) AS "Total élèves"
FROM teacher_classes
WHERE subject LIKE 'Math%'
GROUP BY teacher_id, teacher_name, grade_level, subject
ORDER BY grade_level;

\echo ''
\echo '========================================='
\echo ''

-- Focus sur CE6 - Salima Bougar
\echo '🎯 DÉTAIL CE6 - SALIMA BOUGAR (MATHS) :'
\echo ''

SELECT 
    class_name AS "Classe",
    group_number AS "Groupe", 
    current_students AS "Nb élèves",
    max_students AS "Capacité"
FROM teacher_classes
WHERE teacher_name = 'Salima Bougar' AND grade_level = 'CE6'
ORDER BY group_number;

\echo ''
\echo '========================================='
\echo '✅ VUE CRÉÉE ET DONNÉES AFFICHÉES !'
\echo '========================================='
\echo ''

