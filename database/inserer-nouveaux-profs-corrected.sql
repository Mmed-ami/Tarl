-- =====================================================
-- INSÉRER LES NOUVEAUX PROFESSEURS (CORRIGÉ)
-- =====================================================

\echo ''
\echo '========================================='
\echo '   INSERTION DES NOUVEAUX PROFESSEURS'
\echo '========================================='
\echo ''

-- Créer les profils enseignants (comptes users déjà créés)
\echo '📝 Création des profils enseignants...'

-- CE1 - Français - Loubna Mansouri
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Loubna', 'Mansouri', 'Français', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'loubna.mansouri@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE1 - Arabe - Hanane Mani
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hanane', 'Mani', 'Arabe', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hanane.mani@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE2 - Français - Imane Loghzal
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Imane', 'Loghzal', 'Français', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'imane.loghzal@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE2 - Arabe - Nadia Hanim
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Nadia', 'Hanim', 'Arabe', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'nadia.hanim@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE3 - Arabe - Hanae Kadibouzaid
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hanae', 'Kadibouzaid', 'Arabe', 'CE3', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hanane.bouzaid@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE4 - Français - Hajiba Meliani
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hajiba', 'Meliani', 'Français', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hajiba.meliani@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE4 - Arabe - Mohammed Chahidi
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Mohammed', 'Chahidi', 'Arabe', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mohammed.chahidi@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE5 - Arabe - Abdelali Affane
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Abdelali', 'Affane', 'Arabe', 'CE5', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'abdelali.affane@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

-- CE6 - Arabe - Hassane Errachidi
INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hassane', 'Errachidi', 'Arabe', 'CE6', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hassane.errachidi@tarl.ma'
AND NOT EXISTS (SELECT 1 FROM teachers WHERE user_id = u.id);

\echo '✅ Nouveaux professeurs insérés !'
\echo ''

-- Afficher la nouvelle configuration
\echo '========================================='
\echo '   CONFIGURATION FINALE PAR NIVEAU'
\echo '========================================='
\echo ''

SELECT 
    t.grade_level AS "Niveau",
    t.subject AS "Matière",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE t.grade_level IS NOT NULL
ORDER BY t.grade_level, 
    CASE t.subject 
        WHEN 'Mathématiques' THEN 1 
        WHEN 'Français' THEN 2 
        WHEN 'Arabe' THEN 3 
    END;

\echo ''
\echo '========================================='
\echo '✅ TERMINÉ !'
\echo '========================================='
\echo ''

