-- =====================================================
-- SCRIPT POUR ÉVITER LES DOUBLONS D'ÉLÈVES
-- =====================================================
-- Ce script détecte et supprime les doublons existants,
-- puis ajoute des contraintes pour empêcher les futures duplications.
-- =====================================================

\c tarl_users;

-- =====================================================
-- PARTIE 1: DÉTECTION DES DOUBLONS
-- =====================================================

-- 1.1 Détecter les doublons basés sur user_id
SELECT 
    user_id,
    COUNT(*) as nombre_doublons,
    STRING_AGG(id::TEXT, ', ') as student_ids
FROM students
GROUP BY user_id
HAVING COUNT(*) > 1
ORDER BY nombre_doublons DESC;

-- 1.2 Détecter les doublons basés sur nom, prénom et date de naissance
SELECT 
    first_name,
    last_name,
    date_of_birth,
    COUNT(*) as nombre_doublons,
    STRING_AGG(id::TEXT, ', ') as student_ids
FROM students
WHERE date_of_birth IS NOT NULL
GROUP BY first_name, last_name, date_of_birth
HAVING COUNT(*) > 1
ORDER BY nombre_doublons DESC;

-- 1.3 Détecter les doublons basés sur nom et prénom uniquement
SELECT 
    first_name,
    last_name,
    class_level,
    COUNT(*) as nombre_doublons,
    STRING_AGG(id::TEXT || ' (user_id: ' || user_id::TEXT || ')', ', ') as details
FROM students
GROUP BY first_name, last_name, class_level
HAVING COUNT(*) > 1
ORDER BY nombre_doublons DESC;

-- =====================================================
-- PARTIE 2: SAUVEGARDE DES DOUBLONS (pour référence)
-- =====================================================

-- Créer une table temporaire pour sauvegarder les doublons
CREATE TABLE IF NOT EXISTS students_duplicates_backup (
    id BIGINT,
    user_id BIGINT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    class_level VARCHAR(10),
    school VARCHAR(255),
    created_at TIMESTAMP,
    backup_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reason TEXT
);

-- Sauvegarder les doublons basés sur user_id (garder le plus récent)
INSERT INTO students_duplicates_backup (id, user_id, first_name, last_name, date_of_birth, class_level, school, created_at, reason)
SELECT 
    s.id,
    s.user_id,
    s.first_name,
    s.last_name,
    s.date_of_birth,
    s.class_level,
    s.school,
    s.created_at,
    'Doublon user_id - supprimé car pas le plus récent'
FROM students s
WHERE s.id NOT IN (
    -- Garder seulement le plus récent pour chaque user_id
    SELECT MAX(id)
    FROM students
    GROUP BY user_id
);

-- =====================================================
-- PARTIE 3: NETTOYAGE DES DOUBLONS
-- =====================================================

-- 3.1 Supprimer les doublons basés sur user_id (garder le plus récent)
DELETE FROM students
WHERE id IN (
    SELECT s.id
    FROM students s
    INNER JOIN (
        SELECT user_id, MAX(id) as max_id
        FROM students
        GROUP BY user_id
        HAVING COUNT(*) > 1
    ) dups ON s.user_id = dups.user_id AND s.id < dups.max_id
);

-- Afficher le nombre de doublons supprimés
SELECT COUNT(*) as "Nombre de doublons supprimés" 
FROM students_duplicates_backup 
WHERE backup_date >= CURRENT_TIMESTAMP - INTERVAL '1 minute';

-- =====================================================
-- PARTIE 4: AJOUT DES CONTRAINTES D'UNICITÉ
-- =====================================================

-- 4.1 Ajouter une contrainte UNIQUE sur user_id
-- Cela garantit qu'un utilisateur ne peut avoir qu'un seul profil d'élève
ALTER TABLE students
DROP CONSTRAINT IF EXISTS students_user_id_unique;

ALTER TABLE students
ADD CONSTRAINT students_user_id_unique UNIQUE (user_id);

-- 4.2 Créer un index unique pour améliorer les performances
CREATE UNIQUE INDEX IF NOT EXISTS idx_students_user_id_unique ON students(user_id);

-- =====================================================
-- PARTIE 5: VÉRIFICATION FINALE
-- =====================================================

-- 5.1 Vérifier qu'il n'y a plus de doublons sur user_id
SELECT 
    CASE 
        WHEN COUNT(*) = 0 THEN '✓ Aucun doublon sur user_id'
        ELSE '✗ ATTENTION: Il reste ' || COUNT(*) || ' doublons sur user_id'
    END as "Statut user_id"
FROM (
    SELECT user_id
    FROM students
    GROUP BY user_id
    HAVING COUNT(*) > 1
) duplicates;

-- 5.2 Afficher les statistiques finales
SELECT 
    COUNT(DISTINCT user_id) as "Nombre d'élèves uniques",
    COUNT(*) as "Nombre total d'enregistrements",
    COUNT(*) - COUNT(DISTINCT user_id) as "Différence (devrait être 0)"
FROM students;

-- 5.3 Afficher les contraintes actives sur la table students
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
WHERE rel.relname = 'students'
ORDER BY con.contype, con.conname;

-- =====================================================
-- PARTIE 6: FONCTION POUR EMPÊCHER LES DUPLICATIONS FUTURES
-- =====================================================

-- Créer une fonction trigger pour vérifier les doublons avant insertion
CREATE OR REPLACE FUNCTION prevent_duplicate_students()
RETURNS TRIGGER AS $$
BEGIN
    -- Vérifier si un élève existe déjà avec ce user_id
    IF EXISTS (SELECT 1 FROM students WHERE user_id = NEW.user_id AND id != COALESCE(NEW.id, 0)) THEN
        RAISE EXCEPTION 'Un élève existe déjà pour ce user_id (%). Duplication interdite.', NEW.user_id;
    END IF;
    
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Créer le trigger (désactivé par défaut car la contrainte UNIQUE suffit)
-- Décommenter si vous voulez un message d'erreur personnalisé
-- DROP TRIGGER IF EXISTS check_duplicate_students ON students;
-- CREATE TRIGGER check_duplicate_students
--     BEFORE INSERT OR UPDATE ON students
--     FOR EACH ROW
--     EXECUTE FUNCTION prevent_duplicate_students();

-- =====================================================
-- NOTES IMPORTANTES
-- =====================================================
-- 1. Ce script supprime automatiquement les doublons en gardant le plus récent
-- 2. Une sauvegarde des doublons est faite dans students_duplicates_backup
-- 3. La contrainte UNIQUE sur user_id empêche les futures duplications
-- 4. Vous pouvez consulter students_duplicates_backup pour voir les doublons supprimés
-- =====================================================

COMMIT;

-- Afficher le résumé final
SELECT '========================================' as "";
SELECT 'RÉSUMÉ DE L''OPÉRATION' as "";
SELECT '========================================' as "";
SELECT 'Doublons sauvegardés: ' || COUNT(*) FROM students_duplicates_backup WHERE backup_date >= CURRENT_TIMESTAMP - INTERVAL '1 minute';
SELECT 'Élèves uniques restants: ' || COUNT(DISTINCT user_id) FROM students;
SELECT 'Total enregistrements: ' || COUNT(*) FROM students;
SELECT '========================================' as "";

