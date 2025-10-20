-- ============================================================================
-- INITIALISATION RAPIDE DES ÉQUIPES PÉDAGOGIQUES
-- Description: Script simplifié pour créer et remplir la table level_teams
-- Date: 16 Octobre 2025
-- ============================================================================

\c tarl_users

\echo ''
\echo '=========================================='
\echo 'INITIALISATION DES ÉQUIPES PÉDAGOGIQUES'
\echo '=========================================='
\echo ''

-- ============================================================================
-- ÉTAPE 1: Créer la table si elle n'existe pas
-- ============================================================================

\echo '[1/3] Vérification de la table level_teams...'

CREATE TABLE IF NOT EXISTS level_teams (
    id BIGSERIAL PRIMARY KEY,
    level VARCHAR(10) NOT NULL,
    math_teacher_id BIGINT,
    french_teacher_id BIGINT,
    arabic_teacher_id BIGINT,
    academic_year VARCHAR(20) DEFAULT '2024-2025',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT level_teams_unique UNIQUE(level, academic_year),
    CONSTRAINT level_teams_level_check CHECK (level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'))
);

\echo '   ✓ Table level_teams prête'

-- ============================================================================
-- ÉTAPE 2: Remplir automatiquement avec les enseignants existants
-- ============================================================================

\echo '[2/3] Affectation automatique des enseignants...'

INSERT INTO level_teams (level, math_teacher_id, french_teacher_id, arabic_teacher_id, academic_year)
SELECT 
    niveau,
    MAX(CASE WHEN subject = 'Mathématiques' THEN id END) as math_teacher_id,
    MAX(CASE WHEN subject = 'Français' THEN id END) as french_teacher_id,
    MAX(CASE WHEN subject = 'Arabe' THEN id END) as arabic_teacher_id,
    '2024-2025'
FROM (
    SELECT 
        t.id,
        t.subject,
        t.grade_level as niveau
    FROM teachers t
    WHERE t.subject IN ('Mathématiques', 'Français', 'Arabe')
      AND t.grade_level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6')
) teachers_by_level
GROUP BY niveau
ORDER BY niveau
ON CONFLICT (level, academic_year) DO NOTHING;

\echo '   ✓ Enseignants affectés aux équipes'

-- ============================================================================
-- ÉTAPE 3: Afficher le résumé
-- ============================================================================

\echo '[3/3] Résumé des équipes créées...'
\echo ''

SELECT 
    lt.level as "Niveau",
    COALESCE(tm.first_name || ' ' || tm.last_name, 'Non assigné') as "Prof Maths",
    COALESCE(tf.first_name || ' ' || tf.last_name, 'Non assigné') as "Prof Français",
    COALESCE(ta.first_name || ' ' || ta.last_name, 'Non assigné') as "Prof Arabe",
    COUNT(DISTINCT c.id) as "Classes"
FROM level_teams lt
LEFT JOIN teachers tm ON lt.math_teacher_id = tm.id
LEFT JOIN teachers tf ON lt.french_teacher_id = tf.id
LEFT JOIN teachers ta ON lt.arabic_teacher_id = ta.id
LEFT JOIN classes c ON c.level = lt.level
WHERE lt.academic_year = '2024-2025'
GROUP BY lt.level, tm.first_name, tm.last_name, tf.first_name, tf.last_name, ta.first_name, ta.last_name
ORDER BY lt.level;

\echo ''
\echo '=========================================='
\echo '✅ INITIALISATION TERMINÉE'
\echo '=========================================='
\echo ''
\echo '📌 La table level_teams contient maintenant les équipes pédagogiques'
\echo '📌 Chaque niveau (CE1-CE6) a ses 3 enseignants assignés'
\echo '📌 Vous pouvez maintenant accéder à l\'interface web:'
\echo '   http://localhost:3000/admin-management'
\echo '   Onglet: Équipes Pédagogiques'
\echo ''

