# 🎯 Répartition Automatique des Élèves dans les Classes

## 📋 Vue d'ensemble

Le système de gestion des classes permet de **répartir automatiquement** les élèves de la base de données dans les différents groupes de manière **équilibrée et distincte**.

## 🔄 Fonctionnement de la Répartition

### Principe de Base

Chaque niveau (CE1 à CE6) contient **4 groupes** :
- Groupe 1 : `1AEP1`, `2AEP1`, `3AEP1`, etc.
- Groupe 2 : `1AEP2`, `2AEP2`, `3AEP2`, etc.
- Groupe 3 : `1AEP3`, `2AEP3`, `3AEP3`, etc.
- Groupe 4 : `1AEP4`, `2AEP4`, `3AEP4`, etc.

### Algorithme de Répartition

```
Pour chaque niveau (CE1, CE2, CE3, CE4, CE5, CE6):
  1. Récupérer tous les élèves du niveau depuis la base de données
  2. Calculer: élèves_par_groupe = total_élèves ÷ 4
  3. Calculer: reste = total_élèves % 4
  4. Répartir équitablement:
     - Groupes 1 à [reste]: reçoivent (élèves_par_groupe + 1) élèves
     - Groupes [reste+1] à 4: reçoivent élèves_par_groupe élèves
```

### Exemple Pratique

**Scénario : 47 élèves en CE1**

```
Total élèves CE1: 47
Élèves par groupe: 47 ÷ 4 = 11
Reste: 47 % 4 = 3

Répartition:
├─ 1AEP1 (Groupe 1): 12 élèves (11 + 1)
├─ 1AEP2 (Groupe 2): 12 élèves (11 + 1)  
├─ 1AEP3 (Groupe 3): 12 élèves (11 + 1)
└─ 1AEP4 (Groupe 4): 11 élèves

Total: 12 + 12 + 12 + 11 = 47 ✓
```

## 🎮 Comment Utiliser

### Option 1 : Répartition Automatique (Interface)

1. Accédez à : **http://localhost:3001/admin/classes**
2. Cliquez sur le bouton **"Répartir les élèves"** (bouton vert avec icône de rafraîchissement)
3. Confirmez l'action
4. ✅ Les élèves sont automatiquement répartis !

### Option 2 : Répartition au Chargement

La répartition se fait automatiquement lors du chargement de la page si des élèves sont présents dans la base de données.

## 📊 Affichage des Élèves par Groupe

### Bouton "Élèves" (Lecture Seule)

Affiche **uniquement les élèves assignés à ce groupe spécifique** :

```javascript
// Exemple pour 1AEP1 (Groupe 1, CE1)
Si 47 élèves CE1 total:
  └─ 1AEP1 affiche: élèves [0-11] (12 élèves)
  └─ 1AEP2 affiche: élèves [12-23] (12 élèves)
  └─ 1AEP3 affiche: élèves [24-35] (12 élèves)
  └─ 1AEP4 affiche: élèves [36-46] (11 élèves)
```

### Bouton "Modifier" (Gestion)

- **Section Élèves inscrits** : Affiche les élèves du groupe
- **Section Ajouter** : Affiche les élèves du niveau NON assignés à ce groupe
- Permet d'ajouter/retirer des élèves

## 🗄️ Structure de la Base de Données

### Table `students`

Les élèves doivent avoir un champ `classLevel` :

```sql
SELECT id, firstName, lastName, email, classLevel 
FROM students 
WHERE classLevel IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6');
```

### Table `class_students` (Association)

```sql
CREATE TABLE class_students (
    id BIGSERIAL PRIMARY KEY,
    class_id BIGINT NOT NULL REFERENCES classes(id),
    student_id BIGINT NOT NULL REFERENCES students(id),
    enrollment_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(20) DEFAULT 'ENROLLED',
    UNIQUE(class_id, student_id)
);
```

## 🔍 Exemples de Répartition

### Cas 1 : 100 élèves CE2

```
100 ÷ 4 = 25 élèves par groupe (reste = 0)

2AEP1: 25 élèves [IDs: 1-25]
2AEP2: 25 élèves [IDs: 26-50]
2AEP3: 25 élèves [IDs: 51-75]
2AEP4: 25 élèves [IDs: 76-100]
```

### Cas 2 : 73 élèves CE3

```
73 ÷ 4 = 18 élèves par groupe (reste = 1)

3AEP1: 19 élèves [IDs: 1-19]   ← +1 élève
3AEP2: 18 élèves [IDs: 20-37]
3AEP3: 18 élèves [IDs: 38-55]
3AEP4: 18 élèves [IDs: 56-73]
```

### Cas 3 : 15 élèves CE4

