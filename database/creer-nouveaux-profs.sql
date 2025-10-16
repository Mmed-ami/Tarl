-- =====================================================
-- CRÉER LES NOUVEAUX PROFESSEURS
-- =====================================================

\echo ''
\echo '========================================='
\echo '   CRÉATION DES NOUVEAUX PROFESSEURS'
\echo '========================================='
\echo ''

-- Vérifier d'abord les professeurs existants
\echo '📋 Vérification des professeurs existants...'
\echo ''

SELECT 
    first_name, 
    last_name, 
    email,
    subject
FROM users u
JOIN teachers t ON u.id = t.user_id
WHERE 
    u.email IN (
        'loubna.mansouri@tarl.ma',
        'hanane.mani@tarl.ma',
        'imane.loghzal@tarl.ma',
        'nadia.hanim@tarl.ma',
        'hanane.bouzaid@tarl.ma',
        'hajiba.meliani@tarl.ma',
        'mohammed.chahidi@tarl.ma',
        'abdelali.affane@tarl.ma',
        'hassane.errachidi@tarl.ma'
    );

\echo ''
\echo '========================================='
\echo ''

