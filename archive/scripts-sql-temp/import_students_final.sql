-- Script d'importation des élèves TARL (VERSION FINALE)

-- ÉTAPE 1: Suppression des élèves existants
DELETE FROM class_students;
DELETE FROM students;
DELETE FROM users WHERE role = 'STUDENT';

-- ÉTAPE 2: Création des 25 classes

INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('1APG-1', 'CE1', 1, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('1APG-2', 'CE1', 2, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('1APG-3', 'CE1', 3, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('1APG-4', 'CE1', 4, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('1APG-5', 'CE1', 5, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('2APG-1', 'CE2', 1, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('2APG-2', 'CE2', 2, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('2APG-3', 'CE2', 3, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('2APG-4', 'CE2', 4, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('3APG-1', 'CE3', 1, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('3APG-2', 'CE3', 2, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('3APG-3', 'CE3', 3, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('3APG-4', 'CE3', 4, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('4APG-1', 'CE4', 1, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('4APG-2', 'CE4', 2, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('4APG-3', 'CE4', 3, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('4APG-4', 'CE4', 4, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('5APG-1', 'CE5', 1, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('5APG-2', 'CE5', 2, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('5APG-3', 'CE5', 3, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('5APG-4', 'CE5', 4, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('6APG-1', 'CE6', 1, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('6APG-2', 'CE6', 2, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('6APG-3', 'CE6', 3, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;
INSERT INTO classes (class_name, level, group_number, academic_year, school, max_students, status, created_at, updated_at)
VALUES ('6APG-4', 'CE6', 4, '2024-2025', 'École Mohamed Hassar', 40, 'ACTIVE', NOW(), NOW())
ON CONFLICT (level, group_number, academic_year) DO NOTHING;

-- ÉTAPE 3: Création des utilisateurs et élèves


-- Élève 1: D220043120
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220043120@tarl.ma', 'D220043120', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220043120', '2018-07-10', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 2: D221043157
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221043157@tarl.ma', 'D221043157', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221043157', '2018-12-06', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 3: D221143976
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221143976@tarl.ma', 'D221143976', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221143976', '2018-07-31', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 4: D223043124
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223043124@tarl.ma', 'D223043124', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223043124', '2018-11-19', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 5: D225053650
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225053650@tarl.ma', 'D225053650', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225053650', '2018-09-05', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 6: D227043164
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227043164@tarl.ma', 'D227043164', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227043164', '2018-06-16', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 7: D228146821
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228146821@tarl.ma', 'D228146821', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228146821', '2018-04-18', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 8: D230032454
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230032454@tarl.ma', 'D230032454', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230032454', '2018-08-20', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 9: D230063615
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230063615@tarl.ma', 'D230063615', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230063615', '2019-02-06', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 10: D232060363
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232060363@tarl.ma', 'D232060363', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232060363', '2018-09-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 11: D233060638
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233060638@tarl.ma', 'D233060638', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233060638', '2018-06-25', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 12: D233119734
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233119734@tarl.ma', 'D233119734', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233119734', '2017-01-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 13: D234031592
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234031592@tarl.ma', 'D234031592', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234031592', '2019-03-20', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 14: D235060369
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235060369@tarl.ma', 'D235060369', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235060369', '2018-12-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 15: D236031614
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236031614@tarl.ma', 'D236031614', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236031614', '2018-08-07', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 16: D238031630
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238031630@tarl.ma', 'D238031630', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238031630', '2019-03-20', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 17: D239031626
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239031626@tarl.ma', 'D239031626', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239031626', '2018-11-30', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 18: D240025985
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D240025985@tarl.ma', 'D240025985', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D240025985', '2018-06-05', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 19: D240037205
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D240037205@tarl.ma', 'D240037205', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D240037205', '2018-05-15', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 20: D241026015
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D241026015@tarl.ma', 'D241026015', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D241026015', '2018-09-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 21: D242023026
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D242023026@tarl.ma', 'D242023026', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D242023026', '2018-08-08', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 22: D242025904
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D242025904@tarl.ma', 'D242025904', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D242025904', '2018-09-13', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 23: D242025912
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D242025912@tarl.ma', 'D242025912', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D242025912', '2018-11-13', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 24: D242025994
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D242025994@tarl.ma', 'D242025994', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D242025994', '2019-02-25', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 25: D245033512
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245033512@tarl.ma', 'D245033512', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245033512', '2018-02-22', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 26: D247019964
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D247019964@tarl.ma', 'D247019964', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D247019964', '2018-08-30', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-1' AND c.academic_year = '2024-2025';

-- Élève 27: D220043128
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220043128@tarl.ma', 'D220043128', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220043128', '2018-06-22', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 28: D221044083
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221044083@tarl.ma', 'D221044083', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221044083', '2018-07-15', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 29: D223043125
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223043125@tarl.ma', 'D223043125', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223043125', '2018-07-25', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 30: D223043127
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223043127@tarl.ma', 'D223043127', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223043127', '2019-02-20', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 31: D224044076
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224044076@tarl.ma', 'D224044076', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224044076', '2018-08-18', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 32: D226036330
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226036330@tarl.ma', 'D226036330', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226036330', '2018-08-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 33: D227068687
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227068687@tarl.ma', 'D227068687', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227068687', '2018-10-31', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 34: D228157350
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228157350@tarl.ma', 'D228157350', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228157350', '2019-03-13', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 35: D229036331
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229036331@tarl.ma', 'D229036331', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229036331', '2018-08-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 36: D229137613
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229137613@tarl.ma', 'D229137613', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229137613', '2019-03-01', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 37: D231063588
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231063588@tarl.ma', 'D231063588', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231063588', '2018-03-08', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 38: D232063713
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232063713@tarl.ma', 'D232063713', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232063713', '2018-06-22', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 39: D234031591
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234031591@tarl.ma', 'D234031591', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234031591', '2019-01-11', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 40: D234031623
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234031623@tarl.ma', 'D234031623', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234031623', '2018-06-16', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 41: D236031612
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236031612@tarl.ma', 'D236031612', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236031612', '2018-06-21', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 42: D236063620
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236063620@tarl.ma', 'D236063620', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236063620', '2018-11-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 43: D238060404
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238060404@tarl.ma', 'D238060404', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238060404', '2019-03-03', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 44: D240020059
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D240020059@tarl.ma', 'D240020059', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D240020059', '2019-01-08', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 45: D243019967
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D243019967@tarl.ma', 'D243019967', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D243019967', '2018-06-21', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 46: D244026028
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D244026028@tarl.ma', 'D244026028', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D244026028', '2019-01-17', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 47: D244026031
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D244026031@tarl.ma', 'D244026031', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D244026031', '2018-07-25', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 48: D245020061
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245020061@tarl.ma', 'D245020061', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245020061', '2018-05-18', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 49: D245030533
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245030533@tarl.ma', 'D245030533', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245030533', '2019-03-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 50: D245033578
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245033578@tarl.ma', 'D245033578', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245033578', '2019-02-06', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 51: D246023024
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D246023024@tarl.ma', 'D246023024', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D246023024', '2018-06-19', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-2' AND c.academic_year = '2024-2025';

-- Élève 52: D220043119
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220043119@tarl.ma', 'D220043119', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220043119', '2018-10-24', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 53: D221036346
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221036346@tarl.ma', 'D221036346', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221036346', '2019-01-04', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 54: D221044084
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221044084@tarl.ma', 'D221044084', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221044084', '2018-06-15', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 55: D221073653
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221073653@tarl.ma', 'D221073653', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221073653', '2018-07-08', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 56: D223043166
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223043166@tarl.ma', 'D223043166', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223043166', '2018-05-23', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 57: D223074593
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223074593@tarl.ma', 'D223074593', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223074593', '2018-10-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 58: D224044077
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224044077@tarl.ma', 'D224044077', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224044077', '2018-09-04', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 59: D226043121
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226043121@tarl.ma', 'D226043121', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226043121', '2018-12-22', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 60: D227148758
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227148758@tarl.ma', 'D227148758', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227148758', '2019-01-31', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 61: D231031621
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231031621@tarl.ma', 'D231031621', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231031621', '2018-01-02', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 62: D231091608
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231091608@tarl.ma', 'D231091608', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231091608', '2018-12-30', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 63: D232085750
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232085750@tarl.ma', 'D232085750', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232085750', '2018-12-08', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 64: D234060655
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234060655@tarl.ma', 'D234060655', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234060655', '2018-05-10', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 65: D234063571
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234063571@tarl.ma', 'D234063571', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234063571', '2018-11-02', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 66: D236081011
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236081011@tarl.ma', 'D236081011', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236081011', '2018-04-11', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 67: D238063592
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238063592@tarl.ma', 'D238063592', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238063592', '2018-07-28', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 68: D238090611
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238090611@tarl.ma', 'D238090611', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238090611', '2019-03-16', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 69: D240038196
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D240038196@tarl.ma', 'D240038196', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D240038196', '2018-12-17', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 70: D243020072
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D243020072@tarl.ma', 'D243020072', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D243020072', '2018-12-12', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 71: D243034759
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D243034759@tarl.ma', 'D243034759', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D243034759', '2018-05-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 72: D245020068
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245020068@tarl.ma', 'D245020068', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245020068', '2018-11-07', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 73: D245025853
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245025853@tarl.ma', 'D245025853', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245025853', '2019-02-04', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 74: D246023944
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D246023944@tarl.ma', 'D246023944', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D246023944', '2018-01-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 75: D246034764
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D246034764@tarl.ma', 'D246034764', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D246034764', '2018-05-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 76: D247044749
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D247044749@tarl.ma', 'D247044749', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D247044749', '2018-12-27', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 77: D248019963
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D248019963@tarl.ma', 'D248019963', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D248019963', '2019-01-30', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 78: D248038089
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D248038089@tarl.ma', 'D248038089', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D248038089', '2018-05-27', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-3' AND c.academic_year = '2024-2025';

-- Élève 79: D220043165
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220043165@tarl.ma', 'D220043165', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220043165', '2018-06-05', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 80: D222044081
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222044081@tarl.ma', 'D222044081', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222044081', '2018-09-10', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 81: D223044087
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223044087@tarl.ma', 'D223044087', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223044087', '2018-07-11', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 82: D223086821
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223086821@tarl.ma', 'D223086821', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223086821', '2018-09-30', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 83: D224170293
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224170293@tarl.ma', 'D224170293', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224170293', '2019-01-01', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 84: D226044086
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226044086@tarl.ma', 'D226044086', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226044086', '2018-05-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 85: D229043153
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229043153@tarl.ma', 'D229043153', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229043153', '2018-05-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 86: D232032433
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032433@tarl.ma', 'D232032433', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032433', '2018-11-01', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 87: D232032438
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032438@tarl.ma', 'D232032438', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032438', '2018-07-12', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 88: D233031615
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233031615@tarl.ma', 'D233031615', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233031615', '2018-11-03', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 89: D234063582
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234063582@tarl.ma', 'D234063582', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234063582', '2018-11-27', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 90: D235031628
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235031628@tarl.ma', 'D235031628', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235031628', '2019-03-07', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 91: D236063604
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236063604@tarl.ma', 'D236063604', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236063604', '2019-03-23', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 92: D237060625
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D237060625@tarl.ma', 'D237060625', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D237060625', '2018-11-02', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 93: D239031590
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239031590@tarl.ma', 'D239031590', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239031590', '2019-01-18', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 94: D239063566
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239063566@tarl.ma', 'D239063566', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239063566', '2018-08-01', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 95: D241023029
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D241023029@tarl.ma', 'D241023029', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D241023029', '2018-10-21', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 96: D241033484
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D241033484@tarl.ma', 'D241033484', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D241033484', '2018-10-06', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 97: D241033515
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D241033515@tarl.ma', 'D241033515', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D241033515', '2018-12-07', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 98: D246025965
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D246025965@tarl.ma', 'D246025965', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D246025965', '2019-01-07', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 99: D247019965
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D247019965@tarl.ma', 'D247019965', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D247019965', '2018-09-26', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 100: D247025004
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D247025004@tarl.ma', 'D247025004', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D247025004', '2018-05-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 101: D247025977
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D247025977@tarl.ma', 'D247025977', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D247025977', '2018-06-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 102: D249019968
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D249019968@tarl.ma', 'D249019968', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D249019968', '2019-02-20', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 103: D249036380
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D249036380@tarl.ma', 'D249036380', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D249036380', '2019-01-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-4' AND c.academic_year = '2024-2025';

-- Élève 104: D222044082
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222044082@tarl.ma', 'D222044082', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222044082', '2018-06-08', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 105: D222066083
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222066083@tarl.ma', 'D222066083', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222066083', '2018-07-20', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 106: D223117868
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223117868@tarl.ma', 'D223117868', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223117868', '2019-03-05', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 107: D224043172
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224043172@tarl.ma', 'D224043172', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224043172', '2019-02-15', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 108: D225043114
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225043114@tarl.ma', 'D225043114', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225043114', '2018-10-06', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 109: D227043163
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227043163@tarl.ma', 'D227043163', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227043163', '2018-08-06', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 110: D229086811
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229086811@tarl.ma', 'D229086811', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229086811', '2018-06-14', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 111: D232032440
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032440@tarl.ma', 'D232032440', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032440', '2018-12-27', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 112: D233060637
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233060637@tarl.ma', 'D233060637', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233060637', '2018-10-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 113: D235032436
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235032436@tarl.ma', 'D235032436', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235032436', '2018-10-21', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 114: D236063610
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236063610@tarl.ma', 'D236063610', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236063610', '2018-04-13', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 115: D237063688
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D237063688@tarl.ma', 'D237063688', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D237063688', '2019-01-26', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 116: D240019962
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D240019962@tarl.ma', 'D240019962', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D240019962', '2018-12-16', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 117: D243023030
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D243023030@tarl.ma', 'D243023030', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D243023030', '2018-08-01', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 118: D245019969
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D245019969@tarl.ma', 'D245019969', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D245019969', '2018-09-13', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 119: D247033507
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D247033507@tarl.ma', 'D247033507', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D247033507', '2018-06-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 120: D248025979
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D248025979@tarl.ma', 'D248025979', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D248025979', '2018-07-09', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 121: D248026008
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D248026008@tarl.ma', 'D248026008', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D248026008', '2018-09-25', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 122: D248026045
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D248026045@tarl.ma', 'D248026045', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D248026045', '2018-12-04', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 123: D249019966
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D249019966@tarl.ma', 'D249019966', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D249019966', '2018-09-18', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 124: D249030436
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D249030436@tarl.ma', 'D249030436', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D249030436', '2018-05-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 125: D224068662
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224068662@tarl.ma', 'D224068662', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224068662', '2018-10-29', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 126: D226043122
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226043122@tarl.ma', 'D226043122', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226043122', '2018-10-11', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 127: D224043161
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224043161@tarl.ma', 'D224043161', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224043161', '2018-05-18', 'CE1', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '1APG-5' AND c.academic_year = '2024-2025';

-- Élève 128: D207041121
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041121@tarl.ma', 'D207041121', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041121', '2016-12-12', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 129: D210115003
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210115003@tarl.ma', 'D210115003', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210115003', '2017-06-04', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 130: D211143142
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211143142@tarl.ma', 'D211143142', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211143142', '2017-07-05', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 131: D212029593
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029593@tarl.ma', 'D212029593', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029593', '2017-12-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 132: D212029594
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029594@tarl.ma', 'D212029594', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029594', '2017-12-12', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 133: D212075185
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212075185@tarl.ma', 'D212075185', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212075185', '2017-12-21', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 134: D213174281
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213174281@tarl.ma', 'D213174281', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213174281', '2017-11-24', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 135: D214086629
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214086629@tarl.ma', 'D214086629', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214086629', '2017-10-13', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 136: D215029563
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029563@tarl.ma', 'D215029563', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029563', '2017-12-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 137: D216029578
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216029578@tarl.ma', 'D216029578', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216029578', '2017-02-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 138: D218029561
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218029561@tarl.ma', 'D218029561', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218029561', '2017-12-31', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 139: D218029562
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218029562@tarl.ma', 'D218029562', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218029562', '2017-03-21', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 140: D219029589
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219029589@tarl.ma', 'D219029589', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219029589', '2017-06-14', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 141: D219173512
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219173512@tarl.ma', 'D219173512', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219173512', '2017-04-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 142: D220068701
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220068701@tarl.ma', 'D220068701', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220068701', '2017-11-12', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 143: D220152047
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220152047@tarl.ma', 'D220152047', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220152047', '2018-01-21', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 144: D221164014
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221164014@tarl.ma', 'D221164014', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221164014', '2017-12-22', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 145: D222059480
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222059480@tarl.ma', 'D222059480', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222059480', '2017-02-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 146: D223080056
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223080056@tarl.ma', 'D223080056', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223080056', '2017-06-30', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 147: D224109568
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224109568@tarl.ma', 'D224109568', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224109568', '2017-09-21', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 148: D227099528
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227099528@tarl.ma', 'D227099528', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227099528', '2017-09-13', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 149: D227152895
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227152895@tarl.ma', 'D227152895', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227152895', '2017-04-03', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 150: D228093315
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228093315@tarl.ma', 'D228093315', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228093315', '2018-02-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 151: D229099533
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229099533@tarl.ma', 'D229099533', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229099533', '2018-02-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 152: D229118818
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229118818@tarl.ma', 'D229118818', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229118818', '2017-10-06', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 153: D229144009
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229144009@tarl.ma', 'D229144009', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229144009', '2017-03-05', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 154: D231037413
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231037413@tarl.ma', 'D231037413', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231037413', '2017-06-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 155: D232021377
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232021377@tarl.ma', 'D232021377', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232021377', '2017-11-24', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 156: D232055417
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232055417@tarl.ma', 'D232055417', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232055417', '2017-08-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 157: D233032872
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233032872@tarl.ma', 'D233032872', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233032872', '2017-04-06', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 158: D233037372
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233037372@tarl.ma', 'D233037372', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233037372', '2017-09-14', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 159: D233037379
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233037379@tarl.ma', 'D233037379', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233037379', '2017-07-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 160: D233052700
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233052700@tarl.ma', 'D233052700', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233052700', '2017-12-17', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 161: D235055419
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235055419@tarl.ma', 'D235055419', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235055419', '2017-09-24', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 162: D237037373
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D237037373@tarl.ma', 'D237037373', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D237037373', '2017-08-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 163: D238068178
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238068178@tarl.ma', 'D238068178', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238068178', '2017-12-17', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-1' AND c.academic_year = '2024-2025';

-- Élève 164: D211029592
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211029592@tarl.ma', 'D211029592', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211029592', '2018-02-26', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 165: D212029568
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029568@tarl.ma', 'D212029568', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029568', '2017-12-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 166: D212029569
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029569@tarl.ma', 'D212029569', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029569', '2017-08-08', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 167: D213029570
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213029570@tarl.ma', 'D213029570', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213029570', '2017-08-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 168: D215029588
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029588@tarl.ma', 'D215029588', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029588', '2017-07-16', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 169: D216029576
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216029576@tarl.ma', 'D216029576', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216029576', '2017-04-24', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 170: D216029577
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216029577@tarl.ma', 'D216029577', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216029577', '2017-04-16', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 171: D220053654
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220053654@tarl.ma', 'D220053654', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220053654', '2017-11-30', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 172: D220099531
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220099531@tarl.ma', 'D220099531', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220099531', '2017-11-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 173: D221080061
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221080061@tarl.ma', 'D221080061', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221080061', '2015-12-22', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 174: D221086823
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221086823@tarl.ma', 'D221086823', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221086823', '2018-01-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 175: D221146178
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221146178@tarl.ma', 'D221146178', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221146178', '2017-11-14', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 176: D222093128
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222093128@tarl.ma', 'D222093128', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222093128', '2018-01-28', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 177: D222164025
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222164025@tarl.ma', 'D222164025', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222164025', '2017-11-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 178: D223053651
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223053651@tarl.ma', 'D223053651', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223053651', '2018-03-02', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 179: D223099541
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223099541@tarl.ma', 'D223099541', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223099541', '2017-07-03', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 180: D225066087
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225066087@tarl.ma', 'D225066087', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225066087', '2017-08-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 181: D225092698
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225092698@tarl.ma', 'D225092698', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225092698', '2017-06-01', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 182: D226086830
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226086830@tarl.ma', 'D226086830', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226086830', '2017-12-28', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 183: D226093310
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226093310@tarl.ma', 'D226093310', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226093310', '2018-01-31', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 184: D227093154
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227093154@tarl.ma', 'D227093154', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227093154', '2018-02-20', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 185: D227093221
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227093221@tarl.ma', 'D227093221', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227093221', '2018-01-20', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 186: D228053705
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228053705@tarl.ma', 'D228053705', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228053705', '2017-11-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 187: D229059482
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229059482@tarl.ma', 'D229059482', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229059482', '2017-10-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 188: D229068702
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229068702@tarl.ma', 'D229068702', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229068702', '2018-03-16', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 189: D229118826
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229118826@tarl.ma', 'D229118826', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229118826', '2017-10-26', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 190: D230032688
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230032688@tarl.ma', 'D230032688', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230032688', '2017-07-13', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 191: D230032738
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230032738@tarl.ma', 'D230032738', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230032738', '2017-10-16', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 192: D230037419
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230037419@tarl.ma', 'D230037419', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230037419', '2017-10-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 193: D231014437
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231014437@tarl.ma', 'D231014437', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231014437', '2018-02-22', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 194: D231049123
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231049123@tarl.ma', 'D231049123', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231049123', '2017-12-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 195: D232032710
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032710@tarl.ma', 'D232032710', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032710', '2017-12-01', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 196: D233037375
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233037375@tarl.ma', 'D233037375', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233037375', '2017-07-31', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 197: D236032713
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236032713@tarl.ma', 'D236032713', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236032713', '2018-02-15', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 198: D236037374
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236037374@tarl.ma', 'D236037374', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236037374', '2018-01-08', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 199: D236037377
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236037377@tarl.ma', 'D236037377', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236037377', '2017-12-04', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 200: D238032885
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238032885@tarl.ma', 'D238032885', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238032885', '2017-07-22', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 201: D239032693
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239032693@tarl.ma', 'D239032693', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239032693', '2017-09-26', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-2' AND c.academic_year = '2024-2025';

-- Élève 202: D210029553
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029553@tarl.ma', 'D210029553', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029553', '2017-06-03', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 203: D212187203
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212187203@tarl.ma', 'D212187203', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212187203', '2017-12-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 204: D213029572
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213029572@tarl.ma', 'D213029572', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213029572', '2017-09-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 205: D214029584
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214029584@tarl.ma', 'D214029584', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214029584', '2017-07-03', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 206: D215029580
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029580@tarl.ma', 'D215029580', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029580', '2017-08-06', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 207: D219029585
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219029585@tarl.ma', 'D219029585', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219029585', '2017-11-19', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 208: D219151314
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219151314@tarl.ma', 'D219151314', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219151314', '2017-04-28', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 209: D220068690
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220068690@tarl.ma', 'D220068690', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220068690', '2017-10-04', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 210: D220146283
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220146283@tarl.ma', 'D220146283', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220146283', '2017-11-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 211: D221058249
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221058249@tarl.ma', 'D221058249', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221058249', '2017-04-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 212: D221066056
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221066056@tarl.ma', 'D221066056', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221066056', '2017-09-19', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 213: D221086832
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221086832@tarl.ma', 'D221086832', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221086832', '2018-03-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 214: D223086835
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223086835@tarl.ma', 'D223086835', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223086835', '2017-10-01', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 215: D223103597
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223103597@tarl.ma', 'D223103597', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223103597', '2017-10-30', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 216: D225099527
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225099527@tarl.ma', 'D225099527', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225099527', '2017-11-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 217: D225166902
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225166902@tarl.ma', 'D225166902', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225166902', '2017-11-08', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 218: D226053710
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226053710@tarl.ma', 'D226053710', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226053710', '2017-04-29', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 219: D227099517
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227099517@tarl.ma', 'D227099517', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227099517', '2018-03-23', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 220: D227099518
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227099518@tarl.ma', 'D227099518', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227099518', '2017-06-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 221: D228053709
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228053709@tarl.ma', 'D228053709', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228053709', '2017-11-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 222: D229093318
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229093318@tarl.ma', 'D229093318', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229093318', '2018-03-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 223: D230037418
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230037418@tarl.ma', 'D230037418', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230037418', '2017-11-01', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 224: D230081809
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D230081809@tarl.ma', 'D230081809', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D230081809', '2016-01-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 225: D232032715
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032715@tarl.ma', 'D232032715', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032715', '2017-10-03', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 226: D232037417
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232037417@tarl.ma', 'D232037417', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232037417', '2017-10-30', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 227: D232052730
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232052730@tarl.ma', 'D232052730', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232052730', '2017-09-18', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 228: D233037378
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233037378@tarl.ma', 'D233037378', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233037378', '2017-05-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 229: D233068323
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233068323@tarl.ma', 'D233068323', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233068323', '2017-09-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 230: D235032892
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235032892@tarl.ma', 'D235032892', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235032892', '2018-01-18', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 231: D235037371
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235037371@tarl.ma', 'D235037371', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235037371', '2017-09-08', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 232: D235037414
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235037414@tarl.ma', 'D235037414', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235037414', '2017-04-06', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 233: D237037380
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D237037380@tarl.ma', 'D237037380', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D237037380', '2018-01-30', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 234: D237052718
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D237052718@tarl.ma', 'D237052718', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D237052718', '2017-10-10', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 235: D239047617
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239047617@tarl.ma', 'D239047617', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239047617', '2017-07-04', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-3' AND c.academic_year = '2024-2025';

-- Élève 236: D211029566
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211029566@tarl.ma', 'D211029566', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211029566', '2017-03-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 237: D211029567
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211029567@tarl.ma', 'D211029567', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211029567', '2017-10-29', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 238: D211176365
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211176365@tarl.ma', 'D211176365', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211176365', '2017-07-27', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 239: D213029556
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213029556@tarl.ma', 'D213029556', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213029556', '2017-05-21', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 240: D213176366
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213176366@tarl.ma', 'D213176366', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213176366', '2017-07-27', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 241: D214029583
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214029583@tarl.ma', 'D214029583', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214029583', '2017-09-02', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 242: D215029558
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029558@tarl.ma', 'D215029558', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029558', '2017-09-16', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 243: D215193511
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215193511@tarl.ma', 'D215193511', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215193511', '2017-08-23', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 244: D220160796
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220160796@tarl.ma', 'D220160796', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220160796', '2016-11-03', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 245: D221053707
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221053707@tarl.ma', 'D221053707', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221053707', '2017-02-12', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 246: D221066063
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221066063@tarl.ma', 'D221066063', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221066063', '2017-08-19', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 247: D222053706
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222053706@tarl.ma', 'D222053706', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222053706', '2017-12-28', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 248: D223066078
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223066078@tarl.ma', 'D223066078', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223066078', '2017-08-31', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 249: D223093157
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223093157@tarl.ma', 'D223093157', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223093157', '2018-03-25', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 250: D223163992
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223163992@tarl.ma', 'D223163992', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223163992', '2017-05-01', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 251: D224066068
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224066068@tarl.ma', 'D224066068', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224066068', '2017-08-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 252: D224148714
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224148714@tarl.ma', 'D224148714', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224148714', '2018-03-21', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 253: D231032677
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D231032677@tarl.ma', 'D231032677', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D231032677', '2017-06-13', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 254: D232032725
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032725@tarl.ma', 'D232032725', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032725', '2017-03-01', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 255: D232032744
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032744@tarl.ma', 'D232032744', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032744', '2017-10-17', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 256: D232032747
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232032747@tarl.ma', 'D232032747', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232032747', '2017-06-08', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 257: D232068457
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D232068457@tarl.ma', 'D232068457', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D232068457', '2018-01-27', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 258: D233034450
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233034450@tarl.ma', 'D233034450', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233034450', '2017-09-15', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 259: D233037412
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D233037412@tarl.ma', 'D233037412', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D233037412', '2017-03-19', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 260: D234049053
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D234049053@tarl.ma', 'D234049053', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D234049053', '2017-12-30', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 261: D235032690
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D235032690@tarl.ma', 'D235032690', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D235032690', '2017-06-06', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 262: D236022742
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236022742@tarl.ma', 'D236022742', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236022742', '2017-11-05', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 263: D236037422
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D236037422@tarl.ma', 'D236037422', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D236037422', '2017-07-06', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 264: D237042997
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D237042997@tarl.ma', 'D237042997', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D237042997', '2017-11-29', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 265: D238032684
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238032684@tarl.ma', 'D238032684', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238032684', '2017-09-24', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 266: D238032893
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238032893@tarl.ma', 'D238032893', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238032893', '2017-09-07', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 267: D238037420
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238037420@tarl.ma', 'D238037420', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238037420', '2018-02-14', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 268: D238092420
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238092420@tarl.ma', 'D238092420', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238092420', '2017-08-11', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 269: D239032707
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239032707@tarl.ma', 'D239032707', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239032707', '2017-10-09', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 270: D239037421
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239037421@tarl.ma', 'D239037421', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239037421', '2017-06-28', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 271: D239052726
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D239052726@tarl.ma', 'D239052726', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D239052726', '2017-12-15', 'CE2', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '2APG-4' AND c.academic_year = '2024-2025';

-- Élève 272: D200090575
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200090575@tarl.ma', 'D200090575', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200090575', '2016-06-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 273: D202133361
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202133361@tarl.ma', 'D202133361', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202133361', '2016-03-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 274: D204133357
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204133357@tarl.ma', 'D204133357', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204133357', '2016-08-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 275: D205116735
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205116735@tarl.ma', 'D205116735', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205116735', '2016-09-22', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 276: D205116738
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205116738@tarl.ma', 'D205116738', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205116738', '2016-09-08', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 277: D207041123
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041123@tarl.ma', 'D207041123', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041123', '2016-06-12', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 278: D207041125
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041125@tarl.ma', 'D207041125', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041125', '2016-07-03', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 279: D207041126
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041126@tarl.ma', 'D207041126', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041126', '2016-11-17', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 280: D207041127
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041127@tarl.ma', 'D207041127', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041127', '2016-11-17', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 281: D207041129
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041129@tarl.ma', 'D207041129', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041129', '2016-06-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 282: D208158831
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208158831@tarl.ma', 'D208158831', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208158831', '2016-01-29', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 283: D209116704
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209116704@tarl.ma', 'D209116704', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209116704', '2016-05-22', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 284: D209116728
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209116728@tarl.ma', 'D209116728', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209116728', '2016-09-30', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 285: D210029587
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029587@tarl.ma', 'D210029587', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029587', '2017-01-19', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 286: D220038477
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220038477@tarl.ma', 'D220038477', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220038477', '2017-02-23', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 287: D221019043
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221019043@tarl.ma', 'D221019043', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221019043', '2016-10-02', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 288: D221038474
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221038474@tarl.ma', 'D221038474', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221038474', '2016-11-29', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 289: D221038508
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221038508@tarl.ma', 'D221038508', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221038508', '2016-06-11', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 290: D221071750
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221071750@tarl.ma', 'D221071750', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221071750', '2016-10-05', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 291: D222036182
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222036182@tarl.ma', 'D222036182', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222036182', '2016-09-16', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 292: D223027265
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223027265@tarl.ma', 'D223027265', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223027265', '2017-01-26', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 293: D223037957
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223037957@tarl.ma', 'D223037957', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223037957', '2016-12-13', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 294: D223039592
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223039592@tarl.ma', 'D223039592', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223039592', '2016-11-27', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 295: D223074571
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223074571@tarl.ma', 'D223074571', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223074571', '2016-09-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 296: D224063289
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224063289@tarl.ma', 'D224063289', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224063289', '2016-02-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 297: D225037700
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225037700@tarl.ma', 'D225037700', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225037700', '2016-11-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 298: D225037939
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225037939@tarl.ma', 'D225037939', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225037939', '2016-07-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 299: D225038526
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225038526@tarl.ma', 'D225038526', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225038526', '2016-05-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 300: D225043061
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225043061@tarl.ma', 'D225043061', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225043061', '2017-03-10', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 301: D226027267
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226027267@tarl.ma', 'D226027267', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226027267', '2016-04-29', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 302: D226038523
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226038523@tarl.ma', 'D226038523', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226038523', '2016-06-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 303: D226074269
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226074269@tarl.ma', 'D226074269', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226074269', '2016-11-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 304: D227027263
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227027263@tarl.ma', 'D227027263', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227027263', '2017-02-26', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 305: D228037943
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228037943@tarl.ma', 'D228037943', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228037943', '2017-02-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 306: D228038480
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228038480@tarl.ma', 'D228038480', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228038480', '2016-10-03', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 307: D228043062
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228043062@tarl.ma', 'D228043062', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228043062', '2017-02-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 308: D229038498
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229038498@tarl.ma', 'D229038498', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229038498', '2016-06-24', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-1' AND c.academic_year = '2024-2025';

-- Élève 309: D199089298
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199089298@tarl.ma', 'D199089298', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199089298', '2015-11-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 310: D200142548
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200142548@tarl.ma', 'D200142548', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200142548', '2016-11-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 311: D200158524
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200158524@tarl.ma', 'D200158524', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200158524', '2016-10-25', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 312: D203062420
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203062420@tarl.ma', 'D203062420', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203062420', '2016-08-08', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 313: D203116687
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203116687@tarl.ma', 'D203116687', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203116687', '2016-10-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 314: D205062532
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205062532@tarl.ma', 'D205062532', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205062532', '2016-02-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 315: D207041118
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041118@tarl.ma', 'D207041118', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041118', '2016-06-20', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 316: D207041119
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041119@tarl.ma', 'D207041119', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041119', '2016-06-29', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 317: D210173504
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210173504@tarl.ma', 'D210173504', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210173504', '2016-12-10', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 318: D211093883
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211093883@tarl.ma', 'D211093883', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211093883', '2017-01-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 319: D212161864
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212161864@tarl.ma', 'D212161864', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212161864', '2016-04-05', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 320: D213002286
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213002286@tarl.ma', 'D213002286', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213002286', '2017-02-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 321: D213105261
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213105261@tarl.ma', 'D213105261', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213105261', '2016-07-23', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 322: D214002653
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214002653@tarl.ma', 'D214002653', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214002653', '2016-09-28', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 323: D214010480
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214010480@tarl.ma', 'D214010480', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214010480', '2016-11-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 324: D214054866
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214054866@tarl.ma', 'D214054866', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214054866', '2017-03-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 325: D215165494
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215165494@tarl.ma', 'D215165494', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215165494', '2016-05-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 326: D216015274
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216015274@tarl.ma', 'D216015274', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216015274', '2016-06-29', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 327: D216144076
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216144076@tarl.ma', 'D216144076', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216144076', '2017-02-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 328: D217015278
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217015278@tarl.ma', 'D217015278', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217015278', '2016-01-26', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 329: D217029582
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217029582@tarl.ma', 'D217029582', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217029582', '2017-03-29', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 330: D220037959
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220037959@tarl.ma', 'D220037959', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220037959', '2016-04-08', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 331: D221011499
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221011499@tarl.ma', 'D221011499', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221011499', '2016-08-31', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 332: D222071751
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222071751@tarl.ma', 'D222071751', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222071751', '2016-10-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 333: D224006207
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224006207@tarl.ma', 'D224006207', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224006207', '2016-05-24', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 334: D224039620
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224039620@tarl.ma', 'D224039620', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224039620', '2016-10-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 335: D224039624
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224039624@tarl.ma', 'D224039624', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224039624', '2016-11-03', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 336: D226039610
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226039610@tarl.ma', 'D226039610', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226039610', '2016-06-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 337: D226097253
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226097253@tarl.ma', 'D226097253', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226097253', '2016-09-19', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 338: D227037953
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227037953@tarl.ma', 'D227037953', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227037953', '2016-02-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 339: D227037955
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227037955@tarl.ma', 'D227037955', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227037955', '2016-05-16', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 340: D227037958
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227037958@tarl.ma', 'D227037958', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227037958', '2016-08-17', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 341: D228038527
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228038527@tarl.ma', 'D228038527', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228038527', '2016-08-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 342: D228039590
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228039590@tarl.ma', 'D228039590', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228039590', '2016-12-08', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 343: D228068286
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228068286@tarl.ma', 'D228068286', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228068286', '2017-01-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 344: D229012379
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229012379@tarl.ma', 'D229012379', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229012379', '2016-07-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 345: D229039599
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229039599@tarl.ma', 'D229039599', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229039599', '2017-03-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-2' AND c.academic_year = '2024-2025';

-- Élève 346: D202122665
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202122665@tarl.ma', 'D202122665', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202122665', '2016-08-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 347: D203109069
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203109069@tarl.ma', 'D203109069', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203109069', '2016-07-19', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 348: D206142839
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206142839@tarl.ma', 'D206142839', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206142839', '2016-08-14', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 349: D207043170
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207043170@tarl.ma', 'D207043170', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207043170', '2016-12-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 350: D207079576
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207079576@tarl.ma', 'D207079576', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207079576', '2016-01-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 351: D207124862
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207124862@tarl.ma', 'D207124862', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207124862', '2016-10-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 352: D207151922
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207151922@tarl.ma', 'D207151922', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207151922', '2016-07-19', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 353: D208042899
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208042899@tarl.ma', 'D208042899', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208042899', '2016-11-05', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 354: D208062655
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208062655@tarl.ma', 'D208062655', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208062655', '2016-08-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 355: D208139377
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208139377@tarl.ma', 'D208139377', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208139377', '2017-03-27', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 356: D208150256
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208150256@tarl.ma', 'D208150256', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208150256', '2016-09-17', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 357: D209062656
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209062656@tarl.ma', 'D209062656', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209062656', '2015-08-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 358: D209115238
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209115238@tarl.ma', 'D209115238', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209115238', '2016-09-16', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 359: D212075094
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212075094@tarl.ma', 'D212075094', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212075094', '2016-01-30', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 360: D215104533
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215104533@tarl.ma', 'D215104533', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215104533', '2016-10-12', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 361: D215144102
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215144102@tarl.ma', 'D215144102', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215144102', '2016-06-26', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 362: D217061189
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217061189@tarl.ma', 'D217061189', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217061189', '2015-02-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 363: D220039609
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220039609@tarl.ma', 'D220039609', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220039609', '2016-06-05', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 364: D220071732
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220071732@tarl.ma', 'D220071732', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220071732', '2017-02-27', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 365: D221024187
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221024187@tarl.ma', 'D221024187', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221024187', '2016-10-14', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 366: D221037951
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221037951@tarl.ma', 'D221037951', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221037951', '2016-07-16', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 367: D221043064
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221043064@tarl.ma', 'D221043064', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221043064', '2017-01-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 368: D222021010
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222021010@tarl.ma', 'D222021010', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222021010', '2016-09-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 369: D222037941
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222037941@tarl.ma', 'D222037941', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222037941', '2016-09-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 370: D222038522
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222038522@tarl.ma', 'D222038522', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222038522', '2016-01-20', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 371: D222039605
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222039605@tarl.ma', 'D222039605', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222039605', '2016-11-22', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 372: D222087217
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222087217@tarl.ma', 'D222087217', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222087217', '2017-01-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 373: D225039612
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225039612@tarl.ma', 'D225039612', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225039612', '2016-11-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 374: D227039597
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227039597@tarl.ma', 'D227039597', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227039597', '2016-03-05', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 375: D228027264
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228027264@tarl.ma', 'D228027264', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228027264', '2016-10-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 376: D228038518
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228038518@tarl.ma', 'D228038518', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228038518', '2016-09-04', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 377: D229038520
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229038520@tarl.ma', 'D229038520', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229038520', '2016-09-03', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 378: D229039603
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229039603@tarl.ma', 'D229039603', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229039603', '2016-12-23', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 379: D229042006
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229042006@tarl.ma', 'D229042006', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229042006', '2015-12-16', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 380: D229066041
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229066041@tarl.ma', 'D229066041', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229066041', '2016-04-20', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 381: D203142590
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203142590@tarl.ma', 'D203142590', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203142590', '2015-07-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-3' AND c.academic_year = '2024-2025';

-- Élève 382: D200042901
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200042901@tarl.ma', 'D200042901', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200042901', '2016-03-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 383: D201041085
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201041085@tarl.ma', 'D201041085', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201041085', '2014-12-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 384: D202062415
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202062415@tarl.ma', 'D202062415', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202062415', '2016-08-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 385: D203151925
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203151925@tarl.ma', 'D203151925', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203151925', '2016-06-22', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 386: D204043518
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204043518@tarl.ma', 'D204043518', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204043518', '2016-10-03', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 387: D204151926
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204151926@tarl.ma', 'D204151926', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204151926', '2016-11-07', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 388: D207041124
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207041124@tarl.ma', 'D207041124', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207041124', '2016-04-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 389: D209142837
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209142837@tarl.ma', 'D209142837', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209142837', '2016-08-28', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 390: D210029619
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029619@tarl.ma', 'D210029619', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029619', '2015-11-08', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 391: D212029609
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029609@tarl.ma', 'D212029609', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029609', '2014-08-27', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 392: D212093876
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212093876@tarl.ma', 'D212093876', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212093876', '2016-06-03', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 393: D212156095
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212156095@tarl.ma', 'D212156095', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212156095', '2017-01-31', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 394: D216044094
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216044094@tarl.ma', 'D216044094', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216044094', '2016-09-16', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 395: D217029600
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217029600@tarl.ma', 'D217029600', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217029600', '2015-05-15', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 396: D220078357
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D220078357@tarl.ma', 'D220078357', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D220078357', '2016-08-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 397: D221021880
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221021880@tarl.ma', 'D221021880', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221021880', '2016-07-28', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 398: D221087512
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D221087512@tarl.ma', 'D221087512', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D221087512', '2016-10-07', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 399: D222039601
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222039601@tarl.ma', 'D222039601', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222039601', '2016-06-24', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 400: D222083551
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D222083551@tarl.ma', 'D222083551', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D222083551', '2017-01-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 401: D223006208
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223006208@tarl.ma', 'D223006208', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223006208', '2016-12-14', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 402: D223039591
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223039591@tarl.ma', 'D223039591', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223039591', '2016-05-05', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 403: D223039622
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223039622@tarl.ma', 'D223039622', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223039622', '2016-05-31', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 404: D223067535
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D223067535@tarl.ma', 'D223067535', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D223067535', '2016-05-01', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 405: D224006148
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224006148@tarl.ma', 'D224006148', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224006148', '2016-05-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 406: D224039596
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D224039596@tarl.ma', 'D224039596', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D224039596', '2016-12-09', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 407: D225097231
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D225097231@tarl.ma', 'D225097231', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D225097231', '2016-06-11', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 408: D226027266
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226027266@tarl.ma', 'D226027266', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226027266', '2016-08-22', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 409: D226039623
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226039623@tarl.ma', 'D226039623', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226039623', '2016-02-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 410: D226061077
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D226061077@tarl.ma', 'D226061077', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D226061077', '2017-01-18', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 411: D227037946
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D227037946@tarl.ma', 'D227037946', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D227037946', '2016-05-13', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 412: D228038496
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228038496@tarl.ma', 'D228038496', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228038496', '2015-03-30', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 413: D228039615
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D228039615@tarl.ma', 'D228039615', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D228039615', '2016-05-30', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 414: D229026631
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229026631@tarl.ma', 'D229026631', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229026631', '2016-05-21', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 415: D229037800
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229037800@tarl.ma', 'D229037800', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229037800', '2016-11-06', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 416: D229039594
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D229039594@tarl.ma', 'D229039594', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D229039594', '2016-06-22', 'CE3', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '3APG-4' AND c.academic_year = '2024-2025';

-- Élève 417: D191101309
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191101309@tarl.ma', 'D191101309', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191101309', '2016-01-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 418: D191104707
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191104707@tarl.ma', 'D191104707', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191104707', '2015-05-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 419: D192089328
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192089328@tarl.ma', 'D192089328', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192089328', '2015-11-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 420: D204122729
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204122729@tarl.ma', 'D204122729', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204122729', '2015-07-25', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 421: D193115652
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193115652@tarl.ma', 'D193115652', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193115652', '2015-12-04', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 422: D195061250
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061250@tarl.ma', 'D195061250', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061250', '2015-07-09', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 423: D196156419
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196156419@tarl.ma', 'D196156419', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196156419', '2014-10-30', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 424: D197091539
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197091539@tarl.ma', 'D197091539', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197091539', '2015-07-12', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 425: D199061241
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199061241@tarl.ma', 'D199061241', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199061241', '2015-10-15', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 426: D202007151
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202007151@tarl.ma', 'D202007151', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202007151', '2016-01-17', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 427: D202061110
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202061110@tarl.ma', 'D202061110', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202061110', '2015-03-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 428: D203062621
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203062621@tarl.ma', 'D203062621', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203062621', '2015-09-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 429: D206000988
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206000988@tarl.ma', 'D206000988', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206000988', '2015-02-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 430: D206102354
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206102354@tarl.ma', 'D206102354', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206102354', '2014-12-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 431: D210015591
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210015591@tarl.ma', 'D210015591', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210015591', '2015-08-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 432: D210029625
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029625@tarl.ma', 'D210029625', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029625', '2015-07-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 433: D210061166
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210061166@tarl.ma', 'D210061166', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210061166', '2014-09-29', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 434: D211010655
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211010655@tarl.ma', 'D211010655', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211010655', '2015-08-27', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 435: D211029611
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211029611@tarl.ma', 'D211029611', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211029611', '2015-04-09', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 436: D211029640
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211029640@tarl.ma', 'D211029640', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211029640', '2015-01-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 437: D211029662
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211029662@tarl.ma', 'D211029662', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211029662', '2015-07-17', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 438: D211054934
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211054934@tarl.ma', 'D211054934', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211054934', '2015-06-04', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 439: D212029601
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029601@tarl.ma', 'D212029601', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029601', '2015-07-27', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 440: D212075782
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212075782@tarl.ma', 'D212075782', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212075782', '2015-10-22', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 441: D215016859
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215016859@tarl.ma', 'D215016859', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215016859', '2015-07-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 442: D215027100
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215027100@tarl.ma', 'D215027100', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215027100', '2015-06-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 443: D215029613
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029613@tarl.ma', 'D215029613', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029613', '2015-06-26', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 444: D215102957
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215102957@tarl.ma', 'D215102957', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215102957', '2015-03-04', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 445: D216029623
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216029623@tarl.ma', 'D216029623', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216029623', '2015-02-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 446: D216044874
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216044874@tarl.ma', 'D216044874', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216044874', '2015-10-10', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 447: D216109514
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216109514@tarl.ma', 'D216109514', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216109514', '2015-09-05', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 448: D217012733
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217012733@tarl.ma', 'D217012733', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217012733', '2015-09-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 449: D217029608
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217029608@tarl.ma', 'D217029608', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217029608', '2015-09-15', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 450: D218021907
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218021907@tarl.ma', 'D218021907', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218021907', '2014-06-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 451: D209013685
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209013685@tarl.ma', 'D209013685', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209013685', '2015-01-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-1' AND c.academic_year = '2024-2025';

-- Élève 452: D195061243
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061243@tarl.ma', 'D195061243', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061243', '2015-06-16', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 453: D195061249
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061249@tarl.ma', 'D195061249', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061249', '2015-10-03', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 454: D195061260
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061260@tarl.ma', 'D195061260', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061260', '2015-04-25', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 455: D196083268
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196083268@tarl.ma', 'D196083268', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196083268', '2015-12-09', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 456: D198089300
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198089300@tarl.ma', 'D198089300', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198089300', '2015-08-10', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 457: D199061242
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199061242@tarl.ma', 'D199061242', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199061242', '2015-07-22', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 458: D199089295
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199089295@tarl.ma', 'D199089295', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199089295', '2015-09-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 459: D200151954
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200151954@tarl.ma', 'D200151954', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200151954', '2015-12-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 460: D201113990
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201113990@tarl.ma', 'D201113990', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201113990', '2015-12-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 461: D202008231
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202008231@tarl.ma', 'D202008231', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202008231', '2015-02-06', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 462: D202012661
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202012661@tarl.ma', 'D202012661', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202012661', '2015-08-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 463: D202146133
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202146133@tarl.ma', 'D202146133', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202146133', '2015-08-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 464: D203062620
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203062620@tarl.ma', 'D203062620', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203062620', '2015-12-02', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 465: D204037023
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037023@tarl.ma', 'D204037023', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037023', '2014-12-29', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 466: D206068354
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206068354@tarl.ma', 'D206068354', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206068354', '2016-01-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 467: D208015657
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208015657@tarl.ma', 'D208015657', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208015657', '2015-08-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 468: D209022213
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209022213@tarl.ma', 'D209022213', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209022213', '2015-04-14', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 469: D210029599
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029599@tarl.ma', 'D210029599', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029599', '2015-05-12', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 470: D211086864
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211086864@tarl.ma', 'D211086864', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211086864', '2015-05-01', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 471: D212029618
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029618@tarl.ma', 'D212029618', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029618', '2015-10-18', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 472: D212087376
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212087376@tarl.ma', 'D212087376', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212087376', '2016-02-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 473: D213029620
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213029620@tarl.ma', 'D213029620', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213029620', '2015-08-16', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 474: D213029621
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213029621@tarl.ma', 'D213029621', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213029621', '2015-07-17', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 475: D213029635
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213029635@tarl.ma', 'D213029635', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213029635', '2015-06-08', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 476: D214013063
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214013063@tarl.ma', 'D214013063', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214013063', '2015-09-10', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 477: D214029630
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214029630@tarl.ma', 'D214029630', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214029630', '2015-07-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 478: D215029603
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029603@tarl.ma', 'D215029603', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029603', '2015-05-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 479: D215029654
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029654@tarl.ma', 'D215029654', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029654', '2015-10-31', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 480: D215060180
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215060180@tarl.ma', 'D215060180', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215060180', '2015-09-03', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 481: D216029617
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216029617@tarl.ma', 'D216029617', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216029617', '2015-08-26', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 482: D217029624
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217029624@tarl.ma', 'D217029624', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217029624', '2015-09-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 483: D217061173
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217061173@tarl.ma', 'D217061173', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217061173', '2016-02-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 484: D217068141
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217068141@tarl.ma', 'D217068141', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217068141', '2015-09-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 485: D217071841
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D217071841@tarl.ma', 'D217071841', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D217071841', '2016-02-27', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 486: D218065313
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218065313@tarl.ma', 'D218065313', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218065313', '2015-01-14', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 487: D218096416
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218096416@tarl.ma', 'D218096416', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218096416', '2015-06-16', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 488: D219029607
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219029607@tarl.ma', 'D219029607', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219029607', '2015-04-04', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-2' AND c.academic_year = '2024-2025';

-- Élève 489: D191156859
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191156859@tarl.ma', 'D191156859', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191156859', '2015-10-12', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 490: D192089327
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192089327@tarl.ma', 'D192089327', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192089327', '2015-11-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 491: D192089329
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192089329@tarl.ma', 'D192089329', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192089329', '2015-08-05', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 492: D194081633
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194081633@tarl.ma', 'D194081633', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194081633', '2014-09-30', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 493: D195061252
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061252@tarl.ma', 'D195061252', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061252', '2015-08-06', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 494: D195061259
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061259@tarl.ma', 'D195061259', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061259', '2015-04-24', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 495: D196004646
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196004646@tarl.ma', 'D196004646', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196004646', '2015-03-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 496: D199156860
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199156860@tarl.ma', 'D199156860', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199156860', '2015-11-26', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 497: D200008066
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200008066@tarl.ma', 'D200008066', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200008066', '2015-07-24', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 498: D200022207
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200022207@tarl.ma', 'D200022207', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200022207', '2015-05-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 499: D200068363
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200068363@tarl.ma', 'D200068363', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200068363', '2016-01-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 500: D201139318
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201139318@tarl.ma', 'D201139318', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201139318', '2012-11-30', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 501: D202062597
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202062597@tarl.ma', 'D202062597', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202062597', '2015-12-17', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 502: D202164229
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202164229@tarl.ma', 'D202164229', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202164229', '2015-03-08', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 503: D203004957
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203004957@tarl.ma', 'D203004957', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203004957', '2015-07-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 504: D203112960
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203112960@tarl.ma', 'D203112960', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203112960', '2015-11-23', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 505: D203139316
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203139316@tarl.ma', 'D203139316', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203139316', '2015-11-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 506: D204108169
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204108169@tarl.ma', 'D204108169', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204108169', '2015-08-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 507: D204139383
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204139383@tarl.ma', 'D204139383', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204139383', '2015-04-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 508: D205037007
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205037007@tarl.ma', 'D205037007', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205037007', '2014-07-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 509: D209146686
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209146686@tarl.ma', 'D209146686', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209146686', '2015-07-16', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 510: D210029629
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029629@tarl.ma', 'D210029629', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029629', '2015-01-03', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 511: D210029634
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210029634@tarl.ma', 'D210029634', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210029634', '2015-11-02', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 512: D211060666
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211060666@tarl.ma', 'D211060666', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211060666', '2015-06-23', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 513: D212013288
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212013288@tarl.ma', 'D212013288', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212013288', '2015-10-06', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 514: D212132593
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212132593@tarl.ma', 'D212132593', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212132593', '2015-05-07', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 515: D213062910
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213062910@tarl.ma', 'D213062910', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213062910', '2015-07-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 516: D214030026
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214030026@tarl.ma', 'D214030026', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214030026', '2014-12-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 517: D214078225
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214078225@tarl.ma', 'D214078225', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214078225', '2016-02-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 518: D215029597
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029597@tarl.ma', 'D215029597', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029597', '2015-07-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 519: D216059834
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216059834@tarl.ma', 'D216059834', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216059834', '2015-06-06', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 520: D216091356
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216091356@tarl.ma', 'D216091356', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216091356', '2015-11-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 521: D218010659
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218010659@tarl.ma', 'D218010659', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218010659', '2015-08-09', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 522: D219029616
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219029616@tarl.ma', 'D219029616', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219029616', '2015-05-15', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-3' AND c.academic_year = '2024-2025';

-- Élève 523: D191082804
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191082804@tarl.ma', 'D191082804', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191082804', '2014-09-23', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 524: D191156858
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191156858@tarl.ma', 'D191156858', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191156858', '2015-06-09', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 525: D195061244
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061244@tarl.ma', 'D195061244', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061244', '2015-03-28', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 526: D195061248
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061248@tarl.ma', 'D195061248', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061248', '2015-08-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 527: D195061257
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061257@tarl.ma', 'D195061257', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061257', '2015-07-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 528: D200151612
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D200151612@tarl.ma', 'D200151612', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D200151612', '2015-08-02', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 529: D201013556
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201013556@tarl.ma', 'D201013556', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201013556', '2016-01-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 530: D203043267
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203043267@tarl.ma', 'D203043267', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203043267', '2015-12-02', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 531: D204140635
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204140635@tarl.ma', 'D204140635', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204140635', '2015-08-05', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 532: D205093351
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205093351@tarl.ma', 'D205093351', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205093351', '2015-06-04', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 533: D205122655
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205122655@tarl.ma', 'D205122655', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205122655', '2015-12-30', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 534: D205139382
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205139382@tarl.ma', 'D205139382', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205139382', '2015-08-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 535: D206000990
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206000990@tarl.ma', 'D206000990', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206000990', '2015-01-26', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 536: D206073114
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206073114@tarl.ma', 'D206073114', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206073114', '2015-03-06', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 537: D208108223
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208108223@tarl.ma', 'D208108223', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208108223', '2016-01-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 538: D210061215
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210061215@tarl.ma', 'D210061215', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210061215', '2015-12-20', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 539: D210086149
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D210086149@tarl.ma', 'D210086149', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D210086149', '2014-08-29', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 540: D211010656
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211010656@tarl.ma', 'D211010656', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211010656', '2015-07-19', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 541: D211061139
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D211061139@tarl.ma', 'D211061139', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D211061139', '2016-03-15', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 542: D212074499
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212074499@tarl.ma', 'D212074499', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212074499', '2015-07-02', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 543: D213000041
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213000041@tarl.ma', 'D213000041', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213000041', '2015-09-22', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 544: D213091351
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D213091351@tarl.ma', 'D213091351', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D213091351', '2015-12-15', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 545: D215029612
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215029612@tarl.ma', 'D215029612', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215029612', '2015-08-08', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 546: D215089302
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215089302@tarl.ma', 'D215089302', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215089302', '2016-02-06', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 547: D215100990
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D215100990@tarl.ma', 'D215100990', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D215100990', '2015-07-08', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 548: D216029604
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D216029604@tarl.ma', 'D216029604', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D216029604', '2015-06-11', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 549: D218061132
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218061132@tarl.ma', 'D218061132', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218061132', '2015-08-16', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 550: D218061145
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D218061145@tarl.ma', 'D218061145', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D218061145', '2015-01-08', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 551: D219029596
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219029596@tarl.ma', 'D219029596', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219029596', '2014-11-14', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 552: D219029663
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D219029663@tarl.ma', 'D219029663', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D219029663', '2015-02-21', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 553: D214036826
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D214036826@tarl.ma', 'D214036826', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D214036826', '2016-01-13', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 554: D212029595
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D212029595@tarl.ma', 'D212029595', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D212029595', '2015-08-30', 'CE4', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '4APG-4' AND c.academic_year = '2024-2025';

-- Élève 555: D197009672
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009672@tarl.ma', 'D197009672', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009672', '2013-12-11', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 556: D188082804
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D188082804@tarl.ma', 'D188082804', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D188082804', '2012-10-08', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 557: D190061265
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190061265@tarl.ma', 'D190061265', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190061265', '2014-11-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 558: D190061268
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190061268@tarl.ma', 'D190061268', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190061268', '2014-05-01', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 559: D190115109
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190115109@tarl.ma', 'D190115109', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190115109', '2014-01-02', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 560: D191080698
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191080698@tarl.ma', 'D191080698', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191080698', '2014-03-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 561: D191093114
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191093114@tarl.ma', 'D191093114', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191093114', '2015-01-08', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 562: D193110350
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193110350@tarl.ma', 'D193110350', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193110350', '2014-07-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 563: D196061293
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196061293@tarl.ma', 'D196061293', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196061293', '2014-07-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 564: D196110447
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196110447@tarl.ma', 'D196110447', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196110447', '2015-03-09', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 565: D201045577
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201045577@tarl.ma', 'D201045577', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201045577', '2014-11-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 566: D202037001
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202037001@tarl.ma', 'D202037001', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202037001', '2014-03-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 567: D202037005
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202037005@tarl.ma', 'D202037005', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202037005', '2014-04-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 568: D203037030
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037030@tarl.ma', 'D203037030', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037030', '2014-01-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 569: D203037032
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037032@tarl.ma', 'D203037032', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037032', '2015-01-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 570: D203037033
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037033@tarl.ma', 'D203037033', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037033', '2014-11-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 571: D203037044
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037044@tarl.ma', 'D203037044', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037044', '2014-09-23', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 572: D203037045
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037045@tarl.ma', 'D203037045', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037045', '2014-11-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 573: D204037015
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037015@tarl.ma', 'D204037015', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037015', '2014-07-14', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 574: D204037017
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037017@tarl.ma', 'D204037017', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037017', '2014-06-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 575: D204037024
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037024@tarl.ma', 'D204037024', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037024', '2014-11-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 576: D204037046
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037046@tarl.ma', 'D204037046', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037046', '2014-06-13', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 577: D204037047
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037047@tarl.ma', 'D204037047', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037047', '2014-09-18', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 578: D204037055
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037055@tarl.ma', 'D204037055', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037055', '2014-11-17', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 579: D204037060
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037060@tarl.ma', 'D204037060', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037060', '2014-01-17', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 580: D204091207
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204091207@tarl.ma', 'D204091207', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204091207', '2014-12-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 581: D205034391
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205034391@tarl.ma', 'D205034391', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205034391', '2014-06-20', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 582: D205037009
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205037009@tarl.ma', 'D205037009', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205037009', '2014-03-19', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 583: D205040990
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205040990@tarl.ma', 'D205040990', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205040990', '2014-06-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 584: D205054404
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205054404@tarl.ma', 'D205054404', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205054404', '2015-03-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 585: D205117864
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205117864@tarl.ma', 'D205117864', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205117864', '2014-07-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 586: D206040992
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206040992@tarl.ma', 'D206040992', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206040992', '2015-02-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 587: D208097428
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208097428@tarl.ma', 'D208097428', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208097428', '2014-12-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 588: D209041090
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209041090@tarl.ma', 'D209041090', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209041090', '2014-10-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 589: D209102318
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209102318@tarl.ma', 'D209102318', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209102318', '2014-02-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 590: D203075017
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203075017@tarl.ma', 'D203075017', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203075017', '2014-09-13', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 591: D202006728
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202006728@tarl.ma', 'D202006728', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202006728', '2014-11-15', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-1' AND c.academic_year = '2024-2025';

-- Élève 592: D209148946
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209148946@tarl.ma', 'D209148946', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209148946', '2014-02-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 593: D190061267
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190061267@tarl.ma', 'D190061267', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190061267', '2014-05-23', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 594: D190061273
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190061273@tarl.ma', 'D190061273', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190061273', '2014-05-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 595: D190123376
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190123376@tarl.ma', 'D190123376', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190123376', '2014-12-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 596: D191061294
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191061294@tarl.ma', 'D191061294', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191061294', '2014-10-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 597: D191110426
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191110426@tarl.ma', 'D191110426', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191110426', '2014-12-19', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 598: D192061289
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192061289@tarl.ma', 'D192061289', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192061289', '2014-07-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 599: D193097761
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193097761@tarl.ma', 'D193097761', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193097761', '2014-06-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 600: D193149941
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193149941@tarl.ma', 'D193149941', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193149941', '2014-09-18', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 601: D195046442
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195046442@tarl.ma', 'D195046442', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195046442', '2014-02-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 602: D196061295
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196061295@tarl.ma', 'D196061295', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196061295', '2014-10-11', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 603: D197009689
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009689@tarl.ma', 'D197009689', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009689', '2013-03-04', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 604: D198061297
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198061297@tarl.ma', 'D198061297', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198061297', '2014-06-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 605: D199080740
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199080740@tarl.ma', 'D199080740', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199080740', '2014-03-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 606: D201041002
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201041002@tarl.ma', 'D201041002', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201041002', '2014-11-01', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 607: D201098159
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201098159@tarl.ma', 'D201098159', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201098159', '2014-04-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 608: D202033177
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202033177@tarl.ma', 'D202033177', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202033177', '2014-09-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 609: D202036998
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202036998@tarl.ma', 'D202036998', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202036998', '2014-07-15', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 610: D202041089
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202041089@tarl.ma', 'D202041089', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202041089', '2014-03-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 611: D202060806
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202060806@tarl.ma', 'D202060806', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202060806', '2014-10-23', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 612: D203037028
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037028@tarl.ma', 'D203037028', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037028', '2014-02-06', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 613: D203037034
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037034@tarl.ma', 'D203037034', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037034', '2014-05-06', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 614: D203040997
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203040997@tarl.ma', 'D203040997', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203040997', '2014-05-25', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 615: D204037013
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037013@tarl.ma', 'D204037013', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037013', '2014-05-18', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 616: D204037025
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037025@tarl.ma', 'D204037025', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037025', '2014-02-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 617: D204037026
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037026@tarl.ma', 'D204037026', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037026', '2014-06-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 618: D204037037
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037037@tarl.ma', 'D204037037', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037037', '2014-07-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 619: D204037040
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037040@tarl.ma', 'D204037040', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037040', '2015-02-25', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 620: D204037052
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037052@tarl.ma', 'D204037052', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037052', '2014-06-03', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 621: D204037056
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037056@tarl.ma', 'D204037056', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037056', '2014-05-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 622: D204037062
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037062@tarl.ma', 'D204037062', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037062', '2014-06-14', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 623: D204040999
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204040999@tarl.ma', 'D204040999', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204040999', '2014-02-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 624: D204047676
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204047676@tarl.ma', 'D204047676', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204047676', '2014-11-05', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 625: D208048986
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208048986@tarl.ma', 'D208048986', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208048986', '2014-09-30', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 626: D209097296
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209097296@tarl.ma', 'D209097296', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209097296', '2014-12-25', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-2' AND c.academic_year = '2024-2025';

-- Élève 627: D205086784
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205086784@tarl.ma', 'D205086784', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205086784', '2014-04-30', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 628: D180107814
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D180107814@tarl.ma', 'D180107814', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D180107814', '2013-11-20', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 629: D190061276
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190061276@tarl.ma', 'D190061276', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190061276', '2014-07-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 630: D190061296
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190061296@tarl.ma', 'D190061296', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190061296', '2014-12-29', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 631: D190115311
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190115311@tarl.ma', 'D190115311', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190115311', '2013-04-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 632: D192156420
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192156420@tarl.ma', 'D192156420', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192156420', '2014-06-01', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 633: D193120202
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193120202@tarl.ma', 'D193120202', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193120202', '2014-02-25', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 634: D193156335
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193156335@tarl.ma', 'D193156335', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193156335', '2012-05-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 635: D194080753
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194080753@tarl.ma', 'D194080753', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194080753', '2014-01-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 636: D194104711
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194104711@tarl.ma', 'D194104711', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194104711', '2014-11-08', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 637: D194120209
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194120209@tarl.ma', 'D194120209', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194120209', '2014-11-30', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 638: D195061298
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195061298@tarl.ma', 'D195061298', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195061298', '2014-12-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 639: D199130244
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199130244@tarl.ma', 'D199130244', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199130244', '2014-02-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 640: D201036996
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201036996@tarl.ma', 'D201036996', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201036996', '2014-05-29', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 641: D202004838
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202004838@tarl.ma', 'D202004838', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202004838', '2014-11-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 642: D202112168
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202112168@tarl.ma', 'D202112168', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202112168', '2015-03-18', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 643: D203037031
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037031@tarl.ma', 'D203037031', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037031', '2014-07-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 644: D203037035
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037035@tarl.ma', 'D203037035', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037035', '2014-11-30', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 645: D204037012
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037012@tarl.ma', 'D204037012', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037012', '2014-06-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 646: D204037014
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037014@tarl.ma', 'D204037014', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037014', '2014-07-31', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 647: D204037018
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037018@tarl.ma', 'D204037018', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037018', '2014-10-13', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 648: D204037041
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037041@tarl.ma', 'D204037041', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037041', '2014-08-29', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 649: D204037043
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037043@tarl.ma', 'D204037043', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037043', '2014-08-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 650: D205037006
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205037006@tarl.ma', 'D205037006', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205037006', '2014-11-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 651: D204037051
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037051@tarl.ma', 'D204037051', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037051', '2014-12-05', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 652: D204037057
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037057@tarl.ma', 'D204037057', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037057', '2014-07-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 653: D204037058
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037058@tarl.ma', 'D204037058', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037058', '2014-12-25', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 654: D204037059
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037059@tarl.ma', 'D204037059', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037059', '2014-09-09', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 655: D204040994
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204040994@tarl.ma', 'D204040994', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204040994', '2014-09-05', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 656: D205037010
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205037010@tarl.ma', 'D205037010', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205037010', '2014-04-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 657: D205037011
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205037011@tarl.ma', 'D205037011', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205037011', '2014-07-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 658: D206041092
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D206041092@tarl.ma', 'D206041092', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D206041092', '2014-10-08', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 659: D208068307
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208068307@tarl.ma', 'D208068307', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208068307', '2015-01-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 660: D209041001
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209041001@tarl.ma', 'D209041001', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209041001', '2014-07-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 661: D209086817
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D209086817@tarl.ma', 'D209086817', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D209086817', '2014-08-01', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 662: D238140292
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D238140292@tarl.ma', 'D238140292', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D238140292', '2014-02-01', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-3' AND c.academic_year = '2024-2025';

-- Élève 663: D201121334
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D201121334@tarl.ma', 'D201121334', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D201121334', '2014-08-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 664: D180099906
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D180099906@tarl.ma', 'D180099906', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D180099906', '2014-05-12', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 665: D192110355
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192110355@tarl.ma', 'D192110355', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192110355', '2014-08-11', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 666: D193061290
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193061290@tarl.ma', 'D193061290', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193061290', '2014-12-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 667: D193080743
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193080743@tarl.ma', 'D193080743', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193080743', '2014-03-21', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 668: D194110352
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194110352@tarl.ma', 'D194110352', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194110352', '2014-07-31', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 669: D198061291
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198061291@tarl.ma', 'D198061291', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198061291', '2014-10-23', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 670: D202036999
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202036999@tarl.ma', 'D202036999', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202036999', '2014-10-13', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 671: D202037000
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202037000@tarl.ma', 'D202037000', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202037000', '2013-08-03', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 672: D202037002
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202037002@tarl.ma', 'D202037002', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202037002', '2014-10-25', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 673: D196054619
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196054619@tarl.ma', 'D196054619', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196054619', '2013-06-04', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 674: D202041096
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202041096@tarl.ma', 'D202041096', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202041096', '2014-08-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 675: D202077553
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202077553@tarl.ma', 'D202077553', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202077553', '2014-11-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 676: D202116062
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D202116062@tarl.ma', 'D202116062', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D202116062', '2014-08-15', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 677: D203037029
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203037029@tarl.ma', 'D203037029', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203037029', '2015-03-05', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 678: D203086844
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D203086844@tarl.ma', 'D203086844', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D203086844', '2014-12-18', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 679: D204037016
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037016@tarl.ma', 'D204037016', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037016', '2014-07-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 680: D204037021
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037021@tarl.ma', 'D204037021', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037021', '2014-08-27', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 681: D204037022
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037022@tarl.ma', 'D204037022', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037022', '2014-10-10', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 682: D204037038
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037038@tarl.ma', 'D204037038', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037038', '2014-01-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 683: D204037039
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037039@tarl.ma', 'D204037039', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037039', '2014-05-16', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 684: D204037048
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037048@tarl.ma', 'D204037048', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037048', '2014-05-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 685: D204037053
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037053@tarl.ma', 'D204037053', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037053', '2014-04-07', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 686: D204037061
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037061@tarl.ma', 'D204037061', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037061', '2014-03-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 687: D204037063
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037063@tarl.ma', 'D204037063', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037063', '2014-09-06', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 688: D204040988
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204040988@tarl.ma', 'D204040988', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204040988', '2014-04-26', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 689: D205037008
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205037008@tarl.ma', 'D205037008', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205037008', '2014-06-18', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 690: D205046355
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205046355@tarl.ma', 'D205046355', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205046355', '2015-01-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 691: D205080770
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D205080770@tarl.ma', 'D205080770', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D205080770', '2014-11-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 692: D207040213
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207040213@tarl.ma', 'D207040213', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207040213', '2015-03-22', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 693: D207047313
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D207047313@tarl.ma', 'D207047313', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D207047313', '2014-05-17', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 694: D208040987
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D208040987@tarl.ma', 'D208040987', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D208040987', '2014-11-28', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 695: D204037020
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D204037020@tarl.ma', 'D204037020', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D204037020', '2014-09-24', 'CE5', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '5APG-4' AND c.academic_year = '2024-2025';

-- Élève 696: D187097524
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D187097524@tarl.ma', 'D187097524', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D187097524', '2013-03-27', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 697: D182012338
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D182012338@tarl.ma', 'D182012338', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D182012338', '2012-10-30', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 698: D183012397
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D183012397@tarl.ma', 'D183012397', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D183012397', '2012-08-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 699: D183073159
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D183073159@tarl.ma', 'D183073159', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D183073159', '2012-06-27', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 700: D186107841
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186107841@tarl.ma', 'D186107841', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186107841', '2013-05-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 701: D187012404
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D187012404@tarl.ma', 'D187012404', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D187012404', '2011-09-14', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 702: D187097491
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D187097491@tarl.ma', 'D187097491', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D187097491', '2013-07-23', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 703: D190009667
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190009667@tarl.ma', 'D190009667', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190009667', '2013-03-02', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 704: D190072926
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190072926@tarl.ma', 'D190072926', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190072926', '2013-03-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 705: D190077218
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190077218@tarl.ma', 'D190077218', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190077218', '2014-02-07', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 706: D190082694
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190082694@tarl.ma', 'D190082694', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190082694', '2013-05-25', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 707: D190082734
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190082734@tarl.ma', 'D190082734', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190082734', '2013-11-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 708: D190092282
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190092282@tarl.ma', 'D190092282', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190092282', '2013-10-22', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 709: D191009732
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009732@tarl.ma', 'D191009732', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009732', '2013-06-21', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 710: D191065106
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191065106@tarl.ma', 'D191065106', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191065106', '2014-01-26', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 711: D191111189
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191111189@tarl.ma', 'D191111189', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191111189', '2014-03-04', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 712: D194009720
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009720@tarl.ma', 'D194009720', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009720', '2013-06-22', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 713: D194009722
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009722@tarl.ma', 'D194009722', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009722', '2013-04-16', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 714: D194009784
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009784@tarl.ma', 'D194009784', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009784', '2014-01-31', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 715: D195009679
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009679@tarl.ma', 'D195009679', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009679', '2013-08-30', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 716: D195009693
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009693@tarl.ma', 'D195009693', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009693', '2013-09-25', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 717: D195020629
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195020629@tarl.ma', 'D195020629', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195020629', '2013-11-06', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 718: D195082700
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195082700@tarl.ma', 'D195082700', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195082700', '2013-06-05', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 719: D196009698
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009698@tarl.ma', 'D196009698', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009698', '2013-05-28', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 720: D196009705
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009705@tarl.ma', 'D196009705', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009705', '2013-10-09', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 721: D196011650
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196011650@tarl.ma', 'D196011650', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196011650', '2014-02-20', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 722: D197009674
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009674@tarl.ma', 'D197009674', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009674', '2013-03-26', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 723: D197009692
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009692@tarl.ma', 'D197009692', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009692', '2013-01-19', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 724: D198009733
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198009733@tarl.ma', 'D198009733', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198009733', '2013-10-16', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 725: D199009653
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199009653@tarl.ma', 'D199009653', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199009653', '2013-11-26', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 726: D199056637
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199056637@tarl.ma', 'D199056637', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199056637', '2013-04-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 727: D193009893
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193009893@tarl.ma', 'D193009893', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193009893', '2014-01-09', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 728: D192011648
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192011648@tarl.ma', 'D192011648', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192011648', '2013-06-20', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-1' AND c.academic_year = '2024-2025';

-- Élève 729: D181077438
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D181077438@tarl.ma', 'D181077438', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D181077438', '2013-01-25', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 730: D182120393
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D182120393@tarl.ma', 'D182120393', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D182120393', '2013-07-15', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 731: D182121194
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D182121194@tarl.ma', 'D182121194', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D182121194', '2013-08-01', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 732: D185127190
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D185127190@tarl.ma', 'D185127190', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D185127190', '2013-09-28', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 733: D186097441
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186097441@tarl.ma', 'D186097441', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186097441', '2013-08-03', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 734: D186097540
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186097540@tarl.ma', 'D186097540', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186097540', '2013-11-17', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 735: D186107832
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186107832@tarl.ma', 'D186107832', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186107832', '2013-07-22', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 736: D186107838
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186107838@tarl.ma', 'D186107838', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186107838', '2013-09-01', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 737: D190009664
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190009664@tarl.ma', 'D190009664', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190009664', '2013-08-27', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 738: D190009676
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190009676@tarl.ma', 'D190009676', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190009676', '2013-11-21', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 739: D192009723
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D192009723@tarl.ma', 'D192009723', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D192009723', '2013-10-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 740: D193009657
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193009657@tarl.ma', 'D193009657', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193009657', '2013-06-29', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 741: D194009783
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009783@tarl.ma', 'D194009783', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009783', '2014-01-18', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 742: D194082660
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194082660@tarl.ma', 'D194082660', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194082660', '2013-12-25', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 743: D195009696
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009696@tarl.ma', 'D195009696', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009696', '2013-09-14', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 744: D195009699
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009699@tarl.ma', 'D195009699', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009699', '2013-01-09', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 745: D195009706
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009706@tarl.ma', 'D195009706', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009706', '2013-02-14', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 746: D195009709
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009709@tarl.ma', 'D195009709', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009709', '2013-09-23', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 747: D195009712
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009712@tarl.ma', 'D195009712', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009712', '2013-08-06', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 748: D195009715
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009715@tarl.ma', 'D195009715', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009715', '2013-12-24', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 749: D196009660
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009660@tarl.ma', 'D196009660', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009660', '2013-12-29', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 750: D196009683
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009683@tarl.ma', 'D196009683', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009683', '2013-11-18', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 751: D196009717
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009717@tarl.ma', 'D196009717', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009717', '2013-10-06', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 752: D197009710
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009710@tarl.ma', 'D197009710', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009710', '2013-08-04', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 753: D197082657
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197082657@tarl.ma', 'D197082657', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197082657', '2013-07-28', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 754: D198009726
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198009726@tarl.ma', 'D198009726', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198009726', '2013-07-09', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 755: D198009735
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198009735@tarl.ma', 'D198009735', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198009735', '2013-01-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 756: D198082735
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198082735@tarl.ma', 'D198082735', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198082735', '2014-02-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 757: D199009651
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199009651@tarl.ma', 'D199009651', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199009651', '2014-03-01', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 758: D199009779
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199009779@tarl.ma', 'D199009779', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199009779', '2013-12-01', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 759: D191009665
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009665@tarl.ma', 'D191009665', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009665', '2013-11-17', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 760: D196082658
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196082658@tarl.ma', 'D196082658', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196082658', '2013-07-28', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 761: D182107811
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D182107811@tarl.ma', 'D182107811', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D182107811', '2013-04-29', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 762: D196009697
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009697@tarl.ma', 'D196009697', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009697', '2013-12-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-2' AND c.academic_year = '2024-2025';

-- Élève 763: D180087229
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D180087229@tarl.ma', 'D180087229', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D180087229', '2012-10-05', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 764: D186012406
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186012406@tarl.ma', 'D186012406', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186012406', '2012-09-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 765: D186107836
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186107836@tarl.ma', 'D186107836', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186107836', '2013-04-17', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 766: D186107839
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186107839@tarl.ma', 'D186107839', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186107839', '2013-04-18', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 767: D187084787
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D187084787@tarl.ma', 'D187084787', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D187084787', '2011-06-27', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 768: D187097434
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D187097434@tarl.ma', 'D187097434', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D187097434', '2013-06-21', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 769: D190009668
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190009668@tarl.ma', 'D190009668', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190009668', '2013-11-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 770: D190009719
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190009719@tarl.ma', 'D190009719', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190009719', '2013-06-06', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 771: D190082681
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190082681@tarl.ma', 'D190082681', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190082681', '2013-03-18', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 772: D191009662
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009662@tarl.ma', 'D191009662', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009662', '2013-07-25', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 773: D191009681
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009681@tarl.ma', 'D191009681', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009681', '2013-08-15', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 774: D191009711
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009711@tarl.ma', 'D191009711', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009711', '2013-10-22', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 775: D191009727
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009727@tarl.ma', 'D191009727', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009727', '2013-10-20', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 776: D193009670
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193009670@tarl.ma', 'D193009670', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193009670', '2013-10-28', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 777: D193009702
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193009702@tarl.ma', 'D193009702', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193009702', '2013-02-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 778: D193103519
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193103519@tarl.ma', 'D193103519', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193103519', '2014-03-14', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 779: D194006839
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194006839@tarl.ma', 'D194006839', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194006839', '2014-01-20', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 780: D195009684
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009684@tarl.ma', 'D195009684', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009684', '2013-04-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 781: D195009686
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009686@tarl.ma', 'D195009686', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009686', '2013-03-31', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 782: D195009708
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009708@tarl.ma', 'D195009708', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009708', '2013-04-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 783: D195009714
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009714@tarl.ma', 'D195009714', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009714', '2013-04-22', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 784: D195084517
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195084517@tarl.ma', 'D195084517', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195084517', '2013-05-01', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 785: D196009701
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009701@tarl.ma', 'D196009701', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009701', '2013-05-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 786: D196011649
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196011649@tarl.ma', 'D196011649', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196011649', '2014-01-21', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 787: D196103508
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196103508@tarl.ma', 'D196103508', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196103508', '2012-11-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 788: D197009687
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009687@tarl.ma', 'D197009687', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009687', '2013-10-09', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 789: D197052021
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197052021@tarl.ma', 'D197052021', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197052021', '2013-03-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 790: D199009673
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199009673@tarl.ma', 'D199009673', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199009673', '2013-05-30', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 791: D199082683
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199082683@tarl.ma', 'D199082683', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199082683', '2013-06-26', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 792: D199090370
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199090370@tarl.ma', 'D199090370', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199090370', '2013-05-17', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 793: D184107826
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D184107826@tarl.ma', 'D184107826', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D184107826', '2013-05-12', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 794: D184076545
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D184076545@tarl.ma', 'D184076545', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D184076545', '2013-02-02', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-3' AND c.academic_year = '2024-2025';

-- Élève 795: D173136105
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D173136105@tarl.ma', 'D173136105', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D173136105', '2013-08-09', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 796: D180086743
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D180086743@tarl.ma', 'D180086743', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D180086743', '2012-12-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 797: D182012409
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D182012409@tarl.ma', 'D182012409', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D182012409', '2012-07-29', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 798: D184084850
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D184084850@tarl.ma', 'D184084850', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D184084850', '2013-08-07', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 799: D184107821
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D184107821@tarl.ma', 'D184107821', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D184107821', '2013-01-13', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 800: D186107844
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D186107844@tarl.ma', 'D186107844', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D186107844', '2013-06-17', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 801: D189087184
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D189087184@tarl.ma', 'D189087184', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D189087184', '2012-11-10', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 802: D189097557
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D189097557@tarl.ma', 'D189097557', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D189097557', '2013-07-15', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 803: D190074547
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190074547@tarl.ma', 'D190074547', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190074547', '2013-12-07', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 804: D190123383
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D190123383@tarl.ma', 'D190123383', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D190123383', '2014-01-17', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 805: D191009666
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009666@tarl.ma', 'D191009666', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009666', '2013-05-13', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 806: D191009781
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191009781@tarl.ma', 'D191009781', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191009781', '2013-10-13', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 807: D191043049
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D191043049@tarl.ma', 'D191043049', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D191043049', '2013-02-05', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 808: D193009658
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193009658@tarl.ma', 'D193009658', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193009658', '2013-01-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 809: D193009703
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193009703@tarl.ma', 'D193009703', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193009703', '2013-12-22', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 810: D193136306
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D193136306@tarl.ma', 'D193136306', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D193136306', '2013-07-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 811: D194009675
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009675@tarl.ma', 'D194009675', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009675', '2013-12-07', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 812: D194009690
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009690@tarl.ma', 'D194009690', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009690', '2013-07-30', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 813: D194009691
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009691@tarl.ma', 'D194009691', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009691', '2013-12-16', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 814: D194009721
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194009721@tarl.ma', 'D194009721', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194009721', '2013-12-05', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 815: D194013860
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194013860@tarl.ma', 'D194013860', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194013860', '2013-06-05', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 816: D194082703
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D194082703@tarl.ma', 'D194082703', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D194082703', '2014-02-18', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 817: D195009695
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009695@tarl.ma', 'D195009695', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009695', '2013-08-30', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 818: D195009730
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D195009730@tarl.ma', 'D195009730', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D195009730', '2013-08-07', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 819: D196009654
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009654@tarl.ma', 'D196009654', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009654', '2013-08-08', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 820: D196009655
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009655@tarl.ma', 'D196009655', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009655', '2013-07-11', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 821: D196009694
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196009694@tarl.ma', 'D196009694', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196009694', '2013-07-03', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 822: D196069802
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D196069802@tarl.ma', 'D196069802', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D196069802', '2014-03-31', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 823: D197009685
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D197009685@tarl.ma', 'D197009685', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D197009685', '2013-06-30', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 824: D198009728
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D198009728@tarl.ma', 'D198009728', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D198009728', '2013-06-04', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 825: D199082673
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D199082673@tarl.ma', 'D199082673', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D199082673', '2014-01-20', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- Élève 826: D184107819
WITH new_user AS (
    INSERT INTO users (email, password, role, is_active, created_at, updated_at)
    VALUES ('D184107819@tarl.ma', 'D184107819', 'STUDENT', true, NOW(), NOW())
    RETURNING id
),
new_student AS (
    INSERT INTO students (user_id, first_name, last_name, date_of_birth, class_level, school, status, created_at, updated_at)
    SELECT id, 'Eleve', 'D184107819', '2013-06-05', 'CE6', 'École Mohamed Hassar', 'ACTIVE', NOW(), NOW()
    FROM new_user
    RETURNING id
)
INSERT INTO class_students (class_id, student_id, created_at, updated_at)
SELECT c.id, ns.id, NOW(), NOW()
FROM new_student ns, classes c
WHERE c.class_name = '6APG-4' AND c.academic_year = '2024-2025';

-- FIN DU SCRIPT
