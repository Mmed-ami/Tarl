-- =====================================================
-- CRÉATION DE 3 ENSEIGNANTS POUR CE6
-- =====================================================
-- 1. Jalila Dib - Professeur de Français
-- 2. Salima Bougar - Professeur de Mathématiques  
-- 3. Hassan Errachidi - Professeur d'Arabe
-- =====================================================

-- Connexion à la base de données tarl_users
\c tarl_users;

-- =====================================================
-- INSERTION DES UTILISATEURS (TABLE users)
-- =====================================================

-- 1. Jalila Dib - Professeur de Français
INSERT INTO users (email, password, role, is_active, created_at, updated_at)
VALUES (
    'dib.jalila-enseignant@tarl.ma',
    'dib2025!',
    'TEACHER',
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
)
ON CONFLICT (email) DO NOTHING;

-- 2. Salima Bougar - Professeur de Mathématiques
INSERT INTO users (email, password, role, is_active, created_at, updated_at)
VALUES (
    'bougar.salima-enseignant@tarl.ma',
    'bougar2025!',
    'TEACHER',
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
)
ON CONFLICT (email) DO NOTHING;

-- 3. Hassan Errachidi - Professeur d'Arabe
INSERT INTO users (email, password, role, is_active, created_at, updated_at)
VALUES (
    'errachidi.hassan-enseignant@tarl.ma',
    'errachidi2025!',
    'TEACHER',
    true,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
)
ON CONFLICT (email) DO NOTHING;

-- =====================================================
-- INSERTION DES ENSEIGNANTS (TABLE teachers)
-- =====================================================

-- 1. Jalila Dib - Professeur de Français
INSERT INTO teachers (
    user_id,
    first_name,
    last_name,
    subject,
    school,
    hire_date,
    status,
    experience_years,
    created_at,
    updated_at
)
SELECT 
    u.id,
    'Jalila',
    'Dib',
    'Français',
    'École TARL',
    '2024-09-01',
    'ACTIVE',
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, '1979-10-24'::date)) - 22, -- Années d'expérience estimées (âge - 22 ans formation)
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u
WHERE u.email = 'dib.jalila-enseignant@tarl.ma'
ON CONFLICT (user_id) DO NOTHING;

-- 2. Salima Bougar - Professeur de Mathématiques
INSERT INTO teachers (
    user_id,
    first_name,
    last_name,
    subject,
    school,
    hire_date,
    status,
    experience_years,
    created_at,
    updated_at
)
SELECT 
    u.id,
    'Salima',
    'Bougar',
    'Mathématiques',
    'École TARL',
    '2024-09-01',
    'ACTIVE',
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, '1990-05-06'::date)) - 22,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u
WHERE u.email = 'bougar.salima-enseignant@tarl.ma'
ON CONFLICT (user_id) DO NOTHING;

-- 3. Hassan Errachidi - Professeur d'Arabe
INSERT INTO teachers (
    user_id,
    first_name,
    last_name,
    subject,
    school,
    hire_date,
    status,
    experience_years,
    created_at,
    updated_at
)
SELECT 
    u.id,
    'Hassan',
    'Errachidi',
    'Arabe',
    'École TARL',
    '2024-09-01',
    'ACTIVE',
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, '1965-12-31'::date)) - 22,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
FROM users u
WHERE u.email = 'errachidi.hassan-enseignant@tarl.ma'
ON CONFLICT (user_id) DO NOTHING;

-- =====================================================
-- VÉRIFICATION DES INSERTIONS
-- =====================================================

\echo '========================================='
\echo 'VÉRIFICATION DES ENSEIGNANTS CRÉÉS'
\echo '========================================='

SELECT 
    u.id,
    u.email,
    u.role,
    t.first_name || ' ' || t.last_name AS nom_complet,
    t.subject AS matiere,
    t.experience_years AS annees_experience,
    t.status
FROM users u
JOIN teachers t ON u.id = t.user_id
WHERE u.email IN (
    'dib.jalila-enseignant@tarl.ma',
    'bougar.salima-enseignant@tarl.ma',
    'errachidi.hassan-enseignant@tarl.ma'
)
ORDER BY t.subject;

\echo '========================================='
\echo 'RÉSUMÉ DES COMPTES CRÉÉS:'
\echo '========================================='
\echo '1. Jalila Dib (Français) - dib.jalila-enseignant@tarl.ma / dib2025!'
\echo '2. Salima Bougar (Mathématiques) - bougar.salima-enseignant@tarl.ma / bougar2025!'
\echo '3. Hassan Errachidi (Arabe) - errachidi.hassan-enseignant@tarl.ma / errachidi2025!'
\echo '========================================='
\echo 'Tous les enseignants ont été créés pour CE6!'
\echo '========================================='
