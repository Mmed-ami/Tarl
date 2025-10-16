# Guide de Test - Gestion des Administrateurs

## 🎯 Objectif

Tester la nouvelle fonctionnalité de gestion des administrateurs dans la plateforme TARL.

## 📋 Pré-requis

1. ✅ Base de données PostgreSQL en cours d'exécution
2. ✅ Backend (auth-service) démarré
3. ✅ Frontend démarré
4. ✅ Compte administrateur existant pour se connecter

## 🚀 Étapes de Test

### Étape 1 : Appliquer la Migration SQL

```bash
# Se connecter à PostgreSQL
psql -h localhost -U postgres -d tarl_db

# Exécuter la migration
\i database/migrations/add_admin_role_column.sql

# Vérifier que la colonne a été ajoutée
\d admins

# Quitter
\q
```

**Résultat attendu** : La colonne `admin_role` apparaît dans la table `admins`.

---

### Étape 2 : Redémarrer le Backend

```bash
cd backend/auth-service

# Compiler
./mvnw clean install

# Démarrer
./mvnw spring-boot:run
```

**Résultat attendu** : Le service démarre sans erreurs sur le port 8081.

---

### Étape 3 : Redémarrer le Frontend

```bash
cd frontend

# Démarrer
npm start
```

**Résultat attendu** : Le frontend démarre sur http://localhost:3000

---

### Étape 4 : Accéder à l'Interface d'Administration

1. Ouvrir le navigateur : `http://localhost:3000`
2. Se connecter avec un compte administrateur
3. Naviguer vers **Gestion des Administrateurs** (menu principal)

**Résultat attendu** : L'onglet "Liste des Administrateurs" s'affiche par défaut avec un tableau.

---

### Étape 5 : Tester l'Affichage de la Liste

**Actions** :
- Observer les statistiques en haut (Total, Super Admins, etc.)
- Observer le tableau des administrateurs
- Tester la barre de recherche

**Résultats attendus** :
- ✅ Les cartes de statistiques affichent les bons nombres
- ✅ Le tableau affiche tous les administrateurs
- ✅ La recherche filtre correctement les résultats

---

### Étape 6 : Tester la Création d'un Administrateur

**Actions** :
1. Cliquer sur **"Ajouter un Administrateur"**
2. Remplir le formulaire :
   - Prénom : `Jean`
   - Nom : `Dupont`
   - Email : `jean.dupont@tarl.ma`
   - Rôle : `Administrateur de Contenu`
   - Mot de passe : (laisser vide pour génération auto)
3. Cliquer sur **"Créer l'Administrateur"**

**Résultats attendus** :
- ✅ Une alerte affiche : "Administrateur créé avec succès !"
- ✅ L'alerte contient l'email et le mot de passe généré (`dupont2025!`)
- ✅ La liste des administrateurs se rafraîchit
- ✅ Le nouvel admin apparaît dans le tableau

---

### Étape 7 : Vérifier dans la Base de Données

```sql
-- Vérifier dans la table users
SELECT id, email, role, is_active FROM users WHERE email = 'jean.dupont@tarl.ma';

-- Vérifier dans la table admins
SELECT * FROM admins WHERE user_id = (SELECT id FROM users WHERE email = 'jean.dupont@tarl.ma');
```

**Résultats attendus** :
- ✅ L'utilisateur existe dans `users` avec le rôle `ADMIN`
- ✅ Le profil existe dans `admins` avec :
  - `first_name` = 'Jean'
  - `last_name` = 'Dupont'
  - `admin_role` = 'content_admin'
  - `access_level` = 'SUPER'

---

### Étape 8 : Tester la Connexion du Nouvel Admin

**Actions** :
1. Se déconnecter
2. Se reconnecter avec :
   - Email : `jean.dupont@tarl.ma`
   - Mot de passe : `dupont2025!`

**Résultats attendus** :
- ✅ La connexion réussit
- ✅ Le dashboard admin s'affiche
- ✅ L'utilisateur a accès à l'interface d'administration

---

### Étape 9 : Tester l'Onglet "Rôles Prédéfinis"

**Actions** :
1. Cliquer sur l'onglet **"🔐 Rôles Prédéfinis"**

**Résultats attendus** :
- ✅ 4 cartes de rôles s'affichent :
  - Super Administrateur
  - Administrateur de Contenu
  - Administrateur des Utilisateurs
  - Analyste
- ✅ Chaque carte affiche :
  - Nom du rôle
  - Description
  - Liste des modules avec nombre d'actions
  - Total des permissions
- ✅ Le détail des modules de permissions s'affiche en dessous

---

### Étape 10 : Tester la Gestion des Permissions

**Actions** :
1. Retourner à l'onglet **"Liste des Administrateurs"**
2. Cliquer sur **"Gérer les Permissions"** pour un admin
3. Observer les modules de permissions
4. Cocher/décocher quelques permissions
5. Observer le compteur de permissions

**Résultats attendus** :
- ✅ Le modal s'ouvre avec le nom de l'admin
- ✅ Tous les modules sont affichés avec leurs actions
- ✅ Les permissions actuelles sont pré-cochées
- ✅ Le compteur se met à jour en temps réel

