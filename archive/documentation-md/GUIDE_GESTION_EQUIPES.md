# 🎓 Guide de Gestion des Équipes Pédagogiques

## Vue d'ensemble

La fonctionnalité de gestion des équipes pédagogiques permet aux administrateurs de visualiser et modifier les affectations des enseignants aux différents niveaux scolaires (CE1 à CE6).

## Accès à la fonctionnalité

### Chemin d'accès
1. Connectez-vous en tant qu'**administrateur**
2. Allez dans **Gestion des Administrateurs** (`/admin-management`)
3. Cliquez sur l'onglet **"🎓 Équipes Pédagogiques"**

### Permissions requises
- Rôle : **ADMIN**
- Accès : Page réservée aux administrateurs uniquement

## Fonctionnalités disponibles

### 1. Visualisation des équipes

L'interface affiche :
- **6 équipes** (une par niveau : CE1, CE2, CE3, CE4, CE5, CE6)
- Pour chaque équipe :
  - Le niveau scolaire
  - Le nombre de classes
  - Le nombre d'élèves
  - Les 3 enseignants (Mathématiques, Français, Arabe)
  - Informations complètes de chaque enseignant (nom, email, matière)

### 2. Statistiques globales

En haut de la page, trois indicateurs affichent :
- **Total Classes** : Nombre total de classes tous niveaux confondus
- **Total Élèves** : Nombre total d'élèves dans toutes les classes
- **Enseignants Affectés** : Nombre total d'enseignants dans les équipes (6 niveaux × 3 matières = 18)

### 3. Modification d'une équipe

#### Étapes pour modifier une équipe :

1. **Cliquer sur "Modifier"** dans la carte d'une équipe
2. Une **modale** s'ouvre avec :
   - Le niveau de l'équipe (ex: CE1)
   - L'année scolaire (2024-2025)
   - Le nombre de classes et d'élèves concernés
3. **Sélectionner les enseignants** :
   - 📐 **Mathématiques** : Liste déroulante des enseignants de mathématiques
   - 📖 **Français** : Liste déroulante des enseignants de français
   - 📝 **Arabe** : Liste déroulante des enseignants d'arabe
4. **Enregistrer** les modifications
5. Une **notification** confirme le succès de l'opération

#### Validation

- Tous les champs sont **obligatoires**
- Il faut sélectionner un enseignant pour chaque matière
- Les enseignants sont filtrés par matière (seuls les enseignants de la matière correspondante apparaissent)

## Architecture technique

### Frontend

#### Composants créés

1. **`TeamManagement.jsx`** (modifié)
   - Composant principal de gestion des équipes
   - Affiche la liste des équipes avec statistiques
   - Gère l'état de la modale de modification
   - Affiche les notifications de succès/erreur

2. **`TeamEditModal.jsx`** (nouveau)
   - Modale de modification d'une équipe
   - Charge la liste des enseignants depuis l'API
   - Filtre les enseignants par matière
   - Gère la soumission et la validation

3. **`TeamCard.jsx`** (existant)
   - Affiche une carte pour chaque équipe
   - Bouton "Modifier" qui ouvre la modale

4. **`TeacherCard.jsx`** (existant)
   - Affiche les informations d'un enseignant
   - Utilisé dans les cartes d'équipe

#### Services

**`teamService.js`** contient :
- `getAllTeams()` : Récupère toutes les équipes
- `getTeamByLevel(level)` : Récupère une équipe par niveau
- `getTeacherTeam(teacherId)` : Récupère l'équipe d'un enseignant
- `getStudentTeachers(studentId)` : Récupère les enseignants d'un élève
- `updateTeam(level, teamData)` : **Met à jour une équipe** ⭐ (nouveau)
- `getSubjectInfo(subject)` : Utilitaire pour les icônes/couleurs par matière

### Backend

#### Endpoints API

**Base URL** : `http://localhost:8081/api`

1. **GET** `/teams`
   - Récupère toutes les équipes pédagogiques
   - Retourne : Liste de `TeamResponseDTO`

2. **GET** `/teams/level/{level}`
   - Récupère une équipe par niveau
   - Paramètre : `level` (CE1, CE2, CE3, CE4, CE5, CE6)
   - Retourne : `TeamResponseDTO`

3. **PUT** `/teams/level/{level}` ⭐
   - Met à jour une équipe pédagogique
   - Paramètre : `level` (CE1, CE2, CE3, CE4, CE5, CE6)
   - Body :
     ```json
     {
       "mathTeacherId": 1,
       "frenchTeacherId": 2,
       "arabicTeacherId": 3
     }
     ```
   - Retourne : `TeamResponseDTO` mis à jour

4. **GET** `/users/public/all`
   - Récupère tous les utilisateurs (utilisé pour obtenir les enseignants)
   - Retourne : Liste de tous les utilisateurs avec leurs profils

