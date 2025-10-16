-- Script pour mettre à jour les emails des élèves existants
-- Format: nom-prenom.student@tarl.ma

-- Fonction pour nettoyer et formater les noms (enlever accents, espaces, etc.)
CREATE OR REPLACE FUNCTION clean_name(input_text TEXT) RETURNS TEXT AS $$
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
                                        REPLACE(input_text, 'é', 'e'),
                                        'è', 'e'),
                                    'ê', 'e'),
                                'à', 'a'),
                            'ç', 'c'),
                        'ï', 'i'),
                    'ô', 'o'),
                ' ', '-'),
            'El ', 'el')
    );
END;
$$ LANGUAGE plpgsql;

-- Mettre à jour les emails des utilisateurs/étudiants existants
DO $$
DECLARE
    student_record RECORD;
    new_email TEXT;
    counter INTEGER := 0;
BEGIN
    RAISE NOTICE '═══════════════════════════════════════════════';
    RAISE NOTICE '  MISE À JOUR DES EMAILS DES ÉLÈVES';
    RAISE NOTICE '═══════════════════════════════════════════════';
    RAISE NOTICE '';
    
    -- Parcourir tous les élèves
    FOR student_record IN 
        SELECT s.id as student_id, s.user_id, s.first_name, s.last_name, u.email as old_email
        FROM students s
        JOIN users u ON s.user_id = u.id
        WHERE u.role = 'STUDENT'
        ORDER BY s.id
    LOOP
        -- Générer le nouvel email: nom-prenom.student@tarl.ma
        new_email := clean_name(student_record.last_name) || '-' || 
                     clean_name(student_record.first_name) || 
                     '.student@tarl.ma';
        
        -- Gérer les doublons en ajoutant le student_id si l'email existe déjà
        IF EXISTS (SELECT 1 FROM users WHERE email = new_email AND id != student_record.user_id) THEN
            new_email := clean_name(student_record.last_name) || '-' || 
                         clean_name(student_record.first_name) || 
                         student_record.student_id || '.student@tarl.ma';
        END IF;
        
        -- Mettre à jour l'email dans la table users
        UPDATE users 
        SET email = new_email 
        WHERE id = student_record.user_id;
        
        counter := counter + 1;
        
        -- Afficher les 10 premiers
        IF counter <= 10 THEN
            RAISE NOTICE '  % → %', student_record.old_email, new_email;
        END IF;
        
        -- Afficher la progression tous les 100
        IF counter % 100 = 0 THEN
            RAISE NOTICE '✓ % emails mis à jour...', counter;
        END IF;
    END LOOP;
    
    RAISE NOTICE '';
    RAISE NOTICE '═══════════════════════════════════════════════';
    RAISE NOTICE '✅ % emails mis à jour avec succès!', counter;
    RAISE NOTICE '═══════════════════════════════════════════════';
    
END $$;

-- Afficher quelques exemples
SELECT 
    '═══════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  EXEMPLES D''EMAILS MIS À JOUR' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════' as separator;

SELECT 
    s.first_name || ' ' || s.last_name as "Nom complet",
    s.class_level as "Niveau",
    u.email as "Nouvel email"
FROM students s
JOIN users u ON s.user_id = u.id
WHERE u.role = 'STUDENT'
ORDER BY s.id
LIMIT 10;

-- Nettoyer la fonction temporaire
DROP FUNCTION IF EXISTS clean_name(TEXT);

-- Afficher les statistiques
SELECT 
    '═══════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  STATISTIQUES' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════' as separator;

SELECT 
    COUNT(*) || ' emails d''élèves mis à jour' as info
FROM users u
JOIN students s ON u.id = s.user_id
WHERE u.email LIKE '%.student%@tarl.ma';

SELECT 
    '═══════════════════════════════════════════════' as separator
UNION ALL
SELECT 
    '✅ Format: nom-prenom.studentID@tarl.ma' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════════════' as separator;

