-- =====================================================
-- CORRECTION DES DROITS ADMIN DU DIRECTEUR
-- ELBOUHALI Mohammed Amine
-- =====================================================

\c tarl_users;

\echo ''
\echo '========================================='
\echo '   CORRECTION DROITS ADMIN DIRECTEUR'
\echo '========================================='
\echo ''

-- Créer le profil admin avec les colonnes qui existent réellement
INSERT INTO admins (
    user_id,
    first_name,
    last_name,
    department,
    permissions,
    access_level,
    last_access,
    created_at,
    updated_at
)
SELECT 
    u.id,
    'Mohammed Amine',
    'ELBOUHALI',
    'Direction Générale',
    ARRAY[
        'ALL_ACCESS',
        'USER_MANAGEMENT',
        'SYSTEM_CONFIG',
        'ANALYTICS',
        'CONTENT_MANAGEMENT',
        'TEST_MANAGEMENT',
        'CLASS_MANAGEMENT',
        'TEACHER_MANAGEMENT',
        'STUDENT_MANAGEMENT',
        'REPORT_ACCESS',
        'ADVANCED_ANALYTICS',
        'SYSTEM_ADMIN',
        'DATABASE_ACCESS',
        'SECURITY_MANAGEMENT'
    ],
    'SUPER',
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u 
WHERE u.email = 'directeur@tarl.ma'
ON CONFLICT (user_id) 
DO UPDATE SET
    first_name = 'Mohammed Amine',
    last_name = 'ELBOUHALI',
    department = 'Direction Générale',
    permissions = ARRAY[
        'ALL_ACCESS',
        'USER_MANAGEMENT',
        'SYSTEM_CONFIG',
        'ANALYTICS',
        'CONTENT_MANAGEMENT',
        'TEST_MANAGEMENT',
        'CLASS_MANAGEMENT',
        'TEACHER_MANAGEMENT',
        'STUDENT_MANAGEMENT',
        'REPORT_ACCESS',
        'ADVANCED_ANALYTICS',
        'SYSTEM_ADMIN',
        'DATABASE_ACCESS',
        'SECURITY_MANAGEMENT'
    ],
    access_level = 'SUPER',
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Profil admin créé avec succès !'
\echo ''

-- Vérification
\echo '🔍 Vérification finale...'
\echo ''

SELECT 
    u.id as user_id,
    u.email,
    u.role,
    d.first_name || ' ' || d.last_name as directeur_nom,
    a.department as admin_dept,
    a.access_level,
    array_length(a.permissions, 1) as nb_permissions
FROM users u
JOIN directors d ON d.user_id = u.id
JOIN admins a ON a.user_id = u.id
WHERE u.email = 'directeur@tarl.ma';

\echo ''
\echo '✅ DIRECTEUR AVEC TOUS LES DROITS ADMIN !'
\echo ''
\echo '📧 Email: directeur@tarl.ma'
\echo '🔑 Mot de passe: elbouhali2025!'
\echo '⚡ Niveau: SUPER (14 permissions)'
\echo ''