#### Modèles de données

**`LevelTeam`** (Entity)
```java
{
  id: Long,
  level: String,            // CE1, CE2, CE3, CE4, CE5, CE6
  mathTeacherId: Long,
  frenchTeacherId: Long,
  arabicTeacherId: Long,
  academicYear: String,     // "2024-2025"
  createdAt: LocalDateTime,
  updatedAt: LocalDateTime
}
```

**`TeamResponseDTO`**
```java
{
  id: Long,
  level: String,
  academicYear: String,
  mathTeacher: TeamMemberDTO,
  frenchTeacher: TeamMemberDTO,
  arabicTeacher: TeamMemberDTO,
  numberOfClasses: Integer,
  numberOfStudents: Integer,
  classNames: List<String>,
  createdAt: String,
  updatedAt: String
}
```

**`TeamMemberDTO`**
```java
{
  id: Long,
  userId: Long,
  firstName: String,
  lastName: String,
  fullName: String,
  email: String,
  subject: String,
  phone: String,
  experienceYears: Integer
}
```

## Tests de la fonctionnalité

### Test 1 : Accès à la page

1. Connectez-vous en tant qu'admin
2. Naviguez vers `/admin-management`
3. Cliquez sur l'onglet "Équipes Pédagogiques"
4. **Résultat attendu** : 6 cartes d'équipes s'affichent (CE1 à CE6)

### Test 2 : Visualisation des équipes

1. Vérifiez que chaque équipe affiche :
   - Le niveau (CE1, CE2, etc.)
   - Le nombre de classes et d'élèves
   - Les 3 enseignants avec leurs informations
2. **Résultat attendu** : Toutes les informations sont visibles et correctes

### Test 3 : Modification d'une équipe

1. Cliquez sur **"Modifier"** sur une équipe (ex: CE1)
2. La modale s'ouvre avec les enseignants actuels
3. Changez l'enseignant de mathématiques
4. Cliquez sur **"Enregistrer les modifications"**
5. **Résultat attendu** :
   - La modale se ferme
   - Une notification verte "L'équipe CE1 a été mise à jour avec succès !"
   - La carte de l'équipe affiche le nouvel enseignant

### Test 4 : Validation des champs

1. Ouvrez la modale de modification
2. Désélectionnez un enseignant (sélectionnez "Sélectionnez un enseignant...")
3. Cliquez sur "Enregistrer"
4. **Résultat attendu** : Message d'erreur "Veuillez sélectionner un enseignant pour chaque matière."

### Test 5 : Annulation

1. Ouvrez la modale de modification
2. Modifiez des enseignants
3. Cliquez sur **"Annuler"** ou sur la croix ❌
4. **Résultat attendu** : La modale se ferme sans sauvegarder les modifications

## Problèmes connus et solutions

### Problème : "Impossible de charger les équipes pédagogiques"

**Cause** : Le backend n'est pas démarré ou l'endpoint n'est pas accessible

**Solution** :
1. Vérifiez que le service `auth-service` est démarré sur le port 8081
2. Testez l'endpoint : `curl http://localhost:8081/api/teams`
3. Vérifiez les logs du backend

### Problème : La liste des enseignants est vide

**Cause** : Aucun enseignant n'est enregistré dans la base de données

**Solution** :
1. Exécutez le script SQL : `creer_18_enseignants_definitif.sql`
2. Vérifiez que les enseignants ont le champ `teachingSubject` renseigné ('Mathématiques', 'Français', 'Arabe')

### Problème : L'équipe ne se met pas à jour

**Cause** : Erreur lors de l'appel API PUT

**Solution** :
1. Ouvrez la console du navigateur (F12)
2. Vérifiez les erreurs dans l'onglet "Console" et "Network"
3. Vérifiez que les IDs des enseignants sont valides

## Améliorations futures possibles

1. **Historique des modifications** : Tracker les changements d'affectation
2. **Notifications email** : Informer les enseignants de leur affectation
3. **Validation avancée** : Empêcher qu'un enseignant soit dans plusieurs équipes
4. **Import/Export** : Exporter la liste des équipes en Excel/PDF
5. **Vue calendrier** : Afficher les équipes par année scolaire
6. **Statistiques avancées** : Analyser la charge de travail par enseignant

## Support

Pour toute question ou problème :
- Vérifiez les logs du backend dans `backend/auth-service/logs/`
- Consultez la console du navigateur pour les erreurs frontend
- Référez-vous aux fichiers :
  - `RAPPORT_AFFECTATIONS_EQUIPES.md` : Structure des équipes
  - `INSTRUCTIONS_ACCES_EQUIPES.md` : Instructions d'accès

---

**Date de dernière mise à jour** : 11 octobre 2025  
**Version** : 1.0.0  
**Statut** : ✅ Fonctionnalité complète et opérationnelle

