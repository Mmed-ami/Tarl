# 👤 Guide de Création de l'Administrateur ELBOUHALI Mohammed Amine

## 📋 Vue d'ensemble

Ce guide explique comment créer et configurer l'administrateur principal **ELBOUHALI Mohammed Amine** dans la plateforme TARL.

---

## 📧 Informations de l'Administrateur

| Information | Valeur |
|------------|--------|
| **Nom complet** | Mohammed Amine ELBOUHALI |
| **Email** | mohammed.elbouhali@tarl.ma |
| **Mot de passe** | elbouhali2025! |
| **Rôle** | ADMIN |
| **Département** | Direction Générale |
| **Niveau d'accès** | SUPER (Tous les droits) |
| **Permissions** | ALL_ACCESS, USER_MANAGEMENT, SYSTEM_CONFIG, ANALYTICS, CONTENT_MANAGEMENT |

---

## 🚀 Méthode 1 : Script Automatique (Recommandé)

### Option A : Via Batch (Double-clic)

1. **Naviguez vers le dossier** `database/`
2. **Double-cliquez** sur `creer-admin-elbouhali.bat`
3. **Confirmez** en tapant `O` et appuyez sur Entrée
4. **Attendez** que le script termine

### Option B : Via PowerShell

```powershell
cd database
.\creer-admin-elbouhali.ps1
```

---

## 🛠️ Méthode 2 : Exécution Manuelle SQL

Si vous préférez exécuter le SQL manuellement :

```bash
# Définir le mot de passe PostgreSQL
set PGPASSWORD=SecureP@ssw0rd2023

# Exécuter le script SQL
psql -h localhost -p 5433 -U postgres -d tarl_users -f create-admin-elbouhali.sql
```

---

## ✅ Vérification de la Création

### Vérifier via SQL

```sql
-- Se connecter à tarl_users
\c tarl_users;

-- Vérifier l'utilisateur
SELECT 
    u.id,
    u.email,
    u.role,
    u.is_active,
    a.first_name || ' ' || a.last_name as full_name,
    a.department,
    a.access_level
FROM users u
JOIN admins a ON a.user_id = u.id
WHERE u.email = 'mohammed.elbouhali@tarl.ma';
```

### Vérifier via l'Interface Web

1. Ouvrez votre navigateur et accédez à : `http://localhost:3000`
2. Connectez-vous avec :
   - **Email** : `mohammed.elbouhali@tarl.ma`
   - **Mot de passe** : `elbouhali2025!`
3. Vérifiez que le message de bienvenue affiche : **"Bienvenue, Mohammed Amine ELBOUHALI"**

---

## 🔐 Sécurité

### Format du Mot de Passe

Le mot de passe suit le format standard TARL :
- **Format** : `nom2025!`
- **Exemple** : `elbouhali2025!`
- **Stockage** : Texte clair (PlainTextPasswordEncoder)

⚠️ **Note** : Dans un environnement de production, utilisez BCrypt pour hasher les mots de passe.

### Permissions de l'Administrateur

L'administrateur ELBOUHALI a accès à **toutes** les fonctionnalités :

- ✅ **ALL_ACCESS** : Accès complet à toutes les sections
- ✅ **USER_MANAGEMENT** : Gestion des utilisateurs (création, modification, suppression)
- ✅ **SYSTEM_CONFIG** : Configuration système
- ✅ **ANALYTICS** : Accès aux statistiques et analyses
- ✅ **CONTENT_MANAGEMENT** : Gestion du contenu pédagogique

---

## 🔄 Mise à Jour de l'Administrateur

Si l'administrateur existe déjà, le script le **met à jour** automatiquement avec les nouvelles informations :

- Met à jour le prénom et le nom
- Met à jour le département
- Met à jour les permissions
- Conserve l'historique (user_id reste le même)

---

## 📁 Fichiers Créés

### 1. `create-admin-elbouhali.sql`
Script SQL principal contenant :
- Création du compte utilisateur
- Création du profil administrateur
- Configuration des préférences
- Requêtes de vérification

### 2. `creer-admin-elbouhali.ps1`
Script PowerShell avec :
- Vérification de la connexion PostgreSQL
- Exécution automatique du SQL
- Affichage coloré et détaillé
- Gestion des erreurs

### 3. `creer-admin-elbouhali.bat`
Script Batch pour :
- Exécution rapide (double-clic)
- Interface utilisateur simple
- Confirmation avant création

### 4. `GUIDE_ADMIN_ELBOUHALI.md`
Ce guide de documentation

---

## 🆘 Dépannage

### Erreur : "Impossible de se connecter à PostgreSQL"

**Solutions** :
1. Vérifiez que Docker Desktop est démarré
2. Vérifiez que les conteneurs PostgreSQL sont actifs :
   ```bash
   docker ps | findstr postgres
   ```
3. Vérifiez la connexion manuellement :
   ```bash
   psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT 1;"
   ```

### Erreur : "psql n'est pas reconnu"

**Solution** : Ajoutez PostgreSQL au PATH Windows :
1. Trouvez l'installation PostgreSQL (ex: `C:\Program Files\PostgreSQL\15\bin`)
2. Ajoutez ce chemin aux variables d'environnement système

### L'administrateur existe déjà

**Pas de problème** ! Le script utilise `ON CONFLICT DO UPDATE`, donc :
- Si l'admin n'existe pas → il est créé
- Si l'admin existe → il est mis à jour avec les nouvelles informations

---

## 📊 Structure de la Base de Données

### Table `users`
```sql
- id (BIGSERIAL)
- email (VARCHAR)
- password (VARCHAR)
- role (VARCHAR) → 'ADMIN'
- is_active (BOOLEAN)
- created_at, updated_at
```

### Table `admins`
```sql
- id (BIGSERIAL)
- user_id (BIGINT) → référence users.id
- first_name (VARCHAR) → 'Mohammed Amine'
- last_name (VARCHAR) → 'ELBOUHALI'
- department (VARCHAR) → 'Direction Générale'
- permissions (TEXT[])
- access_level (VARCHAR) → 'SUPER'
- last_access (TIMESTAMP)
- created_at, updated_at
```

### Table `user_preferences`
```sql
- id (BIGSERIAL)
- user_id (BIGINT) → référence users.id
- language (VARCHAR) → 'fr'
- theme (VARCHAR) → 'light'
- notifications_enabled (BOOLEAN)
- email_notifications (BOOLEAN)
- created_at, updated_at
```

---

## 🎯 Prochaines Étapes

Après la création de l'administrateur :

1. ✅ **Connectez-vous** à la plateforme avec les identifiants
2. ✅ **Vérifiez** que le message de bienvenue affiche le nom correct
3. ✅ **Testez** les permissions d'administration
4. ✅ **Configurez** les préférences personnelles si nécessaire

---

## 📞 Support

Si vous rencontrez des problèmes :

1. Consultez la section **Dépannage** ci-dessus
2. Vérifiez les logs PostgreSQL
3. Vérifiez les logs du backend (Auth Service - Port 8081)
4. Contactez l'équipe technique TARL

---

## 📝 Notes Importantes

- ⚠️ Le mot de passe est stocké en **texte clair** (pas de hashage BCrypt)
- ✅ L'administrateur a un accès **SUPER** (tous les droits)
- 🔄 Le script est **idempotent** (peut être exécuté plusieurs fois)
- 📧 L'email doit être **unique** dans la base de données
- 🎓 Format standardisé des identifiants TARL respecté

---

**Date de création** : 16/10/2025  
**Version** : 1.0  
**Auteur** : Plateforme TARL - Gestion des Administrateurs

