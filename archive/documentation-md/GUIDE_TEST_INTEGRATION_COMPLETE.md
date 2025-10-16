# 🧪 GUIDE DE TEST COMPLET - INTÉGRATION TESTS DE POSITIONNEMENT

## 📋 Ce qui a été fait

### ✅ Backend (Java Spring Boot)
1. **Nouveau endpoint** : `GET /api/placement-tests/{level}/{subject}/objectives`
   - Fichier : `backend/assessment-service/src/main/java/com/tarl/assessmentservice/controller/PlacementTestController.java`
   - Méthode : `getObjectivesByLevelAndSubject()`

2. **Service** : Méthode `getObjectivesByLevelAndSubject()` dans PlacementTestService
   - Fichier : `backend/assessment-service/src/main/java/com/tarl/assessmentservice/service/PlacementTestService.java`
   - Récupère les objectifs et questions depuis PostgreSQL

### ✅ Frontend (React)
1. **Service API** : `frontend/src/services/placementTestManagementService.js`
   - Fonction : `getObjectivesByLevelAndSubject()`
   - Gestion des appels API

2. **Page modifiée** : `frontend/src/pages/AdminPlacementTestsPage.jsx`
   - Intégration avec l'API backend
   - Chargement dynamique des données
   - Indicateurs de chargement et erreurs

---

## 🚀 ÉTAPES DE TEST

### 1️⃣ **Vérifier que la base de données contient les données**

```powershell
# Se connecter à PostgreSQL
psql -U postgres -d tarl_assessments

# Vérifier les tests
SELECT id, subject, level, level_display_name FROM placement_tests;

# Vérifier les objectifs pour CE6 Maths
SELECT o.id, o.objective_number, o.title, o.questions_count 
FROM placement_test_objectives o
JOIN placement_tests t ON o.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths'
ORDER BY o.objective_number;

# Vérifier les questions
SELECT COUNT(*) FROM placement_test_questions q
JOIN placement_tests t ON q.test_id = t.id
WHERE t.level = 'ce6' AND t.subject = 'maths';

# Quitter PostgreSQL
\q
```

**Résultat attendu** :
- Au moins 1 test pour CE6 Maths
- 6 objectifs pour CE6 Maths
- 20 questions pour CE6 Maths

---

### 2️⃣ **Importer les données CE6 Maths si elles n'existent pas**

```powershell
# Si les données n'existent pas, les importer
psql -U postgres -d tarl_assessments -f database/import_test_ce6_maths_complete.sql
```

---

### 3️⃣ **Démarrer le backend**

```powershell
# Depuis le dossier racine du projet
cd backend/assessment-service

# Compiler et démarrer (si pas déjà fait)
mvn spring-boot:run
```

**Vérifier** : Le service doit démarrer sur **http://localhost:8082**

---

### 4️⃣ **Tester l'API directement (optionnel)**

Ouvrir un navigateur ou Postman et tester :

```
GET http://localhost:8082/api/placement-tests/ce6/maths/objectives
```

**Avec authentification** (remplacer TOKEN par votre token JWT) :
```
Authorization: Bearer YOUR_TOKEN_HERE
```

**Résultat attendu** : JSON avec 6 objectifs et leurs questions

---

### 5️⃣ **Démarrer le frontend**

```powershell
# Depuis le dossier frontend
cd frontend

# Installer les dépendances si nécessaire
npm install

# Démarrer le serveur de développement
npm start
```

**Vérifier** : Le frontend doit s'ouvrir sur **http://localhost:3001**

---

### 6️⃣ **Se connecter à la plateforme**

1. Aller sur **http://localhost:3001**
2. Se connecter avec un compte **admin** ou **enseignant**

Exemples de comptes (selon votre base de données) :
- Email : `admin@tarl.ma` / Mot de passe : `admin2025!`
- Email : `prof1@tarl.ma` / Mot de passe : `prof2025!`

---

### 7️⃣ **Accéder à la page Tests de Positionnement**

1. Aller dans le **Dashboard** (`/dashboard`)
2. Cliquer sur l'onglet **"Tests"**
3. Vous devriez voir la nouvelle interface avec :
   - **Sidebar gauche** : Niveaux CE1-CE6
   - **Contenu principal** : 3 matières (Maths, Français, Arabe)

---

### 8️⃣ **Vérifier le chargement des données**

#### Test 1 : CE6 - Mathématiques
1. Sélectionner **CE6** dans la sidebar
2. Observer le message : **"Chargement des données depuis la base de données..."**
3. Après chargement, vous devriez voir :
   - **6 objectifs** pour Mathématiques
   - Chaque objectif avec ses **questions**
   - Les **réponses** (fond vert)
   - Les **explications** (fond bleu)

**Objectifs attendus** :
- Obj 1: Numération et Sens du Nombre (4 questions)
- Obj 2: Calculs Opératoires (5 questions)
- Obj 3: Mesures et Grandeurs (3 questions)
- Obj 4: Géométrie (2 questions)
- Obj 5: Organisation et Gestion de Données (2 questions)
- Obj 6: Résolution de Problèmes (4 questions)

