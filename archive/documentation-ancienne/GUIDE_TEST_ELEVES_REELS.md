# Guide de Test - Affichage des Élèves Réels

## Vue d'ensemble

Ce guide vous explique comment tester l'affichage des élèves réellement inscrits dans la base de données `tarl_users` sur la page de gestion des élèves.

## URL de Test

**Page de gestion des élèves :** `http://localhost:3001/students-list`

**Navigation :** `http://localhost:3001/system-management` → Clic sur "Gestion des Élèves"

## Modifications Apportées

### 1. Page StudentsListPage Améliorée
- **Statistiques en temps réel** : Affichage du nombre total d'élèves, élèves avec niveau, écoles, et récemment inscrits
- **Interface améliorée** : Meilleur affichage des données avec badges colorés
- **Gestion d'erreur** : Messages informatifs quand aucun élève n'est trouvé
- **Boutons d'action** : Actualisation et navigation améliorées

### 2. Endpoint Backend
- **URL** : `GET /api/users/students`
- **Service** : `auth-service` (port 8081)
- **Gateway** : Route via `http://localhost:8080/api/users/students`

## Comment Tester

### 1. Démarrer les Services

```bash
# Démarrer le backend
cd backend
./start-backend.ps1

# Démarrer le frontend
cd frontend
npm run dev
```

### 2. Tester l'Endpoint Directement

```bash
# Test de l'endpoint
node test-students-endpoint.js

# Ou avec curl
curl http://localhost:8080/api/users/students
```

### 3. Tester l'Interface Web

1. **Connectez-vous** en tant qu'administrateur
2. **Naviguez** vers `http://localhost:3001/system-management`
3. **Cliquez** sur "Gestion des Élèves" dans la section "Gestion des Utilisateurs"
4. **Vérifiez** que la page affiche les élèves réels

## Données Affichées

### Statistiques
- **Total Élèves** : Nombre total d'élèves dans la base
- **Avec Niveau** : Élèves ayant un niveau défini (CE1-CE6)
- **Écoles** : Nombre d'écoles uniques
- **Récemment Inscrits** : Élèves inscrits dans les 30 derniers jours

### Tableau des Élèves
- **Nom et Prénom** : Informations personnelles
- **Email** : Adresse email de l'élève
- **Niveau** : Niveau scolaire (CE1-CE6) avec badge coloré
- **École** : École d'appartenance avec badge coloré
- **Date d'inscription** : Date de création du compte

### Fonctionnalités
- **Recherche** : Par nom, prénom ou email
- **Filtrage** : Par niveau scolaire
- **Actualisation** : Bouton pour recharger les données
- **Navigation** : Retour vers la gestion système

## Gestion des Cas d'Erreur

### Aucun Élève Trouvé
- Message informatif avec icône
- Bouton d'actualisation
- Distinction entre "aucun élève" et "aucun résultat de recherche"

### Erreur de Connexion
- Message d'erreur clair
- Bouton de réessai
- Logs dans la console pour le débogage

### Données Manquantes
- Affichage de "Non défini" avec badge gris
- Gestion gracieuse des champs vides
- Formatage approprié des dates

## Vérifications

### ✅ Checklist de Test

- [ ] L'endpoint `/api/users/students` répond correctement
- [ ] La page affiche les élèves de la base de données
- [ ] Les statistiques sont calculées correctement
- [ ] La recherche fonctionne
- [ ] Le filtrage par niveau fonctionne
- [ ] Les badges colorés s'affichent correctement
- [ ] La gestion d'erreur fonctionne
- [ ] Les boutons d'action sont fonctionnels
- [ ] La navigation fonctionne

### 🔍 Points d'Attention

1. **Base de Données** : Vérifiez que la base `tarl_users` contient des élèves
2. **Authentification** : Assurez-vous d'être connecté en tant qu'admin
3. **Services** : Vérifiez que tous les services backend sont démarrés
4. **CORS** : L'API doit accepter les requêtes du frontend

## Dépannage

### Problèmes Courants

1. **"Failed to fetch"** :
   - Vérifiez que le backend est démarré
   - Vérifiez l'URL de l'API dans les variables d'environnement

2. **Aucun élève affiché** :
   - Vérifiez que la base de données contient des élèves
   - Vérifiez les logs du backend
   - Testez l'endpoint directement

3. **Erreurs d'authentification** :
   - Vérifiez que vous êtes connecté
   - Vérifiez la validité du token JWT

### Logs Utiles

```bash
# Logs du backend
tail -f backend/auth-service/logs/application.log

# Logs du frontend (console du navigateur)
# Ouvrez les outils de développement (F12)
```

## Structure des Données

### Format de l'Élève
```json
{
  "id": 1,
  "email": "eleve@example.com",
  "firstName": "Jean",
  "lastName": "Dupont",
  "role": "STUDENT",
  "classLevel": "CE3",
  "school": "École Primaire Centrale",
  "createdAt": "2024-01-15T10:30:00Z",
  "updatedAt": "2024-01-15T10:30:00Z"
}
```

### Niveaux Supportés
- CE1, CE2, CE3, CE4, CE5, CE6 (selon les spécifications TARL)

---

**Note** : Cette page affiche uniquement les élèves avec le rôle "STUDENT" de la base de données `tarl_users`.
