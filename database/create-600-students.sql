-- Script pour créer 600 élèves répartis sur 6 niveaux (CE1 à CE6)
-- 100 élèves par niveau

-- Base de données: tarl_users

-- Supprimer les élèves de test existants (optionnel)
-- DELETE FROM students WHERE email LIKE 'eleve%@tarl.ma';
-- DELETE FROM users WHERE email LIKE 'eleve%@tarl.ma';

-- Fonction pour générer des prénoms variés
CREATE OR REPLACE FUNCTION get_random_firstname(index_val INTEGER) RETURNS TEXT AS $$
DECLARE
    prenoms TEXT[] := ARRAY[
        'Ahmed', 'Mohammed', 'Ali', 'Hassan', 'Omar', 'Youssef', 'Karim', 'Said', 'Amine', 'Mehdi',
        'Fatima', 'Aicha', 'Khadija', 'Sanae', 'Salma', 'Nadia', 'Laila', 'Sara', 'Imane', 'Zineb',
        'Hamza', 'Bilal', 'Zakaria', 'Othmane', 'Ayoub', 'Anass', 'Walid', 'Reda', 'Tarik', 'Rachid',
        'Houda', 'Meriem', 'Samira', 'Amina', 'Rim', 'Hind', 'Souad', 'Najat', 'Loubna', 'Latifa',
        'Khalid', 'Driss', 'Mustapha', 'Samir', 'Nabil', 'Jamal', 'Fouad', 'Aziz', 'Mounir', 'Hicham',
        'Karima', 'Nabila', 'Soraya', 'Wafa', 'Hanane', 'Yasmine', 'Majda', 'Rachida', 'Siham', 'Malika'
    ];
BEGIN
    RETURN prenoms[(index_val % array_length(prenoms, 1)) + 1];
END;
$$ LANGUAGE plpgsql;

-- Fonction pour générer des noms de famille variés
CREATE OR REPLACE FUNCTION get_random_lastname(index_val INTEGER) RETURNS TEXT AS $$
DECLARE
    noms TEXT[] := ARRAY[
        'Alami', 'Bennani', 'El Amrani', 'Idrissi', 'Fassi', 'Alaoui', 'Berrada', 'Tazi', 'Sefrioui', 'Bennis',
        'El Fassi', 'Chraibi', 'Lahlou', 'Bensaid', 'El Ouazzani', 'Kettani', 'Lazrak', 'Mekouar', 'Sqalli', 'Benslimane',
        'El Malki', 'Benjelloun', 'Benkirane', 'Cherkaoui', 'Filali', 'Ghazzali', 'Hamdaoui', 'Jazouli', 'Kadiri', 'Lamrani',
        'Mahjoubi', 'Naciri', 'Ouazzani', 'Qadiri', 'Raissouni', 'Senhaji', 'Taibi', 'Yousfi', 'Zahiri', 'Zniber',
        'Amrani', 'Bouazza', 'Chaoui', 'Dari', 'Elalami', 'Fathi', 'Guessous', 'Hafidi', 'Ibrahimi', 'Jilali',
        'Kabbaj', 'Lahrichi', 'Mansouri', 'Nejjar', 'Omari', 'Qadri', 'Rahhali', 'Saadi', 'Tahiri', 'Wahbi'
    ];
BEGIN
    RETURN noms[(index_val % array_length(noms, 1)) + 1];
END;
$$ LANGUAGE plpgsql;

-- Script principal pour créer 600 élèves
DO $$
DECLARE
    user_id_var BIGINT;
    i INTEGER;
    level_name TEXT;
    prenom TEXT;
    nom TEXT;
    email_addr TEXT;
    date_naiss DATE;
    counter INTEGER := 0;