**Note** : La sauvegarde des permissions n'est pas encore implémentée côté backend (message "Permissions mises à jour avec succès !" simulé).

---

### Étape 11 : Tester la Suppression d'un Admin

**Actions** :
1. Cliquer sur l'icône de suppression (poubelle) pour un admin
2. Confirmer la suppression

**Résultats attendus** :
- ✅ Une confirmation s'affiche avec le nom de l'admin
- ✅ Après confirmation : "L'administrateur a été supprimé avec succès !"
- ✅ L'admin disparaît de la liste
- ✅ Les statistiques se mettent à jour

---

### Étape 12 : Vérifier la Suppression en Base

```sql
-- Vérifier que l'utilisateur a été supprimé
SELECT * FROM users WHERE email = 'jean.dupont@tarl.ma';

-- Vérifier que le profil admin a été supprimé
SELECT * FROM admins WHERE first_name = 'Jean' AND last_name = 'Dupont';
```

**Résultats attendus** :
- ✅ Aucun résultat (l'admin a été supprimé avec cascade)

---

## 🎨 Tests Visuels

### Vérifier l'UI

- [ ] Les couleurs sont cohérentes (thème rouge-orange)
- [ ] Les hover effects fonctionnent sur les boutons et cartes
- [ ] Les modals s'affichent correctement (centrés, responsive)
- [ ] Les badges de rôles ont des couleurs appropriées
- [ ] Les icons SVG s'affichent correctement
- [ ] Le tableau est responsive (scroll horizontal si nécessaire)
- [ ] Les cartes de statistiques ont des dégradés visuels

---

## 📱 Tests de Responsivité

Tester sur différentes tailles d'écran :

1. **Desktop** (≥1024px)
   - [ ] Grille de 4 colonnes pour les statistiques
   - [ ] Toutes les colonnes du tableau visibles

2. **Tablet** (768px - 1023px)
   - [ ] Grille adaptée
   - [ ] Modals correctement dimensionnés

3. **Mobile** (<768px)
   - [ ] Grille de 1 colonne pour les statistiques
   - [ ] Tableau avec scroll horizontal
   - [ ] Modals en pleine largeur

---

## ⚠️ Tests d'Erreurs

### Test 1 : Création avec champs manquants
- Action : Essayer de créer un admin sans remplir tous les champs
- Résultat attendu : Message d'erreur "Veuillez remplir tous les champs obligatoires"

### Test 2 : Création avec email existant
- Action : Essayer de créer un admin avec un email déjà utilisé
- Résultat attendu : Message d'erreur "Un utilisateur avec cet email existe déjà"

### Test 3 : Recherche sans résultats
- Action : Rechercher un nom qui n'existe pas
- Résultat attendu : Message "Aucun administrateur trouvé" avec suggestion

---

## 📊 Checklist de Validation Finale

### Fonctionnalités
- [ ] Affichage de la liste des administrateurs
- [ ] Statistiques par type de rôle
- [ ] Recherche et filtrage
- [ ] Création d'un nouvel administrateur
- [ ] Génération automatique du mot de passe
- [ ] Affichage des rôles prédéfinis
- [ ] Gestion des permissions (interface)
- [ ] Suppression d'un administrateur

### Technique
- [ ] Migration SQL appliquée
- [ ] Colonne `admin_role` dans la table `admins`
- [ ] Backend sans erreurs
- [ ] Frontend sans erreurs console
- [ ] Pas d'erreurs de linting
- [ ] API endpoints fonctionnels

### UX/UI
- [ ] Interface intuitive
- [ ] Messages de feedback clairs
- [ ] Confirmations pour actions destructives
- [ ] Design cohérent avec la plateforme
- [ ] Responsive design

---

## 🐛 En Cas de Problème

### Backend ne démarre pas
```bash
# Vérifier les logs
cd backend/auth-service
./mvnw spring-boot:run

# Vérifier PostgreSQL
sudo systemctl status postgresql
```

### Frontend affiche une erreur
```bash
# Vérifier la console du navigateur (F12)
# Vérifier les logs du frontend
cd frontend
npm start
```

### Migration SQL échoue
```bash
# Vérifier la connexion à la base
psql -h localhost -U postgres -d tarl_db

# Vérifier que la table admins existe
\dt admins
```

### L'admin créé ne peut pas se connecter
- Vérifier que le mot de passe est correct (format : `nom2025!`)
- Vérifier dans la base que `is_active = true`
- Vérifier les logs du backend lors de la tentative de connexion

---

## 📝 Notes

- Les mots de passe sont stockés en **texte clair** (PlainTextPasswordEncoder)
- Format des mots de passe : **nom2025!** (nom en minuscules + "2025!")
- L'onglet par défaut est maintenant "Liste des Administrateurs"
- La sauvegarde des permissions individuelles nécessitera un endpoint dédié

---

## ✅ Résultat Final

Si tous les tests passent, vous devriez avoir :
- ✅ Une interface complète de gestion des administrateurs
- ✅ 4 types de rôles prédéfinis
- ✅ Possibilité de créer, visualiser, et supprimer des admins
- ✅ Système de permissions granulaires (interface prête)
- ✅ Statistiques en temps réel

---

**Durée estimée des tests** : 20-30 minutes  
**Niveau de difficulté** : Facile à Moyen

