# Guide d'utilisation : Équipes Pédagogiques et Classes

## 📚 Vue d'ensemble

Cette fonctionnalité permet de visualiser les classes et leurs équipes pédagogiques associées. Chaque niveau (CE1 à CE6) dispose d'une équipe pédagogique composée de trois enseignants :

- 🔵 **Professeur de Mathématiques**
- 🟢 **Professeur de Français**  
- 🟠 **Professeur d'Arabe**

## 🚀 Accès à la page

### URL d'accès
```
http://localhost:3001/dashboard/classes
```

### Prérequis
- ✅ Être connecté en tant qu'**administrateur**
- ✅ Backend démarré (port 8081)
- ✅ Frontend démarré (port 3001)

## 🎯 Fonctionnalités

### 1. Vue d'ensemble de toutes les classes

Lorsque vous accédez à la page, vous verrez :

#### Statistiques globales
- **Total Classes** : Nombre total de classes (24)
- **Total Élèves** : Nombre total d'élèves inscrits
- **Taux Occupation** : Pourcentage d'occupation moyen
- **Classes Pleines** : Nombre de classes à capacité maximale
- **Classes sous-seuil** : Nombre de classes avec moins de 60% d'occupation
- **Élèves non affectés** : Élèves sans classe assignée

#### Affichage par niveau
Pour chaque niveau (CE1-CE6), vous verrez :

1. **Carte de l'équipe pédagogique** (en violet/indigo)
   - Nom et email de chaque enseignant
   - Matière enseignée (Maths, Français, Arabe)
   - Nombre de classes du niveau
   - Nombre d'élèves du niveau

2. **Liste des classes du niveau**
   - Nom de la classe (ex: 1AEP1, 2AEP1, etc.)
   - Nombre d'élèves inscrits / Capacité maximale
   - Taux d'occupation avec barre de progression
   - Enseignant assigné
   - Actions disponibles (Modifier, Voir élèves, Verrouiller, Archiver)

### 2. Vue détaillée d'un niveau

#### Comment accéder
1. Dans les filtres en haut, sélectionnez un niveau spécifique (ex: CE1)
2. Ou cliquez sur une classe et utilisez le filtre par niveau

#### Affichage enrichi
Vous verrez une section dédiée avec :

- **Équipe pédagogique détaillée**
  - Cartes individuelles pour chaque enseignant
  - Informations complètes (nom, email, téléphone)
  - Icônes distinctives par matière
  - Année académique
  - Statistiques du niveau (classes et élèves)

- **Groupes du niveau**
  - Vue en grille de toutes les classes
  - Statistiques par groupe
  - Accès rapide aux listes d'élèves

### 3. Gestion des classes

#### Actions disponibles sur chaque classe

**🔵 Modifier**
- Gérer les élèves inscrits
- Ajouter des élèves disponibles
- Retirer des élèves
- Modifier les paramètres de la classe

**🟢 Voir élèves**
- Affichage en lecture seule
- Liste complète des élèves
- Informations détaillées (nom, email)
- Statistiques de la classe

**🟡 Verrouiller / Déverrouiller**
- Empêcher l'ajout/retrait d'élèves
- Protéger une classe finalisée

**⚫ Archiver / Restaurer**
- Archiver une classe terminée
- Restaurer une classe archivée

## 🎨 Codes couleurs

### Taux d'occupation des classes
- 🟢 **Vert** : 0-79% (Places disponibles)
- 🟠 **Orange** : 80-99% (Presque pleine)
- 🔴 **Rouge** : 100% (Pleine)

### Matières enseignées
- 🔵 **Bleu** : Mathématiques
- 🟢 **Vert** : Français
- 🟠 **Orange** : Arabe

## 📊 API Backend

### Endpoints disponibles

#### Obtenir toutes les équipes
```http
GET http://localhost:8081/api/teams
```

**Réponse exemple :**
```json
[
  {
    "id": 1,
    "level": "CE1",
    "academicYear": "2024-2025",
    "mathTeacher": {
      "id": 1,
      "firstName": "Ahmed",
      "lastName": "Alami",
      "email": "ahmed.alami@tarl.ma",
      "subject": "Mathématiques"
    },
    "frenchTeacher": {
      "id": 2,
      "firstName": "Fatima",
      "lastName": "Bennani",
      "email": "fatima.bennani@tarl.ma",
      "subject": "Français"
    },
    "arabicTeacher": {
      "id": 3,
      "firstName": "Hassan",
      "lastName": "El Amrani",
      "email": "hassan.elamrani@tarl.ma",
      "subject": "Arabe"
    },
    "numberOfClasses": 5,
    "numberOfStudents": 123
  }
]
```

#### Obtenir l'équipe d'un niveau
```http
GET http://localhost:8081/api/teams/level/{level}
```

**Exemple :**
```bash
curl http://localhost:8081/api/teams/level/CE1
```

#### Obtenir l'équipe d'un enseignant
```http
GET http://localhost:8081/api/teams/teacher/{teacherId}
```

#### Mettre à jour une équipe
```http
PUT http://localhost:8081/api/teams/level/{level}
Content-Type: application/json

{
  "mathTeacherId": 1,
  "frenchTeacherId": 2,
  "arabicTeacherId": 3
}
```