#### Test 2 : CE6 - Français et Arabe
1. Vérifier les sections **Français** et **Arabe**
2. Elles devraient afficher : **"Aucun objectif défini pour ce niveau"**
   (Car nous n'avons importé que les données de Mathématiques)

#### Test 3 : Autres niveaux (CE1-CE5)
1. Sélectionner **CE1**, **CE2**, etc.
2. Toutes les matières devraient afficher : **"Aucun objectif défini pour ce niveau"**
   (Sauf si vous avez les données pour CE1 hardcodées qui s'afficheront en attendant les données de la DB)

---

### 9️⃣ **Vérifier la console du navigateur**

1. Ouvrir les **DevTools** (F12)
2. Aller dans l'onglet **Console**
3. Vérifier qu'il n'y a **pas d'erreurs rouges**

**Messages attendus** :
```
Erreur chargement CE6/Français: HTTP error... (normal si pas de données)
Erreur chargement CE6/Arabe: HTTP error... (normal si pas de données)
```

---

## ✅ CHECKLIST DE VÉRIFICATION

### Backend
- [ ] PostgreSQL fonctionne
- [ ] Base de données `tarl_assessments` existe
- [ ] Données CE6 Maths importées (6 objectifs, 20 questions)
- [ ] Service `assessment-service` démarre correctement (port 8082)
- [ ] Endpoint `/api/placement-tests/ce6/maths/objectives` répond

### Frontend
- [ ] Service frontend démarre (port 3001)
- [ ] Connexion admin/enseignant fonctionne
- [ ] Navigation vers `/dashboard/tests` fonctionne
- [ ] Sidebar affiche CE1-CE6
- [ ] Sélection d'un niveau fonctionne
- [ ] Données CE6 Maths s'affichent correctement
- [ ] Indicateur de chargement apparaît
- [ ] Pas d'erreurs dans la console

---

## 🐛 PROBLÈMES COURANTS

### Problème 1 : "Erreur lors du chargement des données"

**Causes possibles** :
1. Backend pas démarré
2. Base de données pas accessible
3. Données pas importées

**Solutions** :
```powershell
# Vérifier backend
curl http://localhost:8082/actuator/health

# Vérifier PostgreSQL
psql -U postgres -c "SELECT 1;"

# Réimporter les données
psql -U postgres -d tarl_assessments -f database/import_test_ce6_maths_complete.sql
```

---

### Problème 2 : "Aucun objectif défini" pour CE6 Maths

**Cause** : Données pas dans la base

**Solution** :
```powershell
# Vérifier si les données existent
psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM placement_tests WHERE level='ce6' AND subject='maths';"

# Si résultat = 0, importer
psql -U postgres -d tarl_assessments -f database/import_test_ce6_maths_complete.sql
```

---

### Problème 3 : CORS Error

**Cause** : Configuration CORS du backend

**Solution** :
Vérifier `backend/assessment-service/src/main/resources/application.properties` :
```properties
# CORS configuration
cors.allowed-origins=http://localhost:3000,http://localhost:3001
```

---

### Problème 4 : 401 Unauthorized

**Cause** : Token JWT invalide ou expiré

**Solution** :
1. Se déconnecter
2. Se reconnecter
3. Retourner sur `/dashboard/tests`

---

## 📊 RÉSULTAT ATTENDU FINAL

Quand tout fonctionne correctement, vous devriez voir :

```
┌─────────────────────────────────────────────────────────────┐
│ Sidebar         │ Contenu Principal                         │
├─────────────────┼───────────────────────────────────────────┤
│ Niveaux         │ Tests de Positionnement - CE6             │
│                 │ ↓ Chargement...                           │
│ ● CE1           │                                           │
│   CE2           │ 🔢 Mathématiques                          │
│   CE3           │ ├─ Obj 1: Numération... (4 questions)    │
│   CE4           │ ├─ Obj 2: Calculs... (5 questions)       │
│   CE5           │ ├─ Obj 3: Mesures... (3 questions)       │
│ ✓ CE6           │ ├─ Obj 4: Géométrie (2 questions)        │
│                 │ ├─ Obj 5: Données (2 questions)          │
│                 │ └─ Obj 6: Problèmes (4 questions)        │
│                 │                                           │
│                 │ 📝 Français                               │
│                 │ └─ Aucun objectif défini                 │
│                 │                                           │
│                 │ 📖 Arabe                                  │
│                 │ └─ Aucun objectif défini                 │
└─────────────────┴───────────────────────────────────────────┘
```

---

## 🎯 PROCHAINES ÉTAPES

Si tout fonctionne :
1. ✅ **Importer les données** pour les autres niveaux (CE1-CE5)
2. ✅ **Importer les données** pour Français et Arabe
3. ✅ **Implémenter les fonctionnalités** d'ajout/modification/suppression d'objectifs
4. ✅ **Ajouter la validation** des formulaires
5. ✅ **Tester la performance** avec beaucoup de données

---

## 📝 NOTES

- Les données **CE6 Mathématiques** sont complètes (6 objectifs, 20 questions)
- Les autres niveaux et matières nécessitent l'import de leurs données
- L'interface est **prête** pour gérer toutes les matières et niveaux
- Les boutons **Modifier/Supprimer** sont présents mais pas encore fonctionnels

---

**✨ Bon test ! Si tout fonctionne, vous avez une intégration backend ↔️ frontend complète !**

