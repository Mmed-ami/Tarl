-- ============================================================================
-- CORRECTION DE LA CONTRAINTE DE CLÉ ÉTRANGÈRE
-- ============================================================================
-- Problème : students.user_id pointe vers users_old au lieu de users
-- Solution : Supprimer l'ancienne contrainte et en créer une nouvelle
-- ============================================================================

\c tarl_users;

DO $$
BEGIN
    RAISE NOTICE '';
    RAISE NOTICE '🔧 CORRECTION DE LA CONTRAINTE DE CLÉ ÉTRANGÈRE';
    RAISE NOTICE '';
END $$;

-- Supprimer l'ancienne contrainte qui pointe vers users_old
ALTER TABLE students DROP CONSTRAINT IF EXISTS students_user_id_fkey;

-- Créer la nouvelle contrainte qui pointe vers users
ALTER TABLE students DROP CONSTRAINT IF EXISTS fkdt1cjx5ve5bdabmuuf3ibrwaq;

-- Ajouter la contrainte correcte
ALTER TABLE students 
ADD CONSTRAINT students_user_id_fkey 
FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE;

DO $$
BEGIN
    RAISE NOTICE '✅ Contrainte corrigée : students.user_id -> users.id';
    RAISE NOTICE '';
END $$;

