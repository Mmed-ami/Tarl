-- =====================================================
-- AFFICHER LES ÉLÈVES INSCRITS EN CE6
-- =====================================================

-- 1. Liste détaillée des élèves CE6
SELECT 
    s.id AS "ID Élève",
    s.first_name AS "Prénom",
    s.last_name AS "Nom",
    s.class_level AS "Niveau",
    u.email AS "Email",
    s.date_of_birth AS "Date de naissance",
    s.parent_name AS "Parent",
    s.parent_phone AS "Tél. Parent",
    s.parent_email AS "Email Parent",
    s.enrollment_date AS "Date d'inscription",
    s.status AS "Statut",
    s.school AS "École"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE6'
ORDER BY s.last_name, s.first_name;

-- 2. Total des élèves CE6
SELECT 
    COUNT(*) AS "Total élèves CE6"
FROM students
WHERE class_level = 'CE6';

-- 3. Statistiques détaillées par statut
SELECT 
    status AS "Statut",
    COUNT(*) AS "Nombre d'élèves"
FROM students
WHERE class_level = 'CE6'
GROUP BY status
ORDER BY status;

-- 4. Répartition par genre (si applicable)
SELECT 
    CASE 
        WHEN LOWER(first_name) LIKE '%a' OR LOWER(first_name) LIKE '%e' THEN 'Féminin (approx.)'
        ELSE 'Masculin (approx.)'
    END AS "Genre estimé",
    COUNT(*) AS "Nombre"
FROM students
WHERE class_level = 'CE6'
GROUP BY CASE 
    WHEN LOWER(first_name) LIKE '%a' OR LOWER(first_name) LIKE '%e' THEN 'Féminin (approx.)'
    ELSE 'Masculin (approx.)'
END;

-- 5. Informations de contact complètes
SELECT 
    s.first_name || ' ' || s.last_name AS "Élève",
    u.email AS "Email élève",
    s.parent_name AS "Nom parent",
    s.parent_phone AS "Téléphone",
    s.parent_email AS "Email parent"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE6'
AND s.status = 'ACTIVE'
ORDER BY s.last_name;

