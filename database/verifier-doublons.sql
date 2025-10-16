-- =====================================================
-- SCRIPT DE VÉRIFICATION DES DOUBLONS D'ÉLÈVES
-- =====================================================
-- Ce script DÉTECTE UNIQUEMENT les doublons sans les supprimer
-- Utilisez-le pour vérifier l'état de la base de données
-- =====================================================

\c tarl_users;

-- =====================================================
-- RAPPORT DE VÉRIFICATION
-- =====================================================

\echo ''
\echo '========================================'
\echo 'RAPPORT DE VÉRIFICATION DES DOUBLONS'
\echo '========================================'
\echo ''

-- =====================================================
-- 1. STATISTIQUES GÉNÉRALES
-- =====================================================

\echo '1. STATISTIQUES GÉNÉRALES'
\echo '----------------------------------------'

SELECT 
    COUNT(*) as "Total enregistrements",
    COUNT(DISTINCT user_id) as "Élèves uniques (par user_id)",
    COUNT(*) - COUNT(DISTINCT user_id) as "Différence (doublons potentiels)"
FROM students;

\echo ''

-- =====================================================
-- 2. DOUBLONS PAR USER_ID (CRITIQUE)
-- =====================================================

\echo '2. DOUBLONS PAR USER_ID (Critique)'
\echo '----------------------------------------'

DO $$
DECLARE
    duplicate_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO duplicate_count
    FROM (
        SELECT user_id
        FROM students
        GROUP BY user_id
        HAVING COUNT(*) > 1
    ) AS dups;
    
    IF duplicate_count > 0 THEN
        RAISE NOTICE '⚠️  ATTENTION: % user_id(s) ont des doublons!', duplicate_count;
    ELSE
        RAISE NOTICE '✓ Aucun doublon détecté par user_id';
    END IF;
END $$;

-- Afficher les détails des doublons par user_id
SELECT 
    user_id as "User ID",
    COUNT(*) as "Nombre de doublons",
    STRING_AGG(id::TEXT || ' (' || first_name || ' ' || last_name || ')', ', ') as "Détails"
FROM students
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC;

\echo ''

-- =====================================================
-- 3. DOUBLONS PAR NOM + PRÉNOM + DATE DE NAISSANCE
-- =====================================================

\echo '3. DOUBLONS PAR NOM + PRÉNOM + DATE DE NAISSANCE'
\echo '----------------------------------------'

DO $$
DECLARE
    duplicate_count INTEGER;
BEGIN
    SELECT COUNT(*) INTO duplicate_count
    FROM (
        SELECT first_name, last_name, date_of_birth
        FROM students
        WHERE date_of_birth IS NOT NULL
        GROUP BY first_name, last_name, date_of_birth
        HAVING COUNT(*) > 1
    ) AS dups;
    
    IF duplicate_count > 0 THEN
        RAISE NOTICE '⚠️  ATTENTION: % combinaison(s) nom+prénom+date ont des doublons!', duplicate_count;
    ELSE
        RAISE NOTICE '✓ Aucun doublon détecté par nom+prénom+date';
    END IF;
END $$;

-- Afficher les détails
SELECT 
    first_name as "Prénom",
    last_name as "Nom",
    date_of_birth as "Date de naissance",
    COUNT(*) as "Nombre",
    STRING_AGG(id::TEXT || ' (user_id: ' || user_id::TEXT || ')', ', ') as "IDs"
FROM students
WHERE date_of_birth IS NOT NULL
GROUP BY first_name, last_name, date_of_birth
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC
LIMIT 10;

\echo ''

-- =====================================================
-- 4. DOUBLONS PAR NOM + PRÉNOM + NIVEAU
-- =====================================================

\echo '4. DOUBLONS PAR NOM + PRÉNOM + NIVEAU (Moins critique)'
\echo '----------------------------------------'

SELECT 
    first_name as "Prénom",
    last_name as "Nom",
    class_level as "Niveau",
    COUNT(*) as "Nombre",
    STRING_AGG(user_id::TEXT, ', ') as "User IDs"
FROM students
GROUP BY first_name, last_name, class_level
HAVING COUNT(*) > 1
ORDER BY COUNT(*) DESC
LIMIT 10;

\echo ''

-- =====================================================
-- 5. VÉRIFICATION DES CONTRAINTES
-- =====================================================

\echo '5. CONTRAINTES D''UNICITÉ ACTIVES'
\echo '----------------------------------------'

SELECT
    con.conname as "Nom de la contrainte",
    CASE con.contype
        WHEN 'p' THEN 'PRIMARY KEY'
        WHEN 'u' THEN 'UNIQUE'
        WHEN 'f' THEN 'FOREIGN KEY'
        WHEN 'c' THEN 'CHECK'
    END as "Type",
    pg_get_constraintdef(con.oid) as "Définition"
FROM pg_constraint con
INNER JOIN pg_class rel ON rel.oid = con.conrelid
WHERE rel.relname = 'students' AND con.contype = 'u'
ORDER BY con.conname;

\echo ''

