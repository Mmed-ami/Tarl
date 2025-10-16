-- ================================================================
-- AJOUT DE LA COLONNE GENDER A LA TABLE USERS
-- ================================================================

-- Ajouter la colonne gender
ALTER TABLE users 
ADD COLUMN IF NOT EXISTS gender VARCHAR(10);

-- Ajouter une contrainte pour valider les valeurs
ALTER TABLE users 
ADD CONSTRAINT users_gender_check 
CHECK (gender IS NULL OR gender IN ('MALE', 'FEMALE'));

-- Creer un index pour ameliorer les performances
CREATE INDEX IF NOT EXISTS idx_users_gender ON users(gender);

-- Afficher la structure mise a jour
\d users

