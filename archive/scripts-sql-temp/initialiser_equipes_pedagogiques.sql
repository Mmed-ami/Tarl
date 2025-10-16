-- ============================================
-- Initialisation des Équipes Pédagogiques
-- Plateforme TARL - Octobre 2024
-- ============================================

-- Vérifier et créer la table level_teams si elle n'existe pas
CREATE TABLE IF NOT EXISTS level_teams (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL UNIQUE,
    math_teacher_id BIGINT,
    french_teacher_id BIGINT,
    arabic_teacher_id BIGINT,
    academic_year VARCHAR(20) DEFAULT '2024-2025',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_math_teacher FOREIGN KEY (math_teacher_id) 
        REFERENCES teachers(id) ON DELETE SET NULL,
    CONSTRAINT fk_french_teacher FOREIGN KEY (french_teacher_id) 
        REFERENCES teachers(id) ON DELETE SET NULL,
    CONSTRAINT fk_arabic_teacher FOREIGN KEY (arabic_teacher_id) 
        REFERENCES teachers(id) ON DELETE SET NULL
);

-- Créer un index sur le niveau pour les recherches rapides
CREATE INDEX IF NOT EXISTS idx_level_teams_level ON level_teams(level);
CREATE INDEX IF NOT EXISTS idx_level_teams_academic_year ON level_teams(academic_year);

-- ============================================
-- Insertion des équipes pour chaque niveau
-- ============================================

-- Fonction pour récupérer un enseignant par matière et niveau
-- Note: Cette requête suppose que les enseignants sont déjà créés dans la table teachers

-- Supprimer les anciennes équipes pour l'année en cours (si réinitialisation)
-- DELETE FROM level_teams WHERE academic_year = '2024-2025';

-- CE1 - Niveau 1
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE1',
    (SELECT id FROM teachers WHERE subject = 'Mathématiques' AND (grade_level = 'CE1' OR grade_level IS NULL) LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Français' AND (grade_level = 'CE1' OR grade_level IS NULL) LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Arabe' AND (grade_level = 'CE1' OR grade_level IS NULL) LIMIT 1),
    '2024-2025'
ON CONFLICT (level) DO UPDATE SET
    math_teacher_id = EXCLUDED.math_teacher_id,
    french_teacher_id = EXCLUDED.french_teacher_id,
    arabic_teacher_id = EXCLUDED.arabic_teacher_id,
    updated_at = CURRENT_TIMESTAMP;

-- CE2 - Niveau 2
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE2',
    (SELECT id FROM teachers WHERE subject = 'Mathématiques' AND (grade_level = 'CE2' OR grade_level IS NULL) ORDER BY id OFFSET 1 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Français' AND (grade_level = 'CE2' OR grade_level IS NULL) ORDER BY id OFFSET 1 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Arabe' AND (grade_level = 'CE2' OR grade_level IS NULL) ORDER BY id OFFSET 1 LIMIT 1),
    '2024-2025'
ON CONFLICT (level) DO UPDATE SET
    math_teacher_id = EXCLUDED.math_teacher_id,
    french_teacher_id = EXCLUDED.french_teacher_id,
    arabic_teacher_id = EXCLUDED.arabic_teacher_id,
    updated_at = CURRENT_TIMESTAMP;

-- CE3 - Niveau 3
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE3',
    (SELECT id FROM teachers WHERE subject = 'Mathématiques' AND (grade_level = 'CE3' OR grade_level IS NULL) ORDER BY id OFFSET 2 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Français' AND (grade_level = 'CE3' OR grade_level IS NULL) ORDER BY id OFFSET 2 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Arabe' AND (grade_level = 'CE3' OR grade_level IS NULL) ORDER BY id OFFSET 2 LIMIT 1),
    '2024-2025'
ON CONFLICT (level) DO UPDATE SET
    math_teacher_id = EXCLUDED.math_teacher_id,
    french_teacher_id = EXCLUDED.french_teacher_id,
    arabic_teacher_id = EXCLUDED.arabic_teacher_id,
    updated_at = CURRENT_TIMESTAMP;

-- CE4 - Niveau 4
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE4',
    (SELECT id FROM teachers WHERE subject = 'Mathématiques' AND (grade_level = 'CE4' OR grade_level IS NULL) ORDER BY id LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Français' AND (grade_level = 'CE4' OR grade_level IS NULL) ORDER BY id LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Arabe' AND (grade_level = 'CE4' OR grade_level IS NULL) ORDER BY id LIMIT 1),
    '2024-2025'
