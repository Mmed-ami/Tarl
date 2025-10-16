-- =====================================================
-- CRÉATION DES ENSEIGNANTS TARL - FORMAT STANDARDISÉ
-- Email: nom.prenom-enseignant@tarl.ma
-- Mot de passe: nom2025!
-- =====================================================

\c tarl_users;

\echo ''
\echo '========================================='
\echo '   CRÉATION DES ENSEIGNANTS TARL'
\echo '   Format standardisé'
\echo '========================================='
\echo ''

-- =====================================================
-- NIVEAU CE1
-- =====================================================

\echo '📝 CE1 - Création des enseignants...'

-- CE1 - Français - Loubna Mansouri
INSERT INTO users (email, password, role, is_active)
VALUES ('mansouri.loubna-enseignant@tarl.ma', 'mansouri2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'mansouri2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Loubna', 'Mansouri', 'Français', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mansouri.loubna-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE1', subject = 'Français';

-- CE1 - Arabe - Hanane Mani
INSERT INTO users (email, password, role, is_active)
VALUES ('mani.hanane-enseignant@tarl.ma', 'mani2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'mani2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hanane', 'Mani', 'Arabe', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mani.hanane-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE1', subject = 'Arabe';

-- CE1 - Mathématiques - Salima Bougar
INSERT INTO users (email, password, role, is_active)
VALUES ('bougar.salima-enseignant@tarl.ma', 'bougar2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'bougar2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Salima', 'Bougar', 'Mathématiques', 'CE1', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'bougar.salima-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE1', subject = 'Mathématiques';

\echo '✅ CE1 - 3 enseignants créés'

-- =====================================================
-- NIVEAU CE2
-- =====================================================

\echo '📝 CE2 - Création des enseignants...'

-- CE2 - Français - Imane Loghzal
INSERT INTO users (email, password, role, is_active)
VALUES ('loghzal.imane-enseignant@tarl.ma', 'loghzal2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'loghzal2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Imane', 'Loghzal', 'Français', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'loghzal.imane-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE2', subject = 'Français';

-- CE2 - Arabe - Nadia Hanim
INSERT INTO users (email, password, role, is_active)
VALUES ('hanim.nadia-enseignant@tarl.ma', 'hanim2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'hanim2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Nadia', 'Hanim', 'Arabe', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'hanim.nadia-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE2', subject = 'Arabe';

-- CE2 - Mathématiques - Rachid Mamoun
INSERT INTO users (email, password, role, is_active)
VALUES ('mamoun.rachid-enseignant@tarl.ma', 'mamoun2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'mamoun2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Rachid', 'Mamoun', 'Mathématiques', 'CE2', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mamoun.rachid-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE2', subject = 'Mathématiques';

\echo '✅ CE2 - 3 enseignants créés'

-- =====================================================
-- NIVEAU CE3
-- =====================================================

\echo '📝 CE3 - Création des enseignants...'

-- CE3 - Français - Imane Mssili
INSERT INTO users (email, password, role, is_active)
VALUES ('mssili.imane-enseignant@tarl.ma', 'mssili2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'mssili2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Imane', 'Mssili', 'Français', 'CE3', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mssili.imane-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE3', subject = 'Français';

-- CE3 - Arabe - Hanae Bouzaid
INSERT INTO users (email, password, role, is_active)
VALUES ('bouzaid.hanae-enseignant@tarl.ma', 'bouzaid2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'bouzaid2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hanae', 'Bouzaid', 'Arabe', 'CE3', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'bouzaid.hanae-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE3', subject = 'Arabe';

-- CE3 - Mathématiques - Lamia Dreoua
INSERT INTO users (email, password, role, is_active)
VALUES ('dreoua.lamia-enseignant@tarl.ma', 'dreoua2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'dreoua2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Lamia', 'Dreoua', 'Mathématiques', 'CE3', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'dreoua.lamia-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE3', subject = 'Mathématiques';

\echo '✅ CE3 - 3 enseignants créés'

-- =====================================================
-- NIVEAU CE4
-- =====================================================

\echo '📝 CE4 - Création des enseignants...'

-- CE4 - Français - Hajiba Meliani
INSERT INTO users (email, password, role, is_active)
VALUES ('meliani.hajiba-enseignant@tarl.ma', 'meliani2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'meliani2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hajiba', 'Meliani', 'Français', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'meliani.hajiba-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE4', subject = 'Français';

-- CE4 - Arabe - Mohammed Chahidi
INSERT INTO users (email, password, role, is_active)
VALUES ('chahidi.mohammed-enseignant@tarl.ma', 'chahidi2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'chahidi2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Mohammed', 'Chahidi', 'Arabe', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'chahidi.mohammed-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE4', subject = 'Arabe';

-- CE4 - Mathématiques - Rabia Belahcen
INSERT INTO users (email, password, role, is_active)
VALUES ('belahcen.rabia-enseignant@tarl.ma', 'belahcen2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'belahcen2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Rabia', 'Belahcen', 'Mathématiques', 'CE4', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'belahcen.rabia-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE4', subject = 'Mathématiques';

\echo '✅ CE4 - 3 enseignants créés'

-- =====================================================
-- NIVEAU CE5
-- =====================================================

\echo '📝 CE5 - Création des enseignants...'

-- CE5 - Français - Hassan Mounir
INSERT INTO users (email, password, role, is_active)
VALUES ('mounir.hassan-enseignant@tarl.ma', 'mounir2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'mounir2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hassan', 'Mounir', 'Français', 'CE5', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'mounir.hassan-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE5', subject = 'Français';

-- CE5 - Arabe - Abdelali Affane
INSERT INTO users (email, password, role, is_active)
VALUES ('affane.abdelali-enseignant@tarl.ma', 'affane2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'affane2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Abdelali', 'Affane', 'Arabe', 'CE5', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'affane.abdelali-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE5', subject = 'Arabe';

-- CE5 - Mathématiques - Jalal Harouch
INSERT INTO users (email, password, role, is_active)
VALUES ('harouch.jalal-enseignant@tarl.ma', 'harouch2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'harouch2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Jalal', 'Harouch', 'Mathématiques', 'CE5', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'harouch.jalal-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE5', subject = 'Mathématiques';

\echo '✅ CE5 - 3 enseignants créés'

-- =====================================================
-- NIVEAU CE6
-- =====================================================

\echo '📝 CE6 - Création des enseignants...'

-- CE6 - Français - Jalila Dib
INSERT INTO users (email, password, role, is_active)
VALUES ('dib.jalila-enseignant@tarl.ma', 'dib2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'dib2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Jalila', 'Dib', 'Français', 'CE6', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'dib.jalila-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE6', subject = 'Français';

-- CE6 - Arabe - Hassan Errachidi
INSERT INTO users (email, password, role, is_active)
VALUES ('errachidi.hassan-enseignant@tarl.ma', 'errachidi2025!', 'TEACHER', true)
ON CONFLICT (email) DO UPDATE SET password = 'errachidi2025!';

INSERT INTO teachers (user_id, first_name, last_name, subject, grade_level, school, status)
SELECT u.id, 'Hassan', 'Errachidi', 'Arabe', 'CE6', 'École TARL', 'ACTIVE'
FROM users u WHERE u.email = 'errachidi.hassan-enseignant@tarl.ma'
ON CONFLICT (user_id) DO UPDATE SET grade_level = 'CE6', subject = 'Arabe';

-- CE6 - Mathématiques - Salima Bougar (aussi affectée à CE6)
-- Note: Salima Bougar enseigne à la fois en CE1 et CE6
UPDATE teachers 
SET grade_level = 'CE1, CE6'
WHERE user_id = (SELECT id FROM users WHERE email = 'bougar.salima-enseignant@tarl.ma');

\echo '✅ CE6 - 3 enseignants créés (dont 1 partagé avec CE1)'

\echo ''
\echo '========================================='
\echo '   RÉCAPITULATIF DES CRÉATIONS'
\echo '========================================='
\echo ''

-- Afficher tous les enseignants créés
SELECT 
    t.first_name || ' ' || t.last_name as "Nom complet",
    t.subject as "Matière",
    t.grade_level as "Niveau",
    u.email as "Email",
    u.password as "Mot de passe"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
ORDER BY t.grade_level, t.subject;

\echo ''
\echo '========================================='
\echo '✅ TOUS LES ENSEIGNANTS CRÉÉS'
\echo '========================================='
\echo ''
\echo 'Format standardisé:'
\echo '  Email: nom.prenom-enseignant@tarl.ma'
\echo '  Mot de passe: nom2025!'
\echo ''


