-- =====================================================
-- VUE POUR PROFESSEURS : VOIR LEURS ÉLÈVES PAR CLASSE
-- =====================================================

\echo ''
\echo '========================================='
\echo '   CRÉATION VUE PROFESSEURS-ÉLÈVES'
\echo '========================================='
\echo ''

-- Vue qui montre pour chaque professeur ses classes et ses élèves
CREATE OR REPLACE VIEW teacher_students_view AS
SELECT 
    -- Info professeur
    t.id AS teacher_id,
    t.first_name || ' ' || t.last_name AS teacher_name,
    t.subject AS teacher_subject,
    t.grade_level AS teacher_level,
    u_teacher.email AS teacher_email,
    
    -- Info classe
    c.id AS class_id,
    c.class_name,
    c.group_number,
    c.current_students AS class_size,
    
    -- Info élève
    s.id AS student_id,
    s.first_name AS student_first_name,
    s.last_name AS student_last_name,
    s.assigned_class,
    u_student.email AS student_email,
    s.date_of_birth AS student_birth_date,
    s.parent_name,
    s.parent_phone,
    s.parent_email
    
FROM teachers t
JOIN users u_teacher ON t.user_id = u_teacher.id
JOIN classes c ON c.level = t.grade_level
JOIN class_students cs ON cs.class_id = c.id AND cs.status = 'ENROLLED'
JOIN students s ON s.id = cs.student_id
JOIN users u_student ON s.user_id = u_student.id

WHERE t.grade_level IS NOT NULL
  AND t.status = 'ACTIVE'
  AND s.status = 'ACTIVE'

ORDER BY t.grade_level, c.group_number, s.last_name, s.first_name;

\echo '✅ Vue créée !'
\echo ''

-- =====================================================
-- EXEMPLE : SALIMA BOUGAR (MATHS CE6)
-- =====================================================

\echo '========================================='
\echo '   EXEMPLE : SALIMA BOUGAR (MATHS CE6)'
\echo '========================================='
\echo ''

-- Voir toutes les classes de Salima Bougar
\echo '📚 Classes de Salima Bougar :'
\echo ''

SELECT 
    class_name AS "Classe",
    COUNT(student_id) AS "Nombre élèves"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
GROUP BY class_name
ORDER BY class_name;

\echo ''
\echo '========================================='
\echo ''

-- Liste des élèves de la classe 6AEP1
\echo '👥 Élèves de 6AEP1 pour Salima Bougar :'
\echo ''

SELECT 
    ROW_NUMBER() OVER (ORDER BY student_last_name, student_first_name) AS "N°",
    student_first_name || ' ' || student_last_name AS "Nom complet",
    student_email AS "Email",
    parent_name AS "Parent",
    parent_phone AS "Tél. Parent"
FROM teacher_students_view
WHERE teacher_email = 'salima.bougar@tarl.ma'
  AND class_name = '6AEP1'
ORDER BY student_last_name, student_first_name
LIMIT 10;

\echo ''
\echo '(Affichage des 10 premiers élèves)'
\echo ''

-- =====================================================
-- STATISTIQUES PAR PROFESSEUR CE6
-- =====================================================

\echo '========================================='
\echo '   STATISTIQUES PROFESSEURS CE6'
\echo '========================================='
\echo ''

SELECT 
    teacher_name AS "Professeur",
    teacher_subject AS "Matière",
    COUNT(DISTINCT class_id) AS "Nb classes",
    COUNT(DISTINCT student_id) AS "Total élèves"
FROM teacher_students_view
WHERE teacher_level = 'CE6'
GROUP BY teacher_id, teacher_name, teacher_subject
ORDER BY teacher_subject;

\echo ''
\echo '========================================='
\echo '✅ VUE CRÉÉE ET TESTÉE !'
\echo '========================================='
\echo ''

