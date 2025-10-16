# 📑 INDEX - Documentation Équipes Pédagogiques

> **Système complet de gestion des équipes pédagogiques TARL**

---

## 🎯 Accès Rapide

| Type | Fichier | Description |
|------|---------|-------------|
| 🚀 Démarrage rapide | `README_EQUIPES_PEDAGOGIQUES.md` | **COMMENCEZ ICI** - Guide de démarrage et résumé |
| 🔗 Architecture | `LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md` | Documentation technique complète de la liaison |
| 📖 Guide utilisateur | `GUIDE_RAPIDE_EQUIPES.md` | Guide d'utilisation de l'interface |
| 📊 Diagrammes | `DIAGRAMME_FLUX_EQUIPES.md` | Diagrammes de séquence et d'architecture |
| 🧪 Tests | `tester-liaison-equipes.bat` / `.ps1` | Scripts de test automatiques |

---

## 📚 Documentation par Catégorie

### 🎓 POUR COMMENCER

1. **README_EQUIPES_PEDAGOGIQUES.md**
   - Vue d'ensemble du système
   - Instructions de démarrage
   - Résolution de problèmes courantes
   - ⭐ **Recommandé pour débuter**

### 🔧 DOCUMENTATION TECHNIQUE

2. **LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md**
   - Architecture complète (Frontend → Backend → Database)
   - Structure des endpoints API
   - Format des données (DTOs)
   - Configuration de sécurité
   - Requêtes SQL utiles
   - ⭐ **Pour les développeurs**

3. **DIAGRAMME_FLUX_EQUIPES.md**
   - Diagramme de séquence : Affichage des équipes
   - Diagramme de séquence : Modification d'un enseignant
   - Architecture en couches
   - Flux d'authentification
   - Structure de données (DTO)
   - ⭐ **Pour comprendre le fonctionnement**

### 👥 GUIDE UTILISATEUR

4. **GUIDE_RAPIDE_EQUIPES.md**
   - Comment accéder à la page
   - Comment visualiser les équipes
   - Comment modifier une affectation
   - Interface utilisateur expliquée
   - Scénarios d'utilisation
   - ⭐ **Pour les utilisateurs finaux (admins)**

### 🧪 TESTS ET VALIDATION

5. **tester-liaison-equipes.ps1** (PowerShell)
   - Script de test automatique
   - Vérifie le backend
   - Teste l'authentification
   - Teste les endpoints
   - Vérifie la base de données
   - Ouvre la page dans le navigateur
   - ⭐ **Pour vérifier que tout fonctionne**

6. **tester-liaison-equipes.bat** (Windows Batch)
   - Lance le script PowerShell
   - Version simple pour Windows
   - ⭐ **Double-cliquez pour tester**

### 📊 RAPPORTS ET HISTORIQUE

7. **RAPPORT_AFFECTATIONS_EQUIPES.md**
   - Affectations complètes des 6 équipes
   - Liste des 30 classes
   - Contacts des 18 enseignants
   - Statistiques globales
   - Structure de la base de données
   - ⭐ **Pour voir les données actuelles**

8. **AFFECTATIONS_EQUIPES_PEDAGOGIQUES_20251010.xlsx**
   - Fichier Excel avec 3 feuilles
   - Feuille 1 : Vue d'ensemble des équipes
   - Feuille 2 : Affectations détaillées par classe
   - Feuille 3 : Contacts des enseignants
   - ⭐ **Format imprimable et partageable**

### 🗄️ BASE DE DONNÉES

9. **create_level_teams.sql**
   - Script SQL de création de la table `level_teams`
   - Insertion des 6 équipes
   - Création de vues (team_summary, class_team_assignments)
   - Création d'index pour optimisation
   - ⭐ **Pour initialiser la base de données**

### 📁 GUIDES CONNEXES

10. **GUIDE_EQUIPES_CLASSES.md**
    - Guide complet du système équipes/classes
    - Relations entre équipes et classes
    - Gestion des affectations

11. **GUIDE_GESTION_EQUIPES.md**
    - Guide de gestion administrative
    - Processus d'affectation
    - Meilleures pratiques

---

## 🗺️ Parcours de Lecture Recommandés

### 👤 Si vous êtes un UTILISATEUR (Admin)

```
1. README_EQUIPES_PEDAGOGIQUES.md
   ↓
2. GUIDE_RAPIDE_EQUIPES.md
   ↓
3. Testez avec: tester-liaison-equipes.bat
   ↓
4. Utilisez la page: http://localhost:3001/dashboard/equipes
```

### 👨‍💻 Si vous êtes un DÉVELOPPEUR

```
1. README_EQUIPES_PEDAGOGIQUES.md
   ↓
2. LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md
   ↓
3. DIAGRAMME_FLUX_EQUIPES.md
   ↓
4. Code source (voir section "Fichiers de code")
   ↓
5. Testez avec: tester-liaison-equipes.ps1
```

### 🔧 Si vous voulez CONFIGURER le système

```
1. README_EQUIPES_PEDAGOGIQUES.md
   ↓
2. create_level_teams.sql (exécuter)
   ↓
3. LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md
   ↓
4. Testez avec: tester-liaison-equipes.bat
```

### 📊 Si vous voulez VOIR les données

```
1. RAPPORT_AFFECTATIONS_EQUIPES.md
   ↓
2. AFFECTATIONS_EQUIPES_PEDAGOGIQUES_20251010.xlsx
   ↓
3. Accéder à la page web
```

---

## 📂 Fichiers de Code Source

### Frontend (React)

