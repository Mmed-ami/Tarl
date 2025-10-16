-- ================================================================
-- CORRECTION DES AFFECTATIONS DES ÉQUIPES PÉDAGOGIQUES
-- ================================================================
-- Ce script corrige les affectations en utilisant les grade_level des teachers

-- Vider la table pour recommencer
TRUNCATE TABLE level_teams CASCADE;

-- CE1
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE1',
    (SELECT id FROM teachers WHERE grade_level = 'CE1' AND subject = 'Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE1' AND subject = 'Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE1' AND subject = 'Arabe' LIMIT 1),
    '2024-2025';

-- CE2
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE2',
    (SELECT id FROM teachers WHERE grade_level = 'CE2' AND subject = 'Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE2' AND subject = 'Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE2' AND subject = 'Arabe' LIMIT 1),
    '2024-2025';

-- CE3
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE3',
    (SELECT id FROM teachers WHERE grade_level = 'CE3' AND subject = 'Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE3' AND subject = 'Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE3' AND subject = 'Arabe' LIMIT 1),
    '2024-2025';

-- CE4
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE4',
    (SELECT id FROM teachers WHERE grade_level = 'CE4' AND subject = 'Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE4' AND subject = 'Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE4' AND subject = 'Arabe' LIMIT 1),
    '2024-2025';

-- CE5
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE5',
    (SELECT id FROM teachers WHERE grade_level = 'CE5' AND subject = 'Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE5' AND subject = 'Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE5' AND subject = 'Arabe' LIMIT 1),
    '2024-2025';

-- CE6
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE6',
    (SELECT id FROM teachers WHERE grade_level = 'CE6' AND subject = 'Mathematiques' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE6' AND subject = 'Francais' LIMIT 1),
    (SELECT id FROM teachers WHERE grade_level = 'CE6' AND subject = 'Arabe' LIMIT 1),
    '2024-2025';

-- Vérifier les affectations
SELECT 
    lt.level as "Niveau",
    t1.first_name || ' ' || t1.last_name as "Prof Maths",
    t2.first_name || ' ' || t2.last_name as "Prof Français",
    t3.first_name || ' ' || t3.last_name as "Prof Arabe"
FROM level_teams lt
LEFT JOIN teachers t1 ON lt.math_teacher_id = t1.id
LEFT JOIN teachers t2 ON lt.french_teacher_id = t2.id
LEFT JOIN teachers t3 ON lt.arabic_teacher_id = t3.id
ORDER BY lt.level;

