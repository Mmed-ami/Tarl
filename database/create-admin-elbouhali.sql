-- =====================================================
-- CRÉATION DE L'ADMINISTRATEUR PRINCIPAL
-- ELBOUHALI Mohammed Amine
-- =====================================================
-- Date: 16/10/2025
-- Description: Configuration de l'administrateur principal de la plateforme TARL
-- =====================================================

-- Connexion à la base de données tarl_users
\c tarl_users;

\echo ''
\echo '========================================='
\echo '   CRÉATION ADMINISTRATEUR PRINCIPAL'
\echo '   ELBOUHALI Mohammed Amine'
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 1: CRÉER LE COMPTE UTILISATEUR
-- =====================================================

\echo '📝 Création du compte utilisateur administrateur...'

-- Format email: prenom.nom@tarl.ma
-- Mot de passe: elbouhali2025! (selon le format standard)
INSERT INTO users (email, password, role, is_active, created_at, updated_at)
VALUES (
    'mohammed.elbouhali@tarl.ma',
    'elbouhali2025!',
    'ADMIN',
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
)
ON CONFLICT (email) 
DO UPDATE SET 
    password = 'elbouhali2025!',
    role = 'ADMIN',
    is_active = true,
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Compte utilisateur créé !'
\echo ''

-- =====================================================
-- ÉTAPE 2: CRÉER LE PROFIL ADMINISTRATEUR
-- =====================================================

\echo '📝 Création du profil administrateur...'

-- Insérer les informations détaillées de l'administrateur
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
    ARRAY['ALL_ACCESS', 'USER_MANAGEMENT', 'SYSTEM_CONFIG', 'ANALYTICS', 'CONTENT_MANAGEMENT'],
    'SUPER',
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u 
WHERE u.email = 'mohammed.elbouhali@tarl.ma'
ON CONFLICT (user_id) 
DO UPDATE SET
    first_name = 'Mohammed Amine',
    last_name = 'ELBOUHALI',
    department = 'Direction Générale',
    permissions = ARRAY['ALL_ACCESS', 'USER_MANAGEMENT', 'SYSTEM_CONFIG', 'ANALYTICS', 'CONTENT_MANAGEMENT'],
    access_level = 'SUPER',
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Profil administrateur créé !'
\echo ''

-- =====================================================
-- ÉTAPE 3: CRÉER LES PRÉFÉRENCES UTILISATEUR
-- =====================================================

\echo '📝 Création des préférences utilisateur...'

INSERT INTO user_preferences (
    user_id,
    language,
    theme,
    notifications_enabled,
    email_notifications,
    created_at,
    updated_at
)
SELECT 
    u.id,
    'fr',
    'light',
    true,
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u 
WHERE u.email = 'mohammed.elbouhali@tarl.ma'
ON CONFLICT (user_id) 
DO UPDATE SET
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Préférences utilisateur créées !'
\echo ''

-- =====================================================
-- VÉRIFICATION
-- =====================================================

\echo '🔍 Vérification des données créées...'
\echo ''

SELECT 
    u.id as user_id,
    u.email,
    u.role,
    u.is_active,
    a.first_name || ' ' || a.last_name as full_name,
    a.department,
    a.access_level,
    array_length(a.permissions, 1) as permissions_count
FROM users u
JOIN admins a ON a.user_id = u.id
WHERE u.email = 'mohammed.elbouhali@tarl.ma';

\echo ''
\echo '✅ ADMINISTRATEUR CRÉÉ AVEC SUCCÈS !'
\echo ''
\echo '📧 Email: mohammed.elbouhali@tarl.ma'
\echo '🔑 Mot de passe: elbouhali2025!'
\echo '👤 Nom complet: Mohammed Amine ELBOUHALI'
\echo '🏢 Département: Direction Générale'
\echo '⚡ Niveau d\'accès: SUPER (Tous les droits)'
\echo ''
\echo '========================================='

