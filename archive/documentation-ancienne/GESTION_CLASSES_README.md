# 🏫 Gestion des Classes - Plateforme TARL

## 📋 Vue d'ensemble

Le module de gestion des classes permet d'organiser les élèves en **6 niveaux** (CE1 à CE6), chacun avec **4 groupes**, pour un total de **24 classes**.

## 📊 Structure des Classes

### Nomenclature des Classes

Chaque classe suit le format: `[Niveau]AEP[Groupe]`

| Niveau | Groupe 1 | Groupe 2 | Groupe 3 | Groupe 4 |
|--------|----------|----------|----------|----------|
| **CE1** | 1AEP1 | 1AEP2 | 1AEP3 | 1AEP4 |
| **CE2** | 2AEP1 | 2AEP2 | 2AEP3 | 2AEP4 |
| **CE3** | 3AEP1 | 3AEP2 | 3AEP3 | 3AEP4 |
| **CE4** | 4AEP1 | 4AEP2 | 4AEP3 | 4AEP4 |
| **CE5** | 5AEP1 | 5AEP2 | 5AEP3 | 5AEP4 |
| **CE6** | 6AEP1 | 6AEP2 | 6AEP3 | 6AEP4 |

**Total: 24 classes**

## 🗄️ Base de Données

### Tables créées

1. **`classes`** - Informations sur les classes
   - `id`: Identifiant unique
   - `class_name`: Nom de la classe (ex: 1AEP1, 2AEP2)
   - `level`: Niveau (CE1 à CE6)
   - `group_number`: Numéro du groupe (1-4)
   - `teacher_id`: ID de l'enseignant principal
   - `max_students`: Capacité maximale (30 par défaut)
   - `current_students`: Nombre actuel d'élèves
   - `school`: Nom de l'école
   - `academic_year`: Année scolaire
   - `status`: Statut (ACTIVE, INACTIVE, ARCHIVED)

2. **`class_students`** - Association élèves/classes
   - `id`: Identifiant unique
   - `class_id`: ID de la classe
   - `student_id`: ID de l'élève
   - `enrollment_date`: Date d'inscription
   - `status`: Statut (ENROLLED, TRANSFERRED, GRADUATED, DROPPED)

3. **`classes_stats`** (Vue) - Statistiques des classes
   - Taux d'occupation
   - Enseignant assigné
   - Nombre d'élèves par classe

### Initialisation de la Base de Données

#### Option 1: Windows (PowerShell)
```powershell
cd database
.\init-classes.ps1
```

#### Option 2: Windows (Batch)
```cmd
cd database
init-classes.bat
```

#### Option 3: Manuel (psql)
```bash
psql -h localhost -p 5432 -U tarl_user -d tarl_users -f database/classes-schema.sql
```

## 🌐 Interface Web

### Accès à la Gestion des Classes

1. **Connexion** en tant qu'administrateur
2. Accédez au **Dashboard** (`http://localhost:3001/dashboard`)
3. Cliquez sur l'onglet **"Système"**
4. Sélectionnez **"Gestion des Classes"** 🏫

### URL directe
```
http://localhost:3001/admin/classes
```

## ✨ Fonctionnalités

### 📊 Statistiques Globales
- **Total des classes**: 24 classes actives
- **Total des élèves**: Somme de tous les élèves inscrits
- **Taux d'occupation**: Pourcentage moyen de remplissage
- **Classes pleines**: Nombre de classes à capacité maximale

### 🎯 Par Niveau
- **Filtrage par niveau**: CE1, CE2, CE3, CE4, CE5, CE6
- **Vue d'ensemble**: Tous les niveaux en une page
- **Nombre d'élèves par niveau**

### 📋 Par Classe
Chaque carte de classe affiche:
- **Nom de la classe** (ex: 1AEP1)
- **Nombre d'élèves** (ex: 25/30)
- **Enseignant assigné**
- **Barre de progression** du taux d'occupation
- **Statut visuel**:
  - 🟢 Vert: Places disponibles (< 80%)
  - 🟠 Orange: Presque pleine (80-99%)
  - 🔴 Rouge: Pleine (100%)

### 🔧 Actions Disponibles
- **Modifier**: Éditer les informations de la classe
- **Élèves**: Voir et gérer les élèves de la classe
- **Assigner un enseignant**: Attribuer un enseignant principal

## 📁 Structure des Fichiers

```
Plateforme_Tarl/
├── database/
│   ├── classes-schema.sql        # Schéma SQL des tables
│   ├── init-classes.bat          # Script d'initialisation Windows
│   └── init-classes.ps1          # Script d'initialisation PowerShell
├── frontend/src/pages/
│   └── ClassManagementPage.jsx   # Interface de gestion des classes
└── GESTION_CLASSES_README.md     # Ce fichier
```

## 🚀 Développement

### Frontend
Le composant `ClassManagementPage.jsx` utilise:
- **React** avec Hooks (useState, useEffect)
- **Framer Motion** pour les animations
- **React Router** pour la navigation
- **Tailwind CSS** pour le styling

### API Backend (À implémenter)

Les endpoints suivants sont prévus:

```javascript
// Récupérer toutes les classes
GET /api/classes

// Récupérer une classe spécifique
GET /api/classes/:id

// Créer une nouvelle classe
POST /api/classes

// Modifier une classe
PUT /api/classes/:id

// Supprimer une classe
DELETE /api/classes/:id

// Récupérer les élèves d'une classe
GET /api/classes/:id/students

// Ajouter un élève à une classe
POST /api/classes/:id/students

// Retirer un élève d'une classe
DELETE /api/classes/:id/students/:studentId
```

## 🔐 Permissions

- **Administrateurs**: Accès complet
- **Enseignants**: Lecture seule (leur classe)
- **Élèves**: Aucun accès

## 📝 Notes Importantes

1. **Capacité par défaut**: 30 élèves maximum par classe
2. **Année scolaire**: 2024-2025 par défaut
3. **Un élève peut être dans une seule classe** à la fois
4. **Contrainte d'unicité**: Une combinaison niveau/groupe/année est unique

## 🛠️ Dépannage

### La page ne s'affiche pas
1. Vérifiez que vous êtes connecté en tant qu'**admin**
2. Vérifiez que la route `/admin/classes` existe dans `App.jsx`
3. Vérifiez la console du navigateur pour les erreurs

### Les données ne se chargent pas
1. Vérifiez que la base de données est initialisée
2. Vérifiez que PostgreSQL est en cours d'exécution
3. Vérifiez les logs du backend

### Erreur lors de l'initialisation SQL
```bash
# Vérifier la connexion PostgreSQL
psql -h localhost -p 5432 -U tarl_user -d tarl_users -c "SELECT version();"

# Si erreur d'authentification, vérifiez:
# - Le mot de passe dans pg_hba.conf
# - Les variables d'environnement
# - Le service PostgreSQL
```

## 📞 Support

Pour toute question ou problème:
1. Consultez la documentation complète dans `/docs`
2. Vérifiez les logs système
3. Contactez l'équipe de développement

---

**Version**: 1.0.0  
**Dernière mise à jour**: 30 septembre 2025  
**Compatibilité**: Plateforme TARL v1.2.0+

