-- Associer les élèves aux classes en fonction de leur niveau et des données du PDF

-- Mapping: 1APG -> CE1, 2APG -> CE2, etc.
-- Les élèves seront distribués dans les classes selon l'ordre

-- D'abord, compter combien d'élèves par niveau
-- CE1: ~127 élèves (5 classes)
-- CE2: ~144 élèves (4 classes)
-- CE3: ~145 élèves (4 classes)
-- CE4: ~138 élèves (4 classes)
-- CE5: ~141 élèves (4 classes)
-- CE6: ~131 élèves (4 classes)

-- Association automatique: distribuer équitablement les élèves dans les classes de leur niveau

-- CE1 (5 classes: 1-5)
WITH ce1_students AS (
    SELECT s.id, ROW_NUMBER() OVER (ORDER BY s.id) as rn
    FROM students s
    WHERE s.class_level = 'CE1'
),
ce1_classes AS (
    SELECT c.id as class_id, c.group_number,
           ROW_NUMBER() OVER (ORDER BY c.group_number) as class_rn
    FROM classes c
    WHERE c.level = 'CE1' AND c.academic_year = '2024-2025'
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT 
    (SELECT class_id FROM ce1_classes WHERE class_rn = ((rn - 1) % 5) + 1),
    id,
    NOW(),
    NOW()
FROM ce1_students;

-- CE2 (4 classes)
WITH ce2_students AS (
    SELECT s.id, ROW_NUMBER() OVER (ORDER BY s.id) as rn
    FROM students s
    WHERE s.class_level = 'CE2'
),
ce2_classes AS (
    SELECT c.id as class_id, c.group_number,
           ROW_NUMBER() OVER (ORDER BY c.group_number) as class_rn
    FROM classes c
    WHERE c.level = 'CE2' AND c.academic_year = '2024-2025'
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT 
    (SELECT class_id FROM ce2_classes WHERE class_rn = ((rn - 1) % 4) + 1),
    id,
    NOW(),
    NOW()
FROM ce2_students;

-- CE3 (4 classes)
WITH ce3_students AS (
    SELECT s.id, ROW_NUMBER() OVER (ORDER BY s.id) as rn
    FROM students s
    WHERE s.class_level = 'CE3'
),
ce3_classes AS (
    SELECT c.id as class_id, c.group_number,
           ROW_NUMBER() OVER (ORDER BY c.group_number) as class_rn
    FROM classes c
    WHERE c.level = 'CE3' AND c.academic_year = '2024-2025'
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT 
    (SELECT class_id FROM ce3_classes WHERE class_rn = ((rn - 1) % 4) + 1),
    id,
    NOW(),
    NOW()
FROM ce3_students;

-- CE4 (4 classes)
WITH ce4_students AS (
    SELECT s.id, ROW_NUMBER() OVER (ORDER BY s.id) as rn
    FROM students s
    WHERE s.class_level = 'CE4'
),
ce4_classes AS (
    SELECT c.id as class_id, c.group_number,
           ROW_NUMBER() OVER (ORDER BY c.group_number) as class_rn
    FROM classes c
    WHERE c.level = 'CE4' AND c.academic_year = '2024-2025'
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT 
    (SELECT class_id FROM ce4_classes WHERE class_rn = ((rn - 1) % 4) + 1),
    id,
    NOW(),
    NOW()
FROM ce4_students;

-- CE5 (4 classes)
WITH ce5_students AS (
    SELECT s.id, ROW_NUMBER() OVER (ORDER BY s.id) as rn
    FROM students s
    WHERE s.class_level = 'CE5'
),
ce5_classes AS (
    SELECT c.id as class_id, c.group_number,
           ROW_NUMBER() OVER (ORDER BY c.group_number) as class_rn
    FROM classes c
    WHERE c.level = 'CE5' AND c.academic_year = '2024-2025'
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT 
    (SELECT class_id FROM ce5_classes WHERE class_rn = ((rn - 1) % 4) + 1),
    id,
    NOW(),
    NOW()
FROM ce5_students;

-- CE6 (4 classes)
WITH ce6_students AS (
    SELECT s.id, ROW_NUMBER() OVER (ORDER BY s.id) as rn
    FROM students s
    WHERE s.class_level = 'CE6'
),
ce6_classes AS (
    SELECT c.id as class_id, c.group_number,
           ROW_NUMBER() OVER (ORDER BY c.group_number) as class_rn
    FROM classes c
    WHERE c.level = 'CE6' AND c.academic_year = '2024-2025'
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT 
    (SELECT class_id FROM ce6_classes WHERE class_rn = ((rn - 1) % 4) + 1),
    id,
    NOW(),
    NOW()
FROM ce6_students;

-- Afficher le résultat
SELECT 
    c.class_name,
    c.level,
    c.group_number,
    COUNT(cs.student_id) as nb_students
FROM classes c
LEFT JOIN class_students cs ON c.id = cs.class_id
WHERE c.academic_year = '2024-2025'
GROUP BY c.id, c.class_name, c.level, c.group_number
ORDER BY c.level, c.group_number;

