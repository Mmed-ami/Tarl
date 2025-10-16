-- =====================================================
-- VÉRIFICATION DU FORMAT DES IDENTIFIANTS ENSEIGNANTS
-- =====================================================

\c tarl_users;

\echo ''
\echo '========================================='
\echo '   VÉRIFICATION FORMAT ENSEIGNANTS'
\echo '========================================='
\echo ''

-- =====================================================
-- 1. ENSEIGNANTS AVEC BON FORMAT
-- =====================================================

\echo '✅ ENSEIGNANTS AVEC FORMAT CORRECT (nom.prenom-enseignant@tarl.ma)'
\echo ''

SELECT 
    t.first_name || ' ' || t.last_name as "Nom complet",
    t.subject as "Matière",
    t.grade_level as "Niveau",
    u.email as "Email ✓",
    u.password as "Mot de passe ✓"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
  AND u.email LIKE '%-enseignant@tarl.ma'
ORDER BY t.grade_level, t.subject;

\echo ''

-- Compter les enseignants au bon format
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  ' || COUNT(*) || ' enseignants avec le format correct' as separator
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
  AND u.email LIKE '%-enseignant@tarl.ma';

\echo ''
\echo ''

-- =====================================================
-- 2. ENSEIGNANTS AVEC MAUVAIS FORMAT
-- =====================================================

\echo '❌ ENSEIGNANTS AVEC FORMAT INCORRECT (à corriger)'
\echo ''

SELECT 
    t.first_name || ' ' || t.last_name as "Nom complet",
    t.subject as "Matière",
    t.grade_level as "Niveau",
    u.email as "Email actuel ✗",
    u.password as "Mot de passe actuel"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
  AND u.email NOT LIKE '%-enseignant@tarl.ma'
ORDER BY t.grade_level, t.subject;

\echo ''

-- Compter les enseignants au mauvais format
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  ' || COUNT(*) || ' enseignants avec format incorrect' as separator
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
  AND u.email NOT LIKE '%-enseignant@tarl.ma';

\echo ''
\echo ''

-- =====================================================
-- 3. VÉRIFICATION DES MOTS DE PASSE
-- =====================================================

\echo '🔐 VÉRIFICATION DES MOTS DE PASSE'
\echo ''

-- Enseignants dont le mot de passe ne correspond pas au format nom2025!
SELECT 
    t.first_name || ' ' || t.last_name as "Nom complet",
    t.last_name as "Nom de famille",
    u.email as "Email",
    u.password as "Mot de passe actuel",
    LOWER(REPLACE(REPLACE(REPLACE(REPLACE(t.last_name, 'é', 'e'), 'è', 'e'), 'à', 'a'), ' ', '')) || '2025!' as "Mot de passe attendu"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
  AND u.password != LOWER(REPLACE(REPLACE(REPLACE(REPLACE(t.last_name, 'é', 'e'), 'è', 'e'), 'à', 'a'), ' ', '')) || '2025!'
ORDER BY t.last_name;

\echo ''

-- =====================================================
-- 4. STATISTIQUES GLOBALES
-- =====================================================

\echo '📊 STATISTIQUES GLOBALES'
\echo ''

SELECT 
    '═══════════════════════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  RÉSUMÉ DE LA VÉRIFICATION' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator;

WITH stats AS (
    SELECT 
        COUNT(*) FILTER (WHERE u.email LIKE '%-enseignant@tarl.ma') as correct_format,
        COUNT(*) FILTER (WHERE u.email NOT LIKE '%-enseignant@tarl.ma') as incorrect_format,
        COUNT(*) as total
    FROM teachers t
    JOIN users u ON t.user_id = u.id
    WHERE u.role = 'TEACHER'
)
SELECT 
    'Total enseignants : ' || total as "Info"
FROM stats
UNION ALL
SELECT 
    'Format CORRECT : ' || correct_format || ' (' || ROUND(correct_format::numeric / NULLIF(total, 0) * 100, 1) || '%)'
FROM stats
UNION ALL
SELECT 
    'Format INCORRECT : ' || incorrect_format || ' (' || ROUND(incorrect_format::numeric / NULLIF(total, 0) * 100, 1) || '%)'
FROM stats;

\echo ''
\echo ''

-- =====================================================
-- 5. RECOMMANDATIONS
-- =====================================================

\echo '💡 RECOMMANDATIONS'
\echo ''

DO $$
DECLARE
    incorrect_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO incorrect_count
    FROM teachers t
    JOIN users u ON t.user_id = u.id
    WHERE u.role = 'TEACHER'
      AND u.email NOT LIKE '%-enseignant@tarl.ma';
    
    IF incorrect_count > 0 THEN
        RAISE NOTICE '═══════════════════════════════════════════════════════════════';
        RAISE NOTICE '⚠️  ACTION REQUISE';
        RAISE NOTICE '═══════════════════════════════════════════════════════════════';
        RAISE NOTICE '';
        RAISE NOTICE '% enseignants ont un format incorrect.', incorrect_count;
        RAISE NOTICE '';
        RAISE NOTICE 'Pour les corriger, exécutez :';
        RAISE NOTICE '  1. .\EXECUTER-standardiser-enseignants.ps1 (PowerShell)';
        RAISE NOTICE '  OU';
        RAISE NOTICE '  2. psql -U postgres -d tarl_users -f standardiser-emails-enseignants.sql';
        RAISE NOTICE '';
        RAISE NOTICE '═══════════════════════════════════════════════════════════════';
    ELSE
        RAISE NOTICE '═══════════════════════════════════════════════════════════════';
        RAISE NOTICE '✅ TOUS LES ENSEIGNANTS ONT LE FORMAT CORRECT!';
        RAISE NOTICE '═══════════════════════════════════════════════════════════════';
        RAISE NOTICE '';
        RAISE NOTICE 'Format email : nom.prenom-enseignant@tarl.ma';
        RAISE NOTICE 'Format mot de passe : nom2025!';
        RAISE NOTICE '';
        RAISE NOTICE 'Exemples :';
        RAISE NOTICE '  - dib.jalila-enseignant@tarl.ma / dib2025!';
        RAISE NOTICE '  - bougar.salima-enseignant@tarl.ma / bougar2025!';
        RAISE NOTICE '  - errachidi.hassan-enseignant@tarl.ma / errachidi2025!';
        RAISE NOTICE '';
        RAISE NOTICE '═══════════════════════════════════════════════════════════════';
    END IF;
END $$;

\echo ''