-- =====================================================
-- 6. VÉRIFICATION DE LA CONTRAINTE UNIQUE SUR USER_ID
-- =====================================================

\echo '6. STATUT DE LA CONTRAINTE UNIQUE SUR USER_ID'
\echo '----------------------------------------'

DO $$
DECLARE
    constraint_exists BOOLEAN;
BEGIN
    SELECT EXISTS (
        SELECT 1 
        FROM pg_constraint con
        INNER JOIN pg_class rel ON rel.oid = con.conrelid
        WHERE rel.relname = 'students' 
        AND con.contype = 'u'
        AND con.conname = 'students_user_id_unique'
    ) INTO constraint_exists;
    
    IF constraint_exists THEN
        RAISE NOTICE '✓ La contrainte students_user_id_unique est ACTIVE';
        RAISE NOTICE '  → Les doublons sont automatiquement prévenus';
    ELSE
        RAISE NOTICE '✗ La contrainte students_user_id_unique n''existe PAS';
        RAISE NOTICE '  → Exécutez executer-prevention-doublons.bat pour l''activer';
    END IF;
END $$;

\echo ''

-- =====================================================
-- 7. HISTORIQUE DES DOUBLONS SUPPRIMÉS
-- =====================================================

\echo '7. HISTORIQUE DES DOUBLONS SUPPRIMÉS'
\echo '----------------------------------------'

DO $$
DECLARE
    backup_table_exists BOOLEAN;
    backup_count INTEGER;
BEGIN
    -- Vérifier si la table de backup existe
    SELECT EXISTS (
        SELECT 1 
        FROM pg_tables 
        WHERE tablename = 'students_duplicates_backup'
    ) INTO backup_table_exists;
    
    IF backup_table_exists THEN
        SELECT COUNT(*) INTO backup_count FROM students_duplicates_backup;
        
        IF backup_count > 0 THEN
            RAISE NOTICE 'ℹ️  % doublon(s) sauvegardé(s) dans students_duplicates_backup', backup_count;
        ELSE
            RAISE NOTICE '✓ Table de backup existe mais est vide (aucun doublon supprimé)';
        END IF;
    ELSE
        RAISE NOTICE 'ℹ️  Table de backup n''existe pas encore (aucun nettoyage effectué)';
    END IF;
END $$;

-- Afficher les derniers doublons supprimés (si la table existe)
DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_tables WHERE tablename = 'students_duplicates_backup') THEN
        RAISE NOTICE 'Derniers doublons supprimés:';
    END IF;
END $$;

SELECT 
    id,
    first_name || ' ' || last_name as "Nom complet",
    class_level as "Niveau",
    user_id,
    TO_CHAR(backup_date, 'DD/MM/YYYY HH24:MI:SS') as "Date suppression"
FROM students_duplicates_backup
ORDER BY backup_date DESC
LIMIT 10;

\echo ''

-- =====================================================
-- 8. RECOMMANDATIONS
-- =====================================================

\echo '8. RECOMMANDATIONS'
\echo '----------------------------------------'

DO $$
DECLARE
    has_duplicates BOOLEAN;
    has_constraint BOOLEAN;
BEGIN
    -- Vérifier les doublons
    SELECT EXISTS (
        SELECT 1 FROM students GROUP BY user_id HAVING COUNT(*) > 1
    ) INTO has_duplicates;
    
    -- Vérifier la contrainte
    SELECT EXISTS (
        SELECT 1 
        FROM pg_constraint con
        INNER JOIN pg_class rel ON rel.oid = con.conrelid
        WHERE rel.relname = 'students' 
        AND con.conname = 'students_user_id_unique'
    ) INTO has_constraint;
    
    IF has_duplicates AND NOT has_constraint THEN
        RAISE NOTICE '⚠️  ACTION REQUISE:';
        RAISE NOTICE '  1. Des doublons existent';
        RAISE NOTICE '  2. La contrainte de protection n''est pas active';
        RAISE NOTICE '  → Exécutez: database\executer-prevention-doublons.bat';
    ELSIF has_duplicates AND has_constraint THEN
        RAISE NOTICE '⚠️  SITUATION ANORMALE:';
        RAISE NOTICE '  → Des doublons existent malgré la contrainte';
        RAISE NOTICE '  → Contactez l''administrateur système';
    ELSIF NOT has_duplicates AND NOT has_constraint THEN
        RAISE NOTICE 'ℹ️  PROTECTION RECOMMANDÉE:';
        RAISE NOTICE '  → Pas de doublons actuellement';
        RAISE NOTICE '  → Mais la contrainte de protection n''est pas active';
        RAISE NOTICE '  → Exécutez: database\executer-prevention-doublons.bat';
    ELSE
        RAISE NOTICE '✓ TOUT EST OK:';
        RAISE NOTICE '  → Aucun doublon détecté';
        RAISE NOTICE '  → Contrainte de protection active';
        RAISE NOTICE '  → Base de données saine';
    END IF;
END $$;

\echo ''
\echo '========================================'
\echo 'FIN DU RAPPORT'
\echo '========================================'
\echo ''

