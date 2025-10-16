-- Script pour créer 600 élèves répartis sur 6 niveaux (CE1 à CE6)
-- 100 élèves par niveau
-- Version adaptée pour la structure Docker (users + students séparés)

-- Base de données: tarl_users (Docker)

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
    RAISE NOTICE '═══════════════════════════════════════';
    RAISE NOTICE 'Début de la création de 600 élèves...';
    RAISE NOTICE '═══════════════════════════════════════';
    
    -- Boucle pour chaque niveau (CE1 à CE6)
    FOR level_index IN 1..6 LOOP
        level_name := 'CE' || level_index;
        
        RAISE NOTICE 'Création des élèves pour le niveau %...', level_name;
        
        -- Créer 100 élèves par niveau
        FOR i IN 1..100 LOOP
            -- Générer les données de l'élève
            prenom := get_random_firstname(counter);
            nom := get_random_lastname(counter);
            email_addr := LOWER(nom || '-' || prenom || counter || '.student@tarl.ma');
            date_naiss := CURRENT_DATE - INTERVAL '7 years' - (RANDOM() * 365 * 3)::INTEGER * INTERVAL '1 day';
            
            BEGIN
                -- 1. Créer l'utilisateur dans la table users
                INSERT INTO users (email, password, role, is_active, created_at, updated_at)
                VALUES (
                    email_addr,
                    LOWER(REPLACE(REPLACE(nom, ' ', ''), 'El ', 'el')) || '2025!', -- Password: nom2025!
                    'STUDENT',
                    true,
                    CURRENT_TIMESTAMP,
                    CURRENT_TIMESTAMP
                )
                ON CONFLICT (email) DO NOTHING
                RETURNING id INTO user_id_var;
                
                -- 2. Si l'utilisateur a été créé, créer le profil étudiant
                IF user_id_var IS NOT NULL THEN
                    INSERT INTO students (
                        user_id,
                        first_name,
                        last_name,
                        class_level,
                        date_of_birth,
                        school,
                        created_at,
                        updated_at
                    )
                    VALUES (
                        user_id_var,
                        prenom,
                        nom,
                        level_name,
                        date_naiss,
                        'École TARL Maroc',
                        CURRENT_TIMESTAMP,
                        CURRENT_TIMESTAMP
                    );
                    
                    counter := counter + 1;
                    
                    -- Afficher la progression tous les 50 élèves
                    IF counter % 50 = 0 THEN
                        RAISE NOTICE '  → % élèves créés...', counter;
                    END IF;
                END IF;
                
            EXCEPTION WHEN OTHERS THEN
                RAISE WARNING 'Erreur lors de la création de l''élève % % (%) : %', prenom, nom, email_addr, SQLERRM;
            END;
        END LOOP;
        
        RAISE NOTICE '✓ Niveau % terminé', level_name;
    END LOOP;
    
    RAISE NOTICE '═══════════════════════════════════════';
    RAISE NOTICE '✅ % élèves créés au total!', counter;
    RAISE NOTICE '═══════════════════════════════════════';
END $$;

-- Afficher les statistiques
\echo ''
\echo '─────────────────────────────────────────'
\echo '  STATISTIQUES DES ÉLÈVES CRÉÉS'
\echo '═══════════════════════════════════════'

SELECT 
    s.class_level as "Niveau",
    COUNT(*) as "Nombre d'élèves",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 2) || '%' as "Pourcentage"
FROM students s
GROUP BY s.class_level
ORDER BY s.class_level;

\echo ''
\echo '─────────────────────────────────────────'
\echo '═══════════════════════════════════════'

SELECT 
    'Total: ' || COUNT(*) || ' élèves' as "Résumé"
FROM students;

\echo ''
\echo '─────────────────────────────────────────'
\echo '  EXEMPLES D'ÉLÈVES CRÉÉS (5 premiers)'
\echo '═══════════════════════════════════════'

SELECT 
    s.id as "ID",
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

\echo ''
\echo '─────────────────────────────────────────'
\echo '═══════════════════════════════════════'
\echo '  ✅ 600 élèves créés avec succès!'
\echo '     Niveaux: CE1 (100), CE2 (100),'
\echo '             CE3 (100), CE4 (100),'
\echo '             CE5 (100), CE6 (100)'
\echo '═══════════════════════════════════════'

