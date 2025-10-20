-- =====================================================
-- CRÉATION DU DIRECTEUR PRINCIPAL
-- ELBOUHALI Mohammed Amine
-- =====================================================
-- Date: 17/10/2025
-- Description: Configuration du directeur avec tous les droits administratifs
-- Rôle: DIRECTOR (niveau supérieur à ADMIN)
-- =====================================================

-- Connexion à la base de données tarl_users
\c tarl_users;

\echo ''
\echo '========================================='
\echo '   CRÉATION DIRECTEUR PRINCIPAL'
\echo '   ELBOUHALI Mohammed Amine'
\echo '   TOUS LES DROITS ADMINISTRATIFS'
\echo '========================================='
\echo ''

-- =====================================================
-- ÉTAPE 1: CRÉER LE COMPTE UTILISATEUR
-- =====================================================

\echo '📝 Création du compte utilisateur directeur...'

-- Format email: directeur@tarl.ma
-- Mot de passe: elbouhali2025! (selon le format standard)
INSERT INTO users (email, password, role, is_active, created_at, updated_at)
VALUES (
    'directeur@tarl.ma',
    'elbouhali2025!',
    'DIRECTOR',
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
)
ON CONFLICT (email) 
DO UPDATE SET 
    password = 'elbouhali2025!',
    role = 'DIRECTOR',
    is_active = true,
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Compte utilisateur directeur créé !'
\echo ''

-- =====================================================
-- ÉTAPE 2: CRÉER LE PROFIL DIRECTEUR
-- =====================================================

\echo '📝 Création du profil directeur...'

-- Insérer les informations détaillées du directeur
INSERT INTO directors (
    user_id,
    first_name,
    last_name,
    school,
    phone,
    email_secondary,
    experience_years,
    qualifications,
    appointment_date,
    status,
    created_at,
    updated_at
)
SELECT 
    u.id,
    'Mohammed Amine',
    'ELBOUHALI',
    'École TARL - Direction Générale',
    '+212 6XX XXX XXX',
    'mohammed.amine.elbouhali@gmail.com',
    10,
    'Directeur Général - Responsable de la plateforme TARL - Tous les droits administratifs',
    CURRENT_DATE,
    'ACTIVE',
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u 
WHERE u.email = 'directeur@tarl.ma'
ON CONFLICT (user_id) 
DO UPDATE SET
    first_name = 'Mohammed Amine',
    last_name = 'ELBOUHALI',
    school = 'École TARL - Direction Générale',
    qualifications = 'Directeur Général - Responsable de la plateforme TARL - Tous les droits administratifs',
    status = 'ACTIVE',
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Profil directeur créé !'
\echo ''

-- =====================================================
-- ÉTAPE 3: CRÉER LE PROFIL ADMIN (DROITS COMPLETS)
-- =====================================================

\echo '📝 Création du profil admin avec droits complets...'

-- Le directeur a AUSSI un profil admin avec tous les droits
INSERT INTO admins (
    user_id,
    first_name,
    last_name,
    department,
    permissions,
    access_level,
    admin_role,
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
    'super_admin',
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
    admin_role = 'super_admin',
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Profil admin avec tous les droits créé !'
\echo ''

-- =====================================================
-- ÉTAPE 4: CRÉER LES PRÉFÉRENCES UTILISATEUR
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
WHERE u.email = 'directeur@tarl.ma'
ON CONFLICT (user_id) 
DO UPDATE SET
    updated_at = CURRENT_TIMESTAMP;

\echo '✅ Préférences utilisateur créées !'
\echo ''

-- =====================================================
-- VÉRIFICATION COMPLÈTE
-- =====================================================

\echo '🔍 Vérification des données créées...'
\echo ''
\echo '══════════════════════════════════════════════════════════'
\echo '   COMPTE UTILISATEUR'
\echo '══════════════════════════════════════════════════════════'

SELECT 
    u.id as user_id,
    u.email,
    u.role,
    u.is_active,
    u.created_at
FROM users u
WHERE u.email = 'directeur@tarl.ma';

\echo ''
\echo '══════════════════════════════════════════════════════════'
\echo '   PROFIL DIRECTEUR'
\echo '══════════════════════════════════════════════════════════'

SELECT 
    d.id as director_id,
    d.first_name || ' ' || d.last_name as full_name,
    d.school,
    d.qualifications,
    d.status,
    d.appointment_date
FROM users u
JOIN directors d ON d.user_id = u.id
WHERE u.email = 'directeur@tarl.ma';

\echo ''
\echo '══════════════════════════════════════════════════════════'
\echo '   PROFIL ADMINISTRATEUR (DROITS COMPLETS)'
\echo '══════════════════════════════════════════════════════════'

SELECT 
    a.id as admin_id,
    a.department,
    a.access_level,
    a.admin_role,
    array_length(a.permissions, 1) as permissions_count,
    a.permissions
FROM users u
JOIN admins a ON a.user_id = u.id
WHERE u.email = 'directeur@tarl.ma';

\echo ''
\echo '══════════════════════════════════════════════════════════'
\echo '   ✅ DIRECTEUR CRÉÉ AVEC SUCCÈS !'
\echo '══════════════════════════════════════════════════════════'
\echo ''
\echo '👤 INFORMATIONS DE CONNEXION :'
\echo '────────────────────────────────────────────────────────'
\echo '   📧 Email       : directeur@tarl.ma'
\echo '   🔑 Mot de passe: elbouhali2025!'
\echo '   👨‍💼 Nom complet  : Mohammed Amine ELBOUHALI'
\echo '   🏢 Rôle        : DIRECTEUR (Tous les droits)'
\echo '   📍 Département : Direction Générale'
\echo '   ⚡ Accès       : SUPER (Administrateur complet)'
\echo '   🎯 Permissions : 14 permissions complètes'
\echo ''
\echo '🌐 ACCÈS À LA PLATEFORME :'
\echo '────────────────────────────────────────────────────────'
\echo '   URL : http://localhost:3001'
\echo ''
\echo '✨ DROITS ACCORDÉS :'
\echo '────────────────────────────────────────────────────────'
\echo '   ✅ Gestion complète des utilisateurs'
\echo '   ✅ Configuration système'
\echo '   ✅ Gestion des tests et évaluations'
\echo '   ✅ Gestion des classes et élèves'
\echo '   ✅ Gestion des enseignants'
\echo '   ✅ Analytiques avancées'
\echo '   ✅ Rapports et statistiques'
\echo '   ✅ Gestion de contenu'
\echo '   ✅ Sécurité et logs'
\echo '   ✅ Accès base de données'
\echo '   ✅ Administration système complète'
\echo ''
\echo '══════════════════════════════════════════════════════════'
\echo ''


