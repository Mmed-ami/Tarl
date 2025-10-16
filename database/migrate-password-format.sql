-- Script de migration des mots de passe vers le nouveau format: nom2025!
-- Base de données: tarl_users
-- Date: 1er octobre 2025

\echo ''
\echo '═══════════════════════════════════════════════'
\echo '  MIGRATION DES MOTS DE PASSE VERS nom2025!'
\echo '═══════════════════════════════════════════════'
\echo ''

-- Afficher l'état avant migration
\echo 'État AVANT la migration (5 premiers étudiants):'
\echo '─────────────────────────────────────────────────'

SELECT 
    s.first_name || ' ' || s.last_name as "Nom complet",
    u.email as "Email",
    LEFT(u.password, 20) || '...' as "Ancien mot de passe"
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.role = 'STUDENT'
ORDER BY s.id
LIMIT 5;

\echo ''
\echo 'Début de la migration...'
\echo ''

-- Mettre à jour tous les mots de passe des étudiants
UPDATE users u
SET password = LOWER(REPLACE(REPLACE(s.last_name, ' ', ''), 'El ', 'el')) || '2025!'
FROM students s
WHERE u.id = s.user_id
AND u.role = 'STUDENT';

\echo ''
\echo '✓ Migration terminée!'
\echo ''

-- Afficher l'état après migration
\echo 'État APRÈS la migration (10 premiers étudiants):'
\echo '─────────────────────────────────────────────────'

SELECT 
    s.first_name || ' ' || s.last_name as "Nom complet",
    s.last_name as "Nom de famille",
    u.email as "Email",
    u.password as "Nouveau mot de passe"
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.role = 'STUDENT'
ORDER BY s.id
LIMIT 10;

\echo ''
\echo '═══════════════════════════════════════════════'
\echo '  STATISTIQUES'
\echo '═══════════════════════════════════════════════'
\echo ''

SELECT 
    'Total d''étudiants migrés: ' || COUNT(*) as "Résumé"
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.role = 'STUDENT';

\echo ''
\echo '═══════════════════════════════════════════════'
\echo '  ✅ MIGRATION RÉUSSIE!'
\echo ''
\echo '  Format: nom2025!'
\echo '  Exemple: alami2025!, bennani2025!, elamrani2025!'
\echo '═══════════════════════════════════════════════'
\echo ''

