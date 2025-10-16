-- ================================================================
-- SYSTÈME D'AFFECTATION DES ÉQUIPES PÉDAGOGIQUES PAR NIVEAU
-- ================================================================

-- 1. Créer la table des équipes par niveau
CREATE TABLE IF NOT EXISTS level_teams (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,
    math_teacher_id BIGINT REFERENCES teachers(id),
    french_teacher_id BIGINT REFERENCES teachers(id),
    arabic_teacher_id BIGINT REFERENCES teachers(id),
    academic_year VARCHAR(20) DEFAULT '2024-2025',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT level_teams_unique UNIQUE(level, academic_year),
    CONSTRAINT level_teams_level_check CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'))
);

-- 2. Affecter automatiquement les équipes
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id)
VALUES
-- CE1: Rachid, Loubna, Hanane
('CE1', 
    (SELECT id FROM teachers WHERE grade_level='CE1' AND subject='Mathématiques'),
    (SELECT id FROM teachers WHERE grade_level='CE1' AND subject='Français'),
    (SELECT id FROM teachers WHERE grade_level='CE1' AND subject='Arabe')
),
-- CE2: Lamia, Azzedine, Imane
('CE2', 
    (SELECT id FROM teachers WHERE grade_level='CE2' AND subject='Mathématiques'),
    (SELECT id FROM teachers WHERE grade_level='CE2' AND subject='Français'),
    (SELECT id FROM teachers WHERE grade_level='CE2' AND subject='Arabe')
),
-- CE3: Rabia, Imane, Nadia
('CE3', 
    (SELECT id FROM teachers WHERE grade_level='CE3' AND subject='Mathématiques'),
    (SELECT id FROM teachers WHERE grade_level='CE3' AND subject='Français'),
    (SELECT id FROM teachers WHERE grade_level='CE3' AND subject='Arabe')
),
-- CE4: Jalal, Hajiba, Hanae
('CE4', 
    (SELECT id FROM teachers WHERE grade_level='CE4' AND subject='Mathématiques'),
    (SELECT id FROM teachers WHERE grade_level='CE4' AND subject='Français'),
    (SELECT id FROM teachers WHERE grade_level='CE4' AND subject='Arabe')
),
-- CE5: Fatima Zahra, Jalila, Mohammed
('CE5', 
    (SELECT id FROM teachers WHERE grade_level='CE5' AND subject='Mathématiques'),
    (SELECT id FROM teachers WHERE grade_level='CE5' AND subject='Français'),
    (SELECT id FROM teachers WHERE grade_level='CE5' AND subject='Arabe')
),
-- CE6: Salima, Oumaima, Abdelali
('CE6', 
    (SELECT id FROM teachers WHERE grade_level='CE6' AND subject='Mathématiques'),
    (SELECT id FROM teachers WHERE grade_level='CE6' AND subject='Français'),
    (SELECT id FROM teachers WHERE grade_level='CE6' AND subject='Arabe')
)
ON CONFLICT (level, academic_year) DO NOTHING;

-- 3. Créer une vue pour voir les affectations détaillées par classe
CREATE OR REPLACE VIEW class_team_assignments AS
SELECT 
    c.id as class_id,
    c.class_name,
    c.level,
    c.group_number,
    COUNT(s.id) as nombre_eleves,
    t_math.first_name || ' ' || t_math.last_name as prof_maths,
    t_french.first_name || ' ' || t_french.last_name as prof_francais,
    t_arabic.first_name || ' ' || t_arabic.last_name as prof_arabe,
    u_math.email as email_maths,
    u_french.email as email_francais,
    u_arabic.email as email_arabe
FROM classes c
LEFT JOIN students s ON c.id = s.class_id
LEFT JOIN level_teams lt ON c.level = lt.level
LEFT JOIN teachers t_math ON lt.math_teacher_id = t_math.id
LEFT JOIN teachers t_french ON lt.french_teacher_id = t_french.id
LEFT JOIN teachers t_arabic ON lt.arabic_teacher_id = t_arabic.id
LEFT JOIN users u_math ON t_math.user_id = u_math.id
LEFT JOIN users u_french ON t_french.user_id = u_french.id
LEFT JOIN users u_arabic ON t_arabic.user_id = u_arabic.id
GROUP BY 
    c.id, c.class_name, c.level, c.group_number,
    t_math.first_name, t_math.last_name,
    t_french.first_name, t_french.last_name,
    t_arabic.first_name, t_arabic.last_name,
    u_math.email, u_french.email, u_arabic.email
ORDER BY c.level, c.group_number;

-- 4. Créer une vue pour voir les équipes par niveau (résumé)
CREATE OR REPLACE VIEW team_summary AS
SELECT 
    lt.level,
    COUNT(DISTINCT c.id) as nombre_classes,
    COUNT(DISTINCT s.id) as nombre_eleves_total,
    t_math.first_name || ' ' || t_math.last_name as prof_maths,
    t_french.first_name || ' ' || t_french.last_name as prof_francais,
    t_arabic.first_name || ' ' || t_arabic.last_name as prof_arabe,
    u_math.email as email_maths,
    u_french.email as email_francais,
    u_arabic.email as email_arabe
FROM level_teams lt
LEFT JOIN classes c ON lt.level = c.level
LEFT JOIN students s ON c.id = s.class_id
LEFT JOIN teachers t_math ON lt.math_teacher_id = t_math.id
LEFT JOIN teachers t_french ON lt.french_teacher_id = t_french.id
LEFT JOIN teachers t_arabic ON lt.arabic_teacher_id = t_arabic.id
LEFT JOIN users u_math ON t_math.user_id = u_math.id
LEFT JOIN users u_french ON t_french.user_id = u_french.id
LEFT JOIN users u_arabic ON t_arabic.user_id = u_arabic.id
GROUP BY 
    lt.level,
    t_math.first_name, t_math.last_name,
    t_french.first_name, t_french.last_name,
    t_arabic.first_name, t_arabic.last_name,
    u_math.email, u_french.email, u_arabic.email
ORDER BY lt.level;

-- Créer des index pour optimiser les performances
CREATE INDEX IF NOT EXISTS idx_level_teams_level ON level_teams(level);
CREATE INDEX IF NOT EXISTS idx_level_teams_academic_year ON level_teams(academic_year);

-- Afficher le résumé des équipes
SELECT 
    level as "Niveau",
    nombre_classes as "Nb Classes",
    nombre_eleves_total as "Nb Eleves",
    prof_maths as "Prof Maths",
    prof_francais as "Prof Francais",
    prof_arabe as "Prof Arabe"
FROM team_summary;

