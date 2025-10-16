-- Migration pour ajouter la colonne admin_role à la table admins
-- Cette colonne stocke le type de rôle prédéfini (super_admin, content_admin, user_admin, analyst, etc.)

-- Vérifier si la colonne existe déjà avant de l'ajouter
DO $$ 
BEGIN
    IF NOT EXISTS (
        SELECT 1 
        FROM information_schema.columns 
        WHERE table_name = 'admins' 
        AND column_name = 'admin_role'
    ) THEN
        ALTER TABLE admins 
        ADD COLUMN admin_role VARCHAR(50);
        
        -- Mettre à jour les administrateurs existants avec un rôle par défaut
        UPDATE admins 
        SET admin_role = 'super_admin' 
        WHERE admin_role IS NULL;
        
        RAISE NOTICE 'Colonne admin_role ajoutée avec succès à la table admins';
    ELSE
        RAISE NOTICE 'La colonne admin_role existe déjà dans la table admins';
    END IF;
END $$;

-- Créer un index pour améliorer les performances de recherche par rôle
CREATE INDEX IF NOT EXISTS idx_admins_admin_role ON admins(admin_role);

COMMENT ON COLUMN admins.admin_role IS 'Type de rôle administrateur prédéfini: super_admin, content_admin, user_admin, analyst, etc.';

