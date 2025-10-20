-- ============================================================================
-- VÉRIFICATION DES ÉLÈVES PAR NIVEAU - MODE LECTURE SEULE (100% SÉCURISÉ)
-- ============================================================================
-- ⚠️ CE SCRIPT NE MODIFIE AUCUNE DONNÉE EXISTANTE
-- ✅ Opérations : LECTURE UNIQUEMENT (SELECT)
-- ✅ Aucun UPDATE, DELETE ou modification des tables existantes
-- ============================================================================

\c tarl_users;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  VÉRIFICATION DES ÉLÈVES - MODE LECTURE SEULE              ║';
    RAISE NOTICE '║  ✅ AUCUNE MODIFICATION DES DONNÉES                         ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- STATISTIQUES GLOBALES
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📊 STATISTIQUES GLOBALES'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

-- Nombre total d'élèves
SELECT 
    '📈 TOTAL ÉLÈVES' AS "Statistique",
    COUNT(*) AS "Nombre"
FROM students;

-- Répartition par statut
SELECT 
    '📊 RÉPARTITION PAR STATUT' AS "Type";

SELECT 
    status AS "Statut",
    COUNT(*) AS "Nombre d'élèves",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 2) AS "Pourcentage %"
FROM students
GROUP BY status
ORDER BY COUNT(*) DESC;

-- ============================================================================
-- RÉPARTITION PAR NIVEAU ADMINISTRATIF
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 RÉPARTITION PAR NIVEAU ADMINISTRATIF'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Total",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs",
    COUNT(CASE WHEN status != 'ACTIVE' THEN 1 END) AS "Inactifs",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 2) AS "%"
FROM students
GROUP BY class_level
ORDER BY class_level;

-- ============================================================================
-- LISTE DES ÉLÈVES CE1
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 LISTE DES ÉLÈVES CE1'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    s.id AS "ID",
    s.last_name AS "Nom",
    s.first_name AS "Prénom",
    u.email AS "Email",
    s.status AS "Statut",
    s.enrollment_date AS "Date inscription"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE1'
ORDER BY s.last_name, s.first_name;

-- Compteur CE1
SELECT 
    '📊 CE1' AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs"
FROM students
WHERE class_level = 'CE1';

-- ============================================================================
-- LISTE DES ÉLÈVES CE2
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 LISTE DES ÉLÈVES CE2'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    s.id AS "ID",
    s.last_name AS "Nom",
    s.first_name AS "Prénom",
    u.email AS "Email",
    s.status AS "Statut",
    s.enrollment_date AS "Date inscription"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE2'
ORDER BY s.last_name, s.first_name;

-- Compteur CE2
SELECT 
    '📊 CE2' AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs"
FROM students
WHERE class_level = 'CE2';

-- ============================================================================
-- LISTE DES ÉLÈVES CE3
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 LISTE DES ÉLÈVES CE3'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    s.id AS "ID",
    s.last_name AS "Nom",
    s.first_name AS "Prénom",
    u.email AS "Email",
    s.status AS "Statut",
    s.enrollment_date AS "Date inscription"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE3'
ORDER BY s.last_name, s.first_name;

-- Compteur CE3
SELECT 
    '📊 CE3' AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs"
FROM students
WHERE class_level = 'CE3';

-- ============================================================================
-- LISTE DES ÉLÈVES CE4
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 LISTE DES ÉLÈVES CE4'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    s.id AS "ID",
    s.last_name AS "Nom",
    s.first_name AS "Prénom",
    u.email AS "Email",
    s.status AS "Statut",
    s.enrollment_date AS "Date inscription"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE4'
ORDER BY s.last_name, s.first_name;

-- Compteur CE4
SELECT 
    '📊 CE4' AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs"
FROM students
WHERE class_level = 'CE4';

-- ============================================================================
-- LISTE DES ÉLÈVES CE5
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 LISTE DES ÉLÈVES CE5'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    s.id AS "ID",
    s.last_name AS "Nom",
    s.first_name AS "Prénom",
    u.email AS "Email",
    s.status AS "Statut",
    s.enrollment_date AS "Date inscription"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE5'
ORDER BY s.last_name, s.first_name;

-- Compteur CE5
SELECT 
    '📊 CE5' AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs"
FROM students
WHERE class_level = 'CE5';

-- ============================================================================
-- LISTE DES ÉLÈVES CE6
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📚 LISTE DES ÉLÈVES CE6'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

SELECT 
    s.id AS "ID",
    s.last_name AS "Nom",
    s.first_name AS "Prénom",
    u.email AS "Email",
    s.status AS "Statut",
    s.enrollment_date AS "Date inscription"
FROM students s
INNER JOIN users u ON s.user_id = u.id
WHERE s.class_level = 'CE6'
ORDER BY s.last_name, s.first_name;

-- Compteur CE6
SELECT 
    '📊 CE6' AS "Niveau",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs"
FROM students
WHERE class_level = 'CE6';

-- ============================================================================
-- RÉSUMÉ FINAL
-- ============================================================================

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '📊 RÉSUMÉ FINAL PAR NIVEAU'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

-- Tableau récapitulatif complet
SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Total",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "✅ Actifs",
    COUNT(CASE WHEN status = 'INACTIVE' THEN 1 END) AS "⏸️ Inactifs",
    COUNT(CASE WHEN status = 'SUSPENDED' THEN 1 END) AS "🚫 Suspendus",
    COUNT(CASE WHEN status = 'GRADUATED' THEN 1 END) AS "🎓 Diplômés"
FROM students
GROUP BY class_level
ORDER BY class_level;

-- Total général
\echo ''
SELECT 
    '📊 TOTAL GÉNÉRAL' AS "Résumé",
    COUNT(*) AS "Total élèves",
    COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) AS "Actifs",
    ROUND(COUNT(CASE WHEN status = 'ACTIVE' THEN 1 END) * 100.0 / COUNT(*), 2) AS "% Actifs"
FROM students;

\echo ''
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo '✅ VÉRIFICATION TERMINÉE'
\echo '⚠️  AUCUNE DONNÉE N''A ÉTÉ MODIFIÉE'
\echo '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
\echo ''