```
15 ÷ 4 = 3 élèves par groupe (reste = 3)

4AEP1: 4 élèves [IDs: 1-4]    ← +1 élève
4AEP2: 4 élèves [IDs: 5-8]    ← +1 élève
4AEP3: 4 élèves [IDs: 9-12]   ← +1 élève
4AEP4: 3 élèves [IDs: 13-15]
```

## 🎨 Interface Utilisateur

### Bouton "Répartir les élèves"

```
┌─────────────────────────────────────────┐
│ Filtrer par niveau: [Tous les niveaux▼]│
│                                         │
│     [🔄 Répartir les élèves]           │
└─────────────────────────────────────────┘

ℹ️ Répartition automatique intelligente
Les élèves de la base de données sont 
répartis équitablement dans les 4 groupes
de chaque niveau selon leur classLevel.
```

### Cartes des Classes

```
┌──────────────────────────┐
│ 1AEP1        [PLACES]    │
│ 12/30 élèves             │
│ Mme. Bennani             │
│ ████████░░░░ 40%         │
│ [Modifier] [Élèves]      │
└──────────────────────────┘
```

## 🔧 Personnalisation

### Modifier le Nombre de Groupes

Pour changer le nombre de groupes par niveau, modifiez :

```javascript
// Dans ClassManagementPage.jsx
const totalGroups = 4; // Changez cette valeur
```

### Modifier la Capacité Maximale

```javascript
// Dans ClassManagementPage.jsx
const maxStudents = 30; // Élèves max par classe
```

## 📝 Logs et Débogage

Le système affiche des logs dans la console du navigateur :

```javascript
// Console du navigateur (F12)
"47 élèves chargés depuis la base de données"
"Répartition : CE1 - 12, 12, 12, 11 élèves"
```

## ⚠️ Points Importants

### 1. Prérequis

- ✅ Les élèves doivent avoir un `classLevel` (CE1, CE2, CE3, CE4, CE5, CE6)
- ✅ Le service backend doit retourner les élèves via l'API
- ✅ L'URL doit être : `http://localhost:8081/api/users/public/all`

### 2. Gestion des Conflits

- Si un élève n'a pas de `classLevel`, il n'est pas assigné
- Les élèves avec un `classLevel` invalide sont ignorés
- La capacité maximale (30) est respectée automatiquement

### 3. Données Mockées

Si aucun élève n'est trouvé dans la base de données, le système génère automatiquement **150 élèves de test** (25 par niveau).

## 🚀 Workflow Complet

### 1. Initialisation

```bash
# 1. Initialiser la base de données des classes
cd database
.\init-classes.ps1

# 2. Démarrer l'application
cd ..
npm start
```

### 2. Ajouter des Élèves dans la Base

```sql
-- Exemple : Ajouter des élèves en CE1
INSERT INTO students (user_id, first_name, last_name, class_level)
VALUES 
  (1, 'Ahmed', 'Alami', 'CE1'),
  (2, 'Fatima', 'Bennani', 'CE1'),
  (3, 'Hassan', 'El Amrani', 'CE1');
  -- ... etc
```

### 3. Répartir les Élèves

1. Aller sur : `http://localhost:3001/admin/classes`
2. Cliquer sur **"Répartir les élèves"**
3. Confirmer
4. ✅ Les élèves sont répartis !

## 📊 Visualisation

### Avant Répartition
```
CE1: 0 élèves
├─ 1AEP1: 0 élèves
├─ 1AEP2: 0 élèves
├─ 1AEP3: 0 élèves
└─ 1AEP4: 0 élèves
```

### Après Répartition (47 élèves CE1)
```
CE1: 47 élèves
├─ 1AEP1: 12 élèves (Ahmed, Fatima, ...)
├─ 1AEP2: 12 élèves (Hassan, Sara, ...)
├─ 1AEP3: 12 élèves (Karim, Laila, ...)
└─ 1AEP4: 11 élèves (Omar, Nadia, ...)
```

## 🎯 Avantages de Cette Approche

✅ **Équitable** : Chaque groupe reçoit un nombre similaire d'élèves  
✅ **Automatique** : Répartition en un clic  
✅ **Distinct** : Chaque groupe a ses propres élèves  
✅ **Flexible** : Possibilité d'ajuster manuellement après  
✅ **Transparent** : Visualisation claire de la répartition  

## 🔗 API Endpoints (À Implémenter)

```javascript
// Obtenir tous les élèves
GET /api/users/public/all

// Répartir automatiquement
POST /api/classes/distribute-students

// Obtenir les élèves d'une classe
GET /api/classes/:id/students

// Ajouter un élève à une classe
POST /api/classes/:id/students
Body: { studentId: 123 }

// Retirer un élève d'une classe
DELETE /api/classes/:id/students/:studentId
```

---

**Version** : 1.0.0  
**Dernière mise à jour** : 30 septembre 2025  
**Auteur** : Plateforme TARL  
**Support** : Consultez `GESTION_CLASSES_README.md`

