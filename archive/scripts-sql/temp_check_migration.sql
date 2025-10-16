-- Vérifier les données migrées
SELECT 'users_new' as table_name, COUNT(*) as count FROM users_new
UNION ALL
SELECT 'students' as table_name, COUNT(*) as count FROM students
UNION ALL
SELECT 'teachers' as table_name, COUNT(*) as count FROM teachers;

-- Voir quelques étudiants
SELECT 'STUDENTS:' as info;
SELECT s.id, u.email, s.first_name, s.last_name, s.class_level, s.school 
FROM students s 
JOIN users_new u ON s.user_id = u.id 
LIMIT 5;

-- Voir quelques enseignants
SELECT 'TEACHERS:' as info;
SELECT t.id, u.email, t.first_name, t.last_name, t.subject, t.school 
FROM teachers t 
JOIN users_new u ON t.user_id = u.id 
LIMIT 5;

