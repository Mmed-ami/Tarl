-- =====================================================
-- CRÉER ET ASSIGNER LES NOUVEAUX PROFESSEURS
-- =====================================================

\echo ''
\echo '========================================='
\echo '   CRÉATION DES NOUVEAUX PROFESSEURS'
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 1: CRÉER LES COMPTES UTILISATEURS
-- =====================================================

\echo '📝 Création des comptes utilisateurs...'

-- CE1 - Français
INSERT INTO users (email, password, role, is_active)
VALUES ('loubna.mansouri@tarl.ma', 'mansouri2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE1 - Arabe
INSERT INTO users (email, password, role, is_active)
VALUES ('hanane.mani@tarl.ma', 'mani2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE2 - Français
INSERT INTO users (email, password, role, is_active)
VALUES ('imane.loghzal@tarl.ma', 'loghzal2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE2 - Arabe
INSERT INTO users (email, password, role, is_active)
VALUES ('nadia.hanim@tarl.ma', 'hanim2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE3 - Arabe
INSERT INTO users (email, password, role, is_active)
VALUES ('hanane.bouzaid@tarl.ma', 'bouzaid2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE4 - Français
INSERT INTO users (email, password, role, is_active)
VALUES ('hajiba.meliani@tarl.ma', 'meliani2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE4 - Arabe
INSERT INTO users (email, password, role, is_active)
VALUES ('mohammed.chahidi@tarl.ma', 'chahidi2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE5 - Arabe
INSERT INTO users (email, password, role, is_active)
VALUES ('abdelali.affane@tarl.ma', 'affane2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

-- CE6 - Arabe
INSERT INTO users (email, password, role, is_active)
VALUES ('hassane.errachidi@tarl.ma', 'errachidi2025!', 'TEACHER', true)
ON CONFLICT (email) DO NOTHING;

\echo '✅ Comptes utilisateurs créés !'
\echo ''

-- =====================================================
-- ÉTAPE 2: CRÉER LES PROFILS ENSEIGNANTS
-- =====================================================

\echo '📝 Création des profils enseignants...'

-- CE1 - Français - Loubna Mansouri
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Loubna', 'Mansouri', 'Français', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'loubna.mansouri@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE1', subject = 'Français';

-- CE1 - Arabe - Hanane Mani
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hanane', 'Mani', 'Arabe', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hanane.mani@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE1', subject = 'Arabe';

-- CE2 - Français - Imane Loghzal
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Imane', 'Loghzal', 'Français', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'imane.loghzal@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE2', subject = 'Français';

-- CE2 - Arabe - Nadia Hanim
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Nadia', 'Hanim', 'Arabe', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'nadia.hanim@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE2', subject = 'Arabe';

-- CE3 - Arabe - Hanae Kadibouzaid
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hanae', 'Kadibouzaid', 'Arabe', 'CE3', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hanane.bouzaid@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE3', subject = 'Arabe';

-- CE4 - Français - Hajiba Meliani
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hajiba', 'Meliani', 'Français', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hajiba.meliani@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE4', subject = 'Français';

-- CE4 - Arabe - Mohammed Chahidi
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Mohammed', 'Chahidi', 'Arabe', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mohammed.chahidi@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE4', subject = 'Arabe';

-- CE5 - Arabe - Abdelali Affane
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Abdelali', 'Affane', 'Arabe', 'CE5', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'abdelali.affane@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE5', subject = 'Arabe';

-- CE6 - Arabe - Hassane Errachidi
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hassane', 'Errachidi', 'Arabe', 'CE6', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hassane.errachidi@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE6', subject = 'Arabe';

\echo '✅ Profils enseignants créés !'
\echo ''

-- =====================================================
-- ÉTAPE 3: DÉSACTIVER LES ANCIENS PROFESSEURS
-- =====================================================

\echo '📝 Désactivation des anciens professeurs...'

-- Anciens profs qui ne sont plus dans la nouvelle liste
UPDATE teachers SET grade_level = NULL
WHERE (first_name = 'Hassan' AND last_name = 'Mounir')
   OR (first_name = 'Khadija' AND last_name = 'Bennani')
   OR (first_name = 'Karima' AND last_name = 'Benkirane')
   OR (first_name = 'Omar' AND last_name = 'Cherkaoui')
   OR (first_name = 'Youssef' AND last_name = 'Kadiri')
   OR (first_name = 'Nawal' AND last_name = 'Zakaria')
   OR (first_name = 'Abdelilah' AND last_name = 'Rami')
   OR (first_name = 'Meryem' AND last_name = 'Tahiri')
   OR (first_name = 'Leila' AND last_name = 'Squalli');

\echo '✅ Anciens professeurs désactivés !'
\echo ''

-- =====================================================
-- AFFICHAGE DES RÉSULTATS
-- =====================================================

\echo '========================================='
\echo '   NOUVELLE CONFIGURATION COMPLÈTE'
\echo '========================================='
\echo ''

SELECT 
    t.grade_level AS "Niveau",
    t.subject AS "Matière",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email",
    COUNT(c.id) AS "Nb classes"
FROM teachers t
JOIN users u ON t.user_id = u.id
LEFT JOIN classes c ON c.level = t.grade_level
WHERE t.grade_level IS NOT NULL
GROUP BY t.id, t.grade_level, t.subject, t.first_name, t.last_name, u.email
ORDER BY t.grade_level, 
    CASE t.subject 
        WHEN 'Mathématiques' THEN 1 
        WHEN 'Français' THEN 2 
        WHEN 'Arabe' THEN 3 
    END;

\echo ''
\echo '========================================='
\echo ''

-- Focus CE6
\echo '🎯 FOCUS CE6 - LES 3 NOUVEAUX PROFESSEURS :'
\echo ''

SELECT 
    t.subject AS "Matière",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email",
    COUNT(c.id) AS "Nb classes"
FROM teachers t
JOIN users u ON t.user_id = u.id
LEFT JOIN classes c ON c.level = 'CE6'
WHERE t.grade_level = 'CE6'
GROUP BY t.id, t.subject, t.first_name, t.last_name, u.email
ORDER BY 
    CASE t.subject 
        WHEN 'Mathématiques' THEN 1 
        WHEN 'Français' THEN 2 
        WHEN 'Arabe' THEN 3 
    END;

\echo ''
\echo '========================================='
\echo '✅ NOUVEAUX PROFESSEURS CRÉÉS ET ASSIGNÉS !'
\echo '========================================='
\echo ''

