-- =====================================================
-- SUPPRIMER LES PROFESSEURS SANS NIVEAU ASSIGNÉ
-- =====================================================

\echo ''
\echo '========================================='
\echo '   SUPPRESSION DES PROFESSEURS NON UTILISÉS'
\echo '========================================='
\echo ''

-- 1. Afficher d'abord les professeurs qui vont être supprimés
\echo '📋 Professeurs qui vont être supprimés :'
\echo ''

SELECT 
    t.id AS "ID",
    t.first_name || ' ' || t.last_name AS "Professeur",
    u.email AS "Email",
    t.subject AS "Matière",
    t.grade_level AS "Niveau (NULL = non assigné)"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE t.grade_level IS NULL;

\echo ''
\echo '========================================='
\echo ''

-- 2. Compter combien de professeurs vont être supprimés
SELECT 
    COUNT(*) AS "Nombre à supprimer"
FROM teachers
WHERE grade_level IS NULL;

\echo ''
\echo '⚠️  Suppression en cours...'
\echo ''

-- 3. Supprimer les professeurs de la table teachers
-- (la suppression des users se fera en cascade si configuré, sinon on les supprime aussi)
DELETE FROM teachers
WHERE grade_level IS NULL;

-- 4. Supprimer les comptes users associés qui n'ont plus de profil teacher
DELETE FROM users
WHERE role = 'TEACHER'
AND id NOT IN (SELECT user_id FROM teachers);

\echo '✅ Professeurs supprimés !'
\echo ''

-- 5. Afficher les professeurs restants
\echo '========================================='
\echo '   PROFESSEURS ACTIFS RESTANTS'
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
\echo ''

-- 6. Statistiques finales
\echo '📊 STATISTIQUES FINALES :'
\echo ''

SELECT 
    'Total professeurs actifs' AS "Type",
    COUNT(*) AS "Nombre"
FROM teachers
WHERE grade_level IS NOT NULL

UNION ALL

SELECT 
    'Niveaux couverts' AS "Type",
    COUNT(DISTINCT grade_level) AS "Nombre"
FROM teachers
WHERE grade_level IS NOT NULL

UNION ALL

SELECT 
    'Matières enseignées' AS "Type",
    COUNT(DISTINCT subject) AS "Nombre"
FROM teachers
WHERE grade_level IS NOT NULL;

\echo ''
\echo '========================================='
\echo '✅ NETTOYAGE TERMINÉ !'
\echo '========================================='
\echo ''

