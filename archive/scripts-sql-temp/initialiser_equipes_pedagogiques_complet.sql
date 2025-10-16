-- ================================================================
-- SCRIPT COMPLET D'INITIALISATION DES ÉQUIPES PÉDAGOGIQUES
-- ================================================================
-- Date: 12 octobre 2025
-- Base de données: tarl_users
-- Description: Crée la table level_teams et insère les 6 équipes

-- ================================================================
-- 1. VÉRIFICATION ET CRÉATION DE LA TABLE
-- ================================================================

-- Supprimer la table si elle existe déjà (pour réinitialisation complète)
DROP TABLE IF EXISTS level_teams CASCADE;

-- Créer la table des équipes pédagogiques par niveau
CREATE TABLE level_teams (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,
    math_teacher_id BIGINT,
    french_teacher_id BIGINT,
    arabic_teacher_id BIGINT,
    academic_year VARCHAR(20) DEFAULT '2024-2025',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    
    -- Contraintes
    CONSTRAINT level_teams_unique UNIQUE(level, academic_year),
    CONSTRAINT level_teams_level_check CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'))
);

-- Créer les index pour optimiser les performances
CREATE INDEX IF NOT EXISTS idx_level_teams_level ON level_teams(level);
CREATE INDEX IF NOT EXISTS idx_level_teams_academic_year ON level_teams(academic_year);

-- ================================================================
-- 2. INSERTION DES ÉQUIPES PÉDAGOGIQUES
-- ================================================================

-- Vérifier d'abord que les enseignants existent
DO $$
BEGIN
    -- Afficher les enseignants disponibles
    RAISE NOTICE 'Enseignants trouvés:';
    RAISE NOTICE '==================';
END $$;

-- Méthode 1: Insertion avec les IDs des enseignants trouvés par nom
-- Si vos enseignants sont dans la table 'teachers' avec leurs noms

-- CE1
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE1',
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%rachid%' AND LOWER(last_name) LIKE '%mamoun%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%loubna%' AND LOWER(last_name) LIKE '%mansouri%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%hanane%' AND LOWER(last_name) LIKE '%mani%' LIMIT 1),
    '2024-2025'
WHERE NOT EXISTS (SELECT 1 FROM level_teams WHERE level = 'CE1' AND academic_year = '2024-2025');

-- CE2
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE2',
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%lamia%' AND LOWER(last_name) LIKE '%dreoua%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%azzedine%' AND LOWER(last_name) LIKE '%alaoui%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%imane%' AND LOWER(last_name) LIKE '%loghzal%' LIMIT 1),
    '2024-2025'
WHERE NOT EXISTS (SELECT 1 FROM level_teams WHERE level = 'CE2' AND academic_year = '2024-2025');

-- CE3
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE3',
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%rabia%' AND LOWER(last_name) LIKE '%belahcen%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%imane%' AND LOWER(last_name) LIKE '%mssili%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%nadia%' AND LOWER(last_name) LIKE '%hanim%' LIMIT 1),
    '2024-2025'
WHERE NOT EXISTS (SELECT 1 FROM level_teams WHERE level = 'CE3' AND academic_year = '2024-2025');

-- CE4
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE4',
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%jalal%' AND LOWER(last_name) LIKE '%harouch%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%hajiba%' AND LOWER(last_name) LIKE '%meliani%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%hanae%' AND LOWER(last_name) LIKE '%kadibouzaid%' LIMIT 1),
    '2024-2025'
WHERE NOT EXISTS (SELECT 1 FROM level_teams WHERE level = 'CE4' AND academic_year = '2024-2025');

-- CE5
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE5',
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%fatima%' AND LOWER(last_name) LIKE '%zouine%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%jalila%' AND LOWER(last_name) LIKE '%dib%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%mohammed%' AND LOWER(last_name) LIKE '%chahidi%' LIMIT 1),
    '2024-2025'
WHERE NOT EXISTS (SELECT 1 FROM level_teams WHERE level = 'CE5' AND academic_year = '2024-2025');

-- CE6
INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    'CE6',
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%salima%' AND LOWER(last_name) LIKE '%bougar%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%oumaima%' AND LOWER(last_name) LIKE '%eljaouhari%' LIMIT 1),
    (SELECT id FROM teachers WHERE LOWER(first_name) LIKE '%abdelali%' AND LOWER(last_name) LIKE '%affane%' LIMIT 1),
    '2024-2025'
WHERE NOT EXISTS (SELECT 1 FROM level_teams WHERE level = 'CE6' AND academic_year = '2024-2025');

-- ================================================================
-- 3. VÉRIFICATION DES DONNÉES INSÉRÉES
-- ================================================================

-- Afficher les équipes créées
SELECT 
    lt.id,
    lt.level as "Niveau",
    COALESCE(t1.first_name || ' ' || t1.last_name, 'NON ASSIGNÉ') as "Prof Maths",
    COALESCE(t2.first_name || ' ' || t2.last_name, 'NON ASSIGNÉ') as "Prof Français",
    COALESCE(t3.first_name || ' ' || t3.last_name, 'NON ASSIGNÉ') as "Prof Arabe",
    lt.academic_year as "Année"
FROM level_teams lt
LEFT JOIN teachers t1 ON lt.math_teacher_id = t1.id
LEFT JOIN teachers t2 ON lt.french_teacher_id = t2.id
LEFT JOIN teachers t3 ON lt.arabic_teacher_id = t3.id
ORDER BY lt.level;

-- Compter les équipes créées
SELECT COUNT(*) as "Nombre d'équipes créées" FROM level_teams;

-- ================================================================
-- 4. CRÉER LES VUES SQL POUR L'AFFICHAGE
-- ================================================================

-- Vue résumé des équipes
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

-- Vue détaillée par classe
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

-- ================================================================
-- 5. AFFICHER LE RÉSUMÉ FINAL
-- ================================================================

\echo '================================================================'
\echo 'INITIALISATION DES ÉQUIPES PÉDAGOGIQUES TERMINÉE'
\echo '================================================================'
\echo ''
\echo 'Vérifiez les résultats ci-dessus.'
\echo 'Si des enseignants sont "NON ASSIGNÉ", ils n''existent pas dans la table teachers.'
\echo ''
\echo 'Pour tester l''API :'
\echo 'curl http://localhost:8080/api/teams'
\echo ''
\echo 'Pour accéder à la page web :'
\echo 'http://localhost:3001/dashboard/equipes'
\echo ''

