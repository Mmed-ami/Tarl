# 🎓 Guide d'Utilisation - Page Équipes Pédagogiques

**URL :** http://localhost:3001/dashboard/equipes

---

## 📋 Table des Matières

1. [Accès à la Page](#accès-à-la-page)
2. [Description de la Page](#description-de-la-page)
3. [Fonctionnalités Disponibles](#fonctionnalités-disponibles)
4. [Guide d'Utilisation](#guide-dutilisation)
5. [Structure des Équipes](#structure-des-équipes)
6. [Démarrage des Services](#démarrage-des-services)
7. [Dépannage](#dépannage)

---

## 🚀 Accès à la Page

### Prérequis
1. **Backend démarré** (auth-service sur port 8080)
2. **Frontend démarré** (sur port 3001)
3. **Authentification** : Vous devez être connecté avec un compte admin

### URL d'accès
```
http://localhost:3001/dashboard/equipes
```

### Navigation
1. Connectez-vous à la plateforme
2. Accédez au Dashboard Admin
3. Cliquez sur l'onglet **"Équipes"** dans le menu latéral
4. Ou accédez directement à `/dashboard/equipes`

---

## 📖 Description de la Page

La page **Équipes Pédagogiques** permet de gérer les affectations des enseignants aux différents niveaux scolaires (CE1 à CE6).

### Vue d'ensemble

La page se compose de **2 sections principales** :

#### 1️⃣ **Sidebar Gauche** - Liste des Niveaux
- Affiche les 6 niveaux (CE1 → CE6)
- Pour chaque niveau :
  - 🎓 Nom du niveau (ex: CE1 - Niveau 1)
  - 📚 Nombre de classes
  - 👥 Nombre d'élèves
  - 🏫 Liste des classes (ex: 1APG-1, 1APG-2, etc.)

#### 2️⃣ **Panneau Principal** - Détails de l'Équipe
Quand vous sélectionnez un niveau, vous voyez :
- **En-tête** : Statistiques du niveau (nombre d'élèves, classes)
- **Liste des classes** du niveau
- **Équipe pédagogique** avec 3 matières :
  - 🔢 **Mathématiques**
  - 📚 **Français**
  - ✍️ **Arabe**

---

## ⚡ Fonctionnalités Disponibles

### 1. **Consultation des Équipes**
- ✅ Voir tous les niveaux et leurs équipes
- ✅ Voir les professeurs affectés à chaque matière
- ✅ Voir les statistiques (classes, élèves)
- ✅ Voir les informations de contact des professeurs

### 2. **Modification des Affectations** 
Pour chaque matière, vous pouvez :

#### ✏️ **Modifier un professeur**
1. Cliquez sur le bouton **"Modifier"** à côté de la matière
2. Un menu déroulant apparaît avec la liste des enseignants
3. Sélectionnez le nouveau professeur
4. Cliquez sur **"Valider"** pour confirmer
5. Ou cliquez sur **"Annuler"** pour annuler

#### 💾 **Sauvegarde**
- Les modifications sont enregistrées immédiatement dans la base de données
- Une notification de succès apparaît en haut à droite
- Les données sont rechargées automatiquement

### 3. **Statistiques Globales**
En bas de la sidebar, vous trouvez :
- 📊 **Total Classes** : Nombre total de classes dans l'école
- 👥 **Total Élèves** : Nombre total d'élèves
- 👨‍🏫 **Enseignants** : Nombre total d'enseignants affectés (18)

---

## 📘 Guide d'Utilisation

### Scénario 1 : Consulter une équipe

```
1. Accédez à http://localhost:3001/dashboard/equipes
2. Dans la sidebar, cliquez sur un niveau (ex: CE1)
3. Le panneau principal affiche :
   - Les classes du niveau
   - Les 3 professeurs (Maths, Français, Arabe)
   - Leurs coordonnées
```

### Scénario 2 : Modifier un professeur

```
1. Sélectionnez un niveau (ex: CE2)
2. Trouvez la matière à modifier (ex: Mathématiques)
3. Cliquez sur "Modifier"
4. Sélectionnez le nouveau professeur dans la liste
5. Cliquez sur "Valider"
6. ✅ Confirmation : "Professeur mis à jour avec succès !"
```

### Scénario 3 : Voir toutes les équipes

```
1. Parcourez les 6 niveaux dans la sidebar
2. Cliquez sur chaque niveau pour voir son équipe
3. Les statistiques globales sont visibles en permanence
```

---

## 🏫 Structure des Équipes

### Concept
**1 NIVEAU = 1 ÉQUIPE = 3 ENSEIGNANTS**

Chaque équipe enseigne dans **TOUTES les classes** de son niveau.

### Répartition Actuelle

#### CE1 (5 classes: 1APG-1 → 1APG-5)
- 📐 Mathématiques : Rachid Mamoun
- 📖 Français : Loubna Mansouri
- 📝 Arabe : Hanane Mani

#### CE2 (5 classes: 2APG-1 → 2APG-5)
- 📐 Mathématiques : Lamia Dreoua
- 📖 Français : Azzedine Alaoui
- 📝 Arabe : Imane Loghzal

#### CE3 (5 classes: 3APG-1 → 3APG-5)
- 📐 Mathématiques : Rabia Belahcen
- 📖 Français : Imane Mssili
- 📝 Arabe : Nadia Hanim

#### CE4 (5 classes: 4APG-1 → 4APG-5)
- 📐 Mathématiques : Jalal Harouch
- 📖 Français : Hajiba Meliani
- 📝 Arabe : Hanae Kadibouzaid

#### CE5 (5 classes: 5APG-1 → 5APG-5)
- 📐 Mathématiques : Fatima Zahra Zouine
- 📖 Français : Jalila Dib
- 📝 Arabe : Mohammed Chahidi

#### CE6 (5 classes: 6APG-1 → 6APG-5)
- 📐 Mathématiques : Salima Bougar
- 📖 Français : Oumaima Eljaouhari
- 📝 Arabe : Abdelali Affane

### Statistiques
- **6 niveaux** (CE1 → CE6)
- **6 équipes** (1 par niveau)
- **30 classes** (5 par niveau)
- **18 enseignants** (3 par équipe)

---

## 🚀 Démarrage des Services

### Option 1 : Script de démarrage complet
```bash
# Démarrer backend + frontend
./demarrer-plateforme.bat
```

### Option 2 : Démarrage manuel

#### Backend (Auth Service)
```bash
cd backend/auth-service
mvn spring-boot:run
```
Le service démarre sur **http://localhost:8080**

#### Frontend
```bash
cd frontend
npm run dev
```
Le frontend démarre sur **http://localhost:3001**

---

## 🔧 Dépannage

### Problème 1 : "Impossible de charger les équipes"

**Cause :** Le backend n'est pas démarré

**Solution :**
```bash
# Vérifier si le backend est démarré
curl http://localhost:8080/api/teams

# Si erreur, démarrer le backend
cd backend/auth-service
mvn spring-boot:run
```

### Problème 2 : Page blanche ou erreur 404

**Cause :** Le frontend n'est pas démarré

**Solution :**
```bash
# Vérifier si le frontend est démarré
curl http://localhost:3001

# Si erreur, démarrer le frontend
cd frontend
npm run dev
```

### Problème 3 : "Session expirée" ou redirection vers login

**Cause :** Token d'authentification expiré ou manquant

**Solution :**
1. Reconnectez-vous à la plateforme
2. Utilisez un compte avec le rôle **ADMIN**
3. Accédez à nouveau à `/dashboard/equipes`

### Problème 4 : Les modifications ne s'enregistrent pas

**Vérifications :**
1. ✅ Backend démarré et accessible
2. ✅ Token d'authentification valide
3. ✅ Base de données PostgreSQL démarrée
4. ✅ Console navigateur : Vérifier les erreurs

**Solution :**
```bash
# Vérifier les logs du backend
cd backend/auth-service
# Voir la console Maven pour les erreurs
```

---

## 📊 API Utilisée

La page utilise l'API REST suivante :

### Endpoints
```
GET  /api/teams                    → Toutes les équipes
GET  /api/teams/level/{level}      → Équipe d'un niveau
PUT  /api/teams/level/{level}      → Mettre à jour une équipe
GET  /api/teams/teacher/{id}       → Équipe d'un enseignant
GET  /api/teams/student/{id}/teachers → Enseignants d'un élève
```

### Exemple de requête
```bash
# Récupérer toutes les équipes
curl http://localhost:8080/api/teams

# Récupérer l'équipe CE1
curl http://localhost:8080/api/teams/level/CE1

# Mettre à jour l'équipe CE1
curl -X PUT http://localhost:8080/api/teams/level/CE1 \
  -H "Content-Type: application/json" \
  -d '{
    "mathTeacherId": 5,
    "frenchTeacherId": 6,
    "arabicTeacherId": 7
  }'
```

---

## 🎨 Interface Utilisateur

### Design
- ✨ **Animations fluides** avec Framer Motion
- 🎨 **Design moderne** avec Tailwind CSS
- 📱 **Responsive** (desktop, tablette, mobile)
- 🌈 **Couleurs distinctes** par niveau
- 🔔 **Notifications** en temps réel

### Icônes et Couleurs
| Matière | Icône | Couleur |
|---------|-------|---------|
| Mathématiques | 🔢 | Bleu |
| Français | 📚 | Vert |
| Arabe | ✍️ | Indigo |

---

## 📁 Fichiers Concernés

### Frontend
```
frontend/src/
├── pages/
│   └── DashboardPage.jsx           → Page principale dashboard
├── components/
│   ├── admin/
│   │   └── TeamsManagementSidebar.jsx → Composant équipes
│   └── team/
│       ├── TeamCard.jsx            → Carte d'équipe
│       ├── TeacherCard.jsx         → Carte enseignant
│       ├── TeamManagement.jsx      → Gestion équipes
│       └── TeamEditModal.jsx       → Modal de modification
└── services/
    └── teamService.js              → Service API équipes
```

### Backend
```
backend/auth-service/src/main/java/com/tarl/authservice/
├── controller/
│   └── TeamController.java         → Contrôleur REST
├── service/
│   └── TeamService.java            → Logique métier
├── repository/
│   └── LevelTeamRepository.java    → Accès base de données
├── model/
│   └── LevelTeam.java              → Entité équipe
└── dto/
    ├── TeamResponseDTO.java        → DTO réponse
    └── TeamMemberDTO.java          → DTO membre équipe
```

### Base de Données
```sql
-- Table principale
level_teams (
  id, level, 
  math_teacher_id, french_teacher_id, arabic_teacher_id,
  academic_year, created_at, updated_at
)

-- Vues SQL
team_summary              → Résumé des équipes
class_team_assignments    → Affectations détaillées
```

---

## ✅ Points Clés à Retenir

1. ✅ **Page déjà fonctionnelle** : Tout est implémenté et prêt
2. ✅ **URL** : http://localhost:3001/dashboard/equipes
3. ✅ **Accès** : Nécessite un compte admin
4. ✅ **Fonctionnalités** :
   - Consultation des équipes par niveau
   - Modification des affectations professeurs
   - Statistiques en temps réel
   - Interface moderne et intuitive
5. ✅ **Services nécessaires** :
   - Backend (port 8080)
   - Frontend (port 3001)
   - PostgreSQL (base de données)

---

## 🎯 Prochaines Étapes

Pour accéder à la page maintenant :

```bash
# 1. Démarrer les services (si pas déjà fait)
./demarrer-plateforme.bat

# 2. Se connecter à la plateforme
# http://localhost:3001/login

# 3. Accéder aux équipes
# http://localhost:3001/dashboard/equipes

# 4. Profiter ! 🎉
```

---

**Date de création :** 12 octobre 2025  
**Version :** 1.0  
**Auteur :** Plateforme TARL

---

## 🆘 Support

Si vous rencontrez des problèmes :

1. Vérifiez que tous les services sont démarrés
2. Consultez les logs du backend
3. Vérifiez la console du navigateur (F12)
4. Vérifiez la connexion à la base de données

**Fichiers de référence :**
- `RAPPORT_AFFECTATIONS_EQUIPES.md` - Rapport détaillé des équipes
- `create_level_teams.sql` - Script SQL de création
- `GUIDE_GESTION_EQUIPES.md` - Guide de gestion global