BEGIN
    -- Désactiver temporairement les triggers pour améliorer les performances
    SET session_replication_role = replica;
    
    RAISE NOTICE 'Début de la création de 600 élèves...';
    RAISE NOTICE '═══════════════════════════════════════';
    
    FOR i IN 1..600 LOOP
        -- Déterminer le niveau (100 élèves par niveau)
        IF i <= 100 THEN 
            level_name := 'CE1';
        ELSIF i <= 200 THEN 
            level_name := 'CE2';
        ELSIF i <= 300 THEN 
            level_name := 'CE3';
        ELSIF i <= 400 THEN 
            level_name := 'CE4';
        ELSIF i <= 500 THEN 
            level_name := 'CE5';
        ELSE 
            level_name := 'CE6';
        END IF;
        
        -- Générer un prénom et nom variés
        prenom := get_random_firstname(i);
        nom := get_random_lastname(i * 3);
        -- Format email: nom-prenom.student@tarl.ma (en minuscules, sans accents)
        -- Si doublon, ajouter un suffixe numérique
        email_addr := LOWER(
            REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
                nom || '-' || prenom, ' ', '-'), 'é', 'e'), 'è', 'e'), 'ï', 'i'), 'à', 'a'), 'El ', 'el')
            || '.student@tarl.ma'
        );
        
        -- Gérer les doublons en ajoutant un suffixe si nécessaire
        IF EXISTS (SELECT 1 FROM users WHERE email = email_addr) THEN
            email_addr := LOWER(
                REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
                    nom || '-' || prenom, ' ', '-'), 'é', 'e'), 'è', 'e'), 'ï', 'i'), 'à', 'a'), 'El ', 'el')
                || i || '.student@tarl.ma'
            );
        END IF;
        
        -- Générer une date de naissance aléatoire (entre 6 et 12 ans)
        date_naiss := CURRENT_DATE - INTERVAL '6 years' - ((i % 6) || ' years')::INTERVAL - ((i % 365) || ' days')::INTERVAL;
        
        -- Créer l'utilisateur
        INSERT INTO users (email, password, role, is_active, created_at)
        VALUES (
            email_addr,
            LOWER(REPLACE(REPLACE(nom, ' ', ''), 'El ', 'el')) || '2025!', -- Password: nom2025!
            'STUDENT',
            true,
            CURRENT_TIMESTAMP
        )
        ON CONFLICT (email) DO NOTHING
        RETURNING id INTO user_id_var;
        
        -- Si l'utilisateur a été créé, créer l'élève
        IF user_id_var IS NOT NULL THEN
            INSERT INTO students (
                user_id, 
                first_name, 
                last_name, 
                date_of_birth,
                class_level, 
                school,
                parent_name,
                parent_email,
                parent_phone,
                enrollment_date,
                status,
                created_at
            )
            VALUES (
                user_id_var,
                prenom,
                nom,
                date_naiss,
                level_name,
                'École TARL Maroc',
                'Parent ' || nom,
                'parent.' || LOWER(REPLACE(REPLACE(nom, ' ', '-'), 'El ', 'el')) || '-' || LOWER(REPLACE(prenom, ' ', '-')) || '@tarl.ma',
                '+212' || LPAD((600000000 + i)::TEXT, 9, '0'),
                CURRENT_DATE - ((i % 365) || ' days')::INTERVAL,
                'ACTIVE',
                CURRENT_TIMESTAMP
            );
            
            counter := counter + 1;
            
            -- Afficher la progression tous les 100 élèves
            IF counter % 100 = 0 THEN
                RAISE NOTICE '✓ % élèves créés...', counter;
            END IF;
        END IF;
    END LOOP;
    
    -- Réactiver les triggers
    SET session_replication_role = DEFAULT;
    
    RAISE NOTICE '═══════════════════════════════════════';
    RAISE NOTICE '✅ Création terminée: % élèves créés avec succès!', counter;
    
END $$;

-- Afficher les statistiques
SELECT 
    '═══════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  STATISTIQUES DES ÉLÈVES CRÉÉS' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════' as separator;

SELECT 
    class_level as "Niveau",
    COUNT(*) as "Nombre d'élèves",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 2) || '%' as "Pourcentage"
FROM students
GROUP BY class_level
ORDER BY class_level;

SELECT 
    '═══════════════════════════════════════' as separator
UNION ALL
SELECT 
    'Total: ' || COUNT(*) || ' élèves' as separator
FROM students;

-- Afficher quelques exemples d'élèves créés
SELECT 
    '═══════════════════════════════════════' as separator
UNION ALL
SELECT 
    '  EXEMPLES D''ÉLÈVES CRÉÉS (5 premiers)' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════' as separator;

SELECT 
    s.id,
    s.first_name || ' ' || s.last_name as "Nom complet",
    s.class_level as "Niveau",
    u.email as "Email",
    TO_CHAR(s.date_of_birth, 'DD/MM/YYYY') as "Date naissance"
FROM students s
JOIN users u ON s.user_id = u.id
ORDER BY s.id DESC
LIMIT 5;

-- Nettoyer les fonctions temporaires
DROP FUNCTION IF EXISTS get_random_firstname(INTEGER);
DROP FUNCTION IF EXISTS get_random_lastname(INTEGER);

-- Message final
SELECT 
    '═══════════════════════════════════════' as separator
UNION ALL
SELECT 
    '✅ 600 élèves créés avec succès!' as separator
UNION ALL
SELECT 
    '   Niveaux: CE1 (100), CE2 (100),' as separator
UNION ALL
SELECT 
    '           CE3 (100), CE4 (100),' as separator
UNION ALL
SELECT 
    '           CE5 (100), CE6 (100)' as separator
UNION ALL
SELECT 
    '═══════════════════════════════════════' as separator;

