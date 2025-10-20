-- ============================================================================
-- IMPORT DES ÉLÈVES DEPUIS LE FICHIER CSV
-- ============================================================================
-- Source : archive/fichiers-csv/donnees_etudiants_complet.csv
-- Total : 826 élèves
-- ============================================================================

\c tarl_users;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  IMPORT DES ÉLÈVES DEPUIS LE FICHIER CSV                    ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
    RAISE NOTICE '⚠️  IMPORTANT : Ce script va créer :';
    RAISE NOTICE '   1. Des comptes users (email + mot de passe)';
    RAISE NOTICE '   2. Des profils students (infos personnelles)';
    RAISE NOTICE '';
    RAISE NOTICE '📊 Source : archive/fichiers-csv/donnees_etudiants_complet.csv';
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 1 : Créer une table temporaire
-- ============================================================================

DROP TABLE IF EXISTS temp_students_csv;

CREATE TEMP TABLE temp_students_csv (
    email VARCHAR(255),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    date_of_birth DATE,
    gender VARCHAR(10),
    school VARCHAR(255),
    class_level VARCHAR(10),
    class_name VARCHAR(50)
);

DO $$
BEGIN
    RAISE NOTICE '✅ Table temporaire créée';
END $$;

-- ============================================================================
-- ÉTAPE 2 : Charger les données depuis le CSV
-- ============================================================================

-- IMPORTANT : Ajustez le chemin vers le fichier CSV selon votre système
-- Sous Windows : 'D:/STIDRAK/Plateforme_Tarl/archive/fichiers-csv/donnees_etudiants_complet.csv'
-- Sous Linux : '/path/to/donnees_etudiants_complet.csv'

\copy temp_students_csv FROM 'D:/STIDRAK/Plateforme_Tarl/archive/fichiers-csv/donnees_etudiants_complet.csv' WITH CSV HEADER ENCODING 'UTF8';

DO $$
DECLARE
    count_csv INTEGER;
BEGIN
    SELECT COUNT(*) INTO count_csv FROM temp_students_csv;
    RAISE NOTICE '📊 %' élèves chargés depuis le CSV', count_csv;
END $$;

-- ============================================================================
-- ÉTAPE 3 : Vérifier les données avant import
-- ============================================================================

-- Comptage par niveau
SELECT 
    '📚 RÉPARTITION PAR NIVEAU DANS LE CSV :' AS info;

SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Nombre"
FROM temp_students_csv
GROUP BY class_level
ORDER BY class_level;

-- ============================================================================
-- ÉTAPE 4 : Créer les utilisateurs et profils élèves
-- ============================================================================

DO $$
DECLARE
    csv_record RECORD;
    new_user_id BIGINT;
    count_created INTEGER := 0;
    count_skipped INTEGER := 0;
    default_password VARCHAR(255) := 'tarl2025!'; -- Mot de passe par défaut
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🔄 Début de l''import...';
    RAISE NOTICE '';
    
    FOR csv_record IN SELECT * FROM temp_students_csv LOOP
        -- Vérifier si l'email existe déjà
        IF EXISTS (SELECT 1 FROM users WHERE email = csv_record.email) THEN
            count_skipped := count_skipped + 1;
            CONTINUE;
        END IF;
        
        -- Créer l'utilisateur
        INSERT INTO users (email, password, role, is_active, created_at, updated_at)
        VALUES (
            csv_record.email,
            default_password,  -- À changer par un hash BCrypt en production
            'STUDENT',
            true,
            CURRENT_TIMESTAMP,
            CURRENT_TIMESTAMP
        )
        RETURNING id INTO new_user_id;
        
        -- Créer le profil élève
        INSERT INTO students (
            user_id,
            first_name,
            last_name,
            date_of_birth,
            class_level,
            school,
            status,
            enrollment_date,
            created_at,
            updated_at
        ) VALUES (
            new_user_id,
            csv_record.first_name,
            csv_record.last_name,
            csv_record.date_of_birth,
            csv_record.class_level,
            csv_record.school,
            'ACTIVE',
            CURRENT_DATE,
            CURRENT_TIMESTAMP,
            CURRENT_TIMESTAMP
        );
        
        count_created := count_created + 1;
        
        -- Afficher la progression tous les 100 élèves
        IF count_created % 100 = 0 THEN
            RAISE NOTICE '   ✓ % élèves créés...', count_created;
        END IF;
    END LOOP;
    
    RAISE NOTICE '';
    RAISE NOTICE '✅ Import terminé !';
    RAISE NOTICE '   • Créés : %', count_created;
    RAISE NOTICE '   • Ignorés (déjà existants) : %', count_skipped;
    RAISE NOTICE '';
END $$;

-- ============================================================================
-- ÉTAPE 5 : Vérification finale
-- ============================================================================

SELECT 
    '📊 VÉRIFICATION APRÈS IMPORT :' AS info;

SELECT 
    class_level AS "Niveau",
    COUNT(*) AS "Nombre d''élèves"
FROM students
GROUP BY class_level
ORDER BY class_level;

SELECT 
    '📈 TOTAL ÉLÈVES' AS "Statistique",
    COUNT(*) AS "Nombre"
FROM students;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '╔══════════════════════════════════════════════════════════════╗';
    RAISE NOTICE '║  ✅ IMPORT TERMINÉ                                          ║';
    RAISE NOTICE '║                                                              ║';
    RAISE NOTICE '║  Mot de passe par défaut : tarl2025!                        ║';
    RAISE NOTICE '║  Les élèves peuvent se connecter avec leur email           ║';
    RAISE NOTICE '╚══════════════════════════════════════════════════════════════╝';
    RAISE NOTICE '';
END $$;

-- Nettoyer la table temporaire
DROP TABLE IF EXISTS temp_students_csv;