| Fichier | Chemin | Description |
|---------|--------|-------------|
| Route principale | `frontend/src/pages/DashboardPage.jsx` | Routing vers `/dashboard/equipes` |
| Interface équipes | `frontend/src/components/admin/TeamsManagementSidebar.jsx` | Composant principal |
| Service API | `frontend/src/services/teamService.js` | Appels API vers le backend |
| Composant équipe | `frontend/src/components/team/TeamManagement.jsx` | Alternative d'affichage |
| Carte équipe | `frontend/src/components/team/TeamCard.jsx` | Affichage d'une équipe |
| Modal édition | `frontend/src/components/team/TeamEditModal.jsx` | Modal de modification |

### Backend (Spring Boot)

| Fichier | Chemin | Description |
|---------|--------|-------------|
| Contrôleur | `backend/auth-service/.../controller/TeamController.java` | Endpoints REST API |
| Service métier | `backend/auth-service/.../service/TeamService.java` | Logique métier |
| Repository | `backend/auth-service/.../repository/LevelTeamRepository.java` | Accès données (JPA) |
| Entité | `backend/auth-service/.../model/LevelTeam.java` | Entité JPA |
| DTO Response | `backend/auth-service/.../dto/TeamResponseDTO.java` | DTO de réponse |
| DTO Member | `backend/auth-service/.../dto/TeamMemberDTO.java` | DTO membre d'équipe |

### Base de Données

| Fichier | Description |
|---------|-------------|
| `create_level_teams.sql` | Script de création et initialisation |
| Table: `level_teams` | Table principale (dans `tarl_users`) |
| Vue: `team_summary` | Vue résumé des équipes |
| Vue: `class_team_assignments` | Vue affectations détaillées |

---

## 🎯 Liens Rapides

### URLs de l'application

| Page | URL |
|------|-----|
| Page équipes | http://localhost:3001/dashboard/equipes |
| Backend API | http://localhost:8081/api/teams |
| API niveau CE1 | http://localhost:8081/api/teams/level/CE1 |

### Endpoints API

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| GET | `/api/teams` | Toutes les équipes |
| GET | `/api/teams/level/{level}` | Équipe d'un niveau |
| GET | `/api/teams/teacher/{id}` | Équipe d'un enseignant |
| PUT | `/api/teams/level/{level}` | Modifier une équipe |

---

## 📊 Statistiques du Système

| Élément | Quantité |
|---------|----------|
| Niveaux | 6 (CE1 à CE6) |
| Équipes | 6 |
| Classes | 26 |
| Élèves | 650+ |
| Enseignants | 18 |
| Matières | 3 (Maths, Français, Arabe) |

---

## ✅ Checklist de Vérification

### Installation

- [ ] Table `level_teams` créée
- [ ] Données initiales insérées
- [ ] Backend compilé et démarrable
- [ ] Frontend installé (npm install)

### Configuration

- [ ] Base de données PostgreSQL accessible
- [ ] Credentials configurés
- [ ] CORS activé sur le backend
- [ ] JWT configuré

### Test

- [ ] Backend démarre sur port 8081
- [ ] Frontend démarre sur port 3001
- [ ] Connexion admin fonctionne
- [ ] Page équipes accessible
- [ ] Données chargées correctement
- [ ] Modification d'équipe fonctionne

### Documentation

- [ ] README lu
- [ ] Guide rapide consulté
- [ ] Script de test exécuté
- [ ] Rapports consultés

---

## 🔍 Recherche Rapide

### Je cherche...

| Besoin | Document |
|--------|----------|
| À comprendre le système | `README_EQUIPES_PEDAGOGIQUES.md` |
| À utiliser l'interface | `GUIDE_RAPIDE_EQUIPES.md` |
| L'architecture technique | `LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md` |
| Les diagrammes | `DIAGRAMME_FLUX_EQUIPES.md` |
| À tester le système | `tester-liaison-equipes.bat` |
| Les affectations actuelles | `RAPPORT_AFFECTATIONS_EQUIPES.md` |
| Le script SQL | `create_level_teams.sql` |
| Les endpoints API | `LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md` (section Endpoints) |
| Comment modifier une équipe | `GUIDE_RAPIDE_EQUIPES.md` (section Modifier) |
| La structure de données | `DIAGRAMME_FLUX_EQUIPES.md` (section DTO) |

---

## 📞 Informations Importantes

### Connexion Admin
```
Email: admin@tarl.ma
Mot de passe: admin123
```

### Ports
```
Backend: 8081
Frontend: 3001
PostgreSQL: 5432
```

### Base de données
```
Database: tarl_users
Table: level_teams
User: tarl_user
```

---

## 🎉 Statut Général

| Composant | Statut |
|-----------|--------|
| Frontend | ✅ Opérationnel |
| Backend | ✅ Opérationnel |
| Base de données | ✅ Configurée |
| API REST | ✅ Fonctionnelle |
| Documentation | ✅ Complète |
| Tests | ✅ Disponibles |

---

## 📝 Notes Importantes

1. **Authentification requise** : Tous les endpoints nécessitent un token JWT
2. **Rôle Admin requis** : Seuls les admins peuvent modifier les équipes
3. **CORS activé** : Le backend accepte les requêtes depuis `http://localhost:3001`
4. **Contrainte unique** : Une seule équipe par niveau et par année scolaire
5. **Clés étrangères** : Les teacher_id référencent la table `teachers`

---

## 🚀 Pour Démarrer Maintenant

```bash
# 1. Démarrer le backend
cd backend/auth-service
mvn spring-boot:run

# 2. Démarrer le frontend (nouveau terminal)
cd frontend
npm start

# 3. Tester (nouveau terminal)
.\tester-liaison-equipes.bat

# 4. Ouvrir dans le navigateur
http://localhost:3001/dashboard/equipes
```

---

**✨ Tout est prêt ! Consultez les documents selon vos besoins.**

---

*Index créé le : 11 octobre 2025*  
*Dernière mise à jour : 11 octobre 2025*
