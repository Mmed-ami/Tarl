-- =====================================================
-- STANDARDISATION DES EMAILS DES ENSEIGNANTS
-- Format: nom.prenom-enseignant@tarl.ma
-- Mot de passe: nom2025!
-- =====================================================

\c tarl_users;

\echo ''
\echo '========================================='
\echo '   STANDARDISATION DES EMAILS ENSEIGNANTS'
\echo '========================================='
\echo ''

-- Fonction pour nettoyer et formater les noms
CREATE OR REPLACE FUNCTION clean_teacher_name(input_text TEXT) RETURNS TEXT AS $$
BEGIN
    RETURN LOWER(
        REPLACE(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(
                                        REPLACE(
                                            REPLACE(
                                                REPLACE(input_text, 'é', 'e'),
                                                'è', 'e'),
                                            'ê', 'e'),
                                        'à', 'a'),
                                    'ç', 'c'),
                                'ï', 'i'),
                            'î', 'i'),
                        'ô', 'o'),
                    ' ', ''),
                'El ', 'el'),
            'Al ', 'al')
    );
END;
$$ LANGUAGE plpgsql;

\echo '📝 Mise à jour des emails et mots de passe...'
\echo ''

-- =====================================================
-- MISE À JOUR DE TOUS LES ENSEIGNANTS
-- =====================================================

DO $$
DECLARE
    teacher_record RECORD;
    new_email TEXT;
    new_password TEXT;
    counter INTEGER := 0;
BEGIN
    RAISE NOTICE '═══════════════════════════════════════════════';
    RAISE NOTICE '  MISE À JOUR DES COMPTES ENSEIGNANTS';
    RAISE NOTICE '═══════════════════════════════════════════════';
    RAISE NOTICE '';
    
    -- Parcourir tous les enseignants
    FOR teacher_record IN 
        SELECT t.id as teacher_id, 
               t.user_id, 
               t.first_name, 
               t.last_name, 
               t.subject,
               u.email as old_email,
               u.password as old_password
        FROM teachers t
        JOIN users u ON t.user_id = u.id
        WHERE u.role = 'TEACHER'
        ORDER BY t.id
    LOOP
        -- Générer le nouvel email: nom.prenom-enseignant@tarl.ma
        new_email := clean_teacher_name(teacher_record.last_name) || '.' || 
                     clean_teacher_name(teacher_record.first_name) || 
                     '-enseignant@tarl.ma';
        
        -- Générer le mot de passe: nom2025!
        new_password := clean_teacher_name(teacher_record.last_name) || '2025!';
        
        -- Gérer les doublons en ajoutant un numéro si l'email existe déjà
        IF EXISTS (SELECT 1 FROM users WHERE email = new_email AND id != teacher_record.user_id) THEN
            new_email := clean_teacher_name(teacher_record.last_name) || '.' || 
                         clean_teacher_name(teacher_record.first_name) || 
                         teacher_record.teacher_id || '-enseignant@tarl.ma';
        END IF;
        
        -- Mettre à jour l'email et le mot de passe dans la table users
        UPDATE users 
        SET email = new_email,
            password = new_password,
            updated_at = CURRENT_TIMESTAMP
        WHERE id = teacher_record.user_id;
        
        counter := counter + 1;
        
        RAISE NOTICE '✓ % % (%) → % / %', 
            teacher_record.first_name, 
            teacher_record.last_name,
            teacher_record.subject,
            new_email,
            new_password;
        
    END LOOP;
    
    RAISE NOTICE '';
    RAISE NOTICE '═══════════════════════════════════════════════';
    RAISE NOTICE '✅ % comptes enseignants mis à jour avec succès!', counter;
    RAISE NOTICE '═══════════════════════════════════════════════';
    
END $$;

-- Nettoyer la fonction temporaire
DROP FUNCTION IF EXISTS clean_teacher_name(TEXT);

\echo ''
\echo '📋 RÉCAPITULATIF DES COMPTES ENSEIGNANTS'
\echo ''

-- Afficher tous les enseignants avec leurs nouveaux identifiants
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  IDENTIFIANTS DE CONNEXION - TOUS LES ENSEIGNANTS' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator;

SELECT 
    t.first_name || ' ' || t.last_name as "Nom complet",
    t.subject as "Matière",
    t.grade_level as "Niveau",
    u.email as "Email",
    u.password as "Mot de passe"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
ORDER BY t.grade_level, t.subject, t.last_name;

\echo ''
\echo '📊 STATISTIQUES PAR MATIÈRE'
\echo ''

SELECT 
    '═══════════════════════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  RÉPARTITION PAR MATIÈRE' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator;

SELECT 
    subject as "Matière",
    COUNT(*) as "Nombre d'enseignants"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
GROUP BY subject
ORDER BY subject;

\echo ''
\echo '📊 STATISTIQUES PAR NIVEAU'
\echo ''

SELECT 
    '═══════════════════════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  RÉPARTITION PAR NIVEAU' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════════════════════' as separator;

SELECT 
    COALESCE(grade_level, 'Non assigné') as "Niveau",
    COUNT(*) as "Nombre d'enseignants"
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
GROUP BY grade_level
ORDER BY grade_level NULLS LAST;

\echo ''
\echo '========================================='
\echo '✅ STANDARDISATION TERMINÉE'
\echo '========================================='
\echo ''
\echo 'Format des emails: nom.prenom-enseignant@tarl.ma'
\echo 'Format des mots de passe: nom2025!'
\echo ''
\echo 'Exemples:'
\echo '  - dib.jalila-enseignant@tarl.ma / dib2025!'
\echo '  - bougar.salima-enseignant@tarl.ma / bougar2025!'
\echo '  - errachidi.hassan-enseignant@tarl.ma / errachidi2025!'
\echo ''