ON CONFLICT (level) DO UPDATE SET
    math_teacher_id = EXCLUDED.math_teacher_id,
    french_teacher_id = EXCLUDED.french_teacher_id,
    arabic_teacher_id = EXCLUDED.arabic_teacher_id,
    updated_at = CURRENT_TIMESTAMP;

-- CE5 - Niveau 5
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE5',
    (SELECT id FROM teachers WHERE subject = 'Mathématiques' AND (grade_level = 'CE5' OR grade_level IS NULL) ORDER BY id OFFSET 1 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Français' AND (grade_level = 'CE5' OR grade_level IS NULL) ORDER BY id OFFSET 1 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Arabe' AND (grade_level = 'CE5' OR grade_level IS NULL) ORDER BY id OFFSET 1 LIMIT 1),
    '2024-2025'
ON CONFLICT (level) DO UPDATE SET
    math_teacher_id = EXCLUDED.math_teacher_id,
    french_teacher_id = EXCLUDED.french_teacher_id,
    arabic_teacher_id = EXCLUDED.arabic_teacher_id,
    updated_at = CURRENT_TIMESTAMP;

-- CE6 - Niveau 6
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE6',
    (SELECT id FROM teachers WHERE subject = 'Mathématiques' AND (grade_level = 'CE6' OR grade_level IS NULL) ORDER BY id OFFSET 2 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Français' AND (grade_level = 'CE6' OR grade_level IS NULL) ORDER BY id OFFSET 2 LIMIT 1),
    (SELECT id FROM teachers WHERE subject = 'Arabe' AND (grade_level = 'CE6' OR grade_level IS NULL) ORDER BY id OFFSET 2 LIMIT 1),
    '2024-2025'
ON CONFLICT (level) DO UPDATE SET
    math_teacher_id = EXCLUDED.math_teacher_id,
    french_teacher_id = EXCLUDED.french_teacher_id,
    arabic_teacher_id = EXCLUDED.arabic_teacher_id,
    updated_at = CURRENT_TIMESTAMP;

-- ============================================
-- Vérification des données insérées
-- ============================================

SELECT 
    lt.level,
    lt.academic_year,
    mt.first_name || ' ' || mt.last_name AS math_teacher,
    ft.first_name || ' ' || ft.last_name AS french_teacher,
    at.first_name || ' ' || at.last_name AS arabic_teacher
FROM level_teams lt
LEFT JOIN teachers mt ON lt.math_teacher_id = mt.id
LEFT JOIN teachers ft ON lt.french_teacher_id = ft.id
LEFT JOIN teachers at ON lt.arabic_teacher_id = at.id
ORDER BY lt.level;

-- ============================================
-- Statistiques
-- ============================================

-- Nombre d'équipes créées
SELECT COUNT(*) as total_equipes FROM level_teams WHERE academic_year = '2024-2025';

-- Équipes avec tous les enseignants assignés
SELECT COUNT(*) as equipes_completes 
FROM level_teams 
WHERE math_teacher_id IS NOT NULL 
  AND french_teacher_id IS NOT NULL 
  AND arabic_teacher_id IS NOT NULL
  AND academic_year = '2024-2025';

-- Équipes incomplètes (avec des postes non assignés)
SELECT 
    level,
    CASE WHEN math_teacher_id IS NULL THEN 'Maths manquant' ELSE '' END as math_status,
    CASE WHEN french_teacher_id IS NULL THEN 'Français manquant' ELSE '' END as french_status,
    CASE WHEN arabic_teacher_id IS NULL THEN 'Arabe manquant' ELSE '' END as arabic_status
FROM level_teams
WHERE (math_teacher_id IS NULL OR french_teacher_id IS NULL OR arabic_teacher_id IS NULL)
  AND academic_year = '2024-2025';

-- ============================================
-- Commentaires
-- ============================================

COMMENT ON TABLE level_teams IS 'Équipes pédagogiques par niveau scolaire (CE1-CE6)';
COMMENT ON COLUMN level_teams.level IS 'Niveau scolaire : CE1, CE2, CE3, CE4, CE5, CE6';
COMMENT ON COLUMN level_teams.math_teacher_id IS 'ID de l''enseignant de mathématiques';
COMMENT ON COLUMN level_teams.french_teacher_id IS 'ID de l''enseignant de français';
COMMENT ON COLUMN level_teams.arabic_teacher_id IS 'ID de l''enseignant d''arabe';
COMMENT ON COLUMN level_teams.academic_year IS 'Année scolaire (ex: 2024-2025)';