## 🧪 Test de la fonctionnalité

### Test rapide avec le script
```bash
tester-equipes-classes.bat
```

Ce script vérifie :
- ✅ Disponibilité de l'API des équipes
- ✅ Équipes pour chaque niveau (CE1-CE6)
- ✅ Accessibilité du frontend

### Test manuel

1. **Démarrer le backend**
   ```bash
   cd backend/auth-service
   mvn spring-boot:run
   ```

2. **Démarrer le frontend**
   ```bash
   npm start
   ```

3. **Accéder à la page**
   - Ouvrir http://localhost:3001
   - Se connecter en tant qu'admin
   - Naviguer vers Dashboard → Classes

4. **Vérifier l'affichage**
   - ✅ Équipes pédagogiques visibles pour chaque niveau
   - ✅ Informations des enseignants affichées
   - ✅ Statistiques correctes (classes et élèves)
   - ✅ Cartes des enseignants avec icônes distinctives

## 🔧 Filtres et Recherche

### Filtres disponibles

1. **Par niveau**
   - Dropdown : Tous les niveaux / CE1 / CE2 / CE3 / CE4 / CE5 / CE6

2. **Par statut**
   - Tous statuts / Actives / Verrouillées / Archivées

3. **Recherche textuelle**
   - Par nom de classe
   - Par nom d'enseignant

4. **Tri**
   - Par défaut (ordre alphabétique)
   - Par nombre d'élèves (croissant/décroissant)
   - Par taux d'occupation (croissant/décroissant)

## 📱 Répartition des classes par niveau

| Niveau | Nombre de classes | Exemple de classes |
|--------|-------------------|-------------------|
| CE1    | 5                 | 1AEP1, 1AEP2, 1AEP3, 1AEP4, 1AEP5 |
| CE2    | 4                 | 2AEP1, 2AEP2, 2AEP3, 2AEP4 |
| CE3    | 4                 | 3AEP1, 3AEP2, 3AEP3, 3AEP4 |
| CE4    | 3                 | 4AEP1, 4AEP2, 4AEP3 |
| CE5    | 3                 | 5AEP1, 5AEP2, 5AEP3 |
| CE6    | 5                 | 6AEP1, 6AEP2, 6AEP3, 6AEP4, 6AEP5 |

**Total : 24 classes**

## 🎓 Cas d'usage

### Scénario 1 : Visualiser l'équipe d'un niveau
1. Aller sur `/dashboard/classes`
2. Sélectionner le niveau souhaité dans le dropdown
3. Voir l'équipe pédagogique en haut de la section
4. Consulter les classes et élèves associés

### Scénario 2 : Gérer les élèves d'une classe
1. Localiser la classe dans la grille
2. Cliquer sur "Modifier"
3. Voir les élèves inscrits
4. Ajouter ou retirer des élèves selon les besoins

### Scénario 3 : Vue d'ensemble des équipes
1. S'assurer que "Tous les niveaux" est sélectionné
2. Parcourir les différents niveaux
3. Voir toutes les équipes pédagogiques d'un coup d'œil
4. Comparer les effectifs et taux d'occupation

## 🆘 Résolution de problèmes

### Les équipes ne s'affichent pas
- ✅ Vérifier que le backend est démarré
- ✅ Tester l'endpoint : `curl http://localhost:8081/api/teams`
- ✅ Vérifier les logs du backend
- ✅ S'assurer que les données existent dans la base

### Erreur CORS
Si vous voyez une erreur CORS dans la console :
- Le backend doit avoir `@CrossOrigin(origins = "*")` sur le `TeamController`
- Redémarrer le backend après modification

### Données mockées
Si aucune équipe réelle n'existe :
- Les classes s'affichent sans équipe pédagogique
- Utilisez les scripts SQL pour créer les équipes
- Consultez `create_level_teams.sql` pour les exemples

## 📚 Fichiers modifiés

### Frontend
- `frontend/src/pages/ClassManagementPage.jsx`
  - Ajout de l'état `teams`
  - Fonction `loadTeams()` pour charger les équipes
  - Fonction `getTeamForLevel()` pour récupérer l'équipe d'un niveau
  - Composants d'affichage des équipes pédagogiques

### Backend
- `backend/auth-service/.../controller/TeamController.java` (existant)
- `backend/auth-service/.../service/TeamService.java` (existant)
- `backend/auth-service/.../model/LevelTeam.java` (existant)
- `backend/auth-service/.../repository/LevelTeamRepository.java` (existant)

### Scripts
- `tester-equipes-classes.bat` (nouveau)
- `GUIDE_EQUIPES_CLASSES.md` (ce fichier)

## ✨ Améliorations futures possibles

- [ ] Édition inline des équipes pédagogiques
- [ ] Historique des changements d'équipes
- [ ] Export des équipes en PDF/Excel
- [ ] Notifications aux enseignants lors de changements
- [ ] Vue calendrier des cours par équipe
- [ ] Statistiques de performance par équipe
- [ ] Comparaison entre équipes

---

**Date de création** : Octobre 2024  
**Version** : 1.0  
**Système** : Plateforme TARL - Gestion des Classes et Équipes Pédagogiques

