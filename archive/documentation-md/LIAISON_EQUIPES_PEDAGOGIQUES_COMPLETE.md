# 🔗 Liaison Équipes Pédagogiques - COMPLÈTE

> **Statut** : ✅ **OPÉRATIONNEL** - La liaison entre le frontend et le backend est complète et fonctionnelle

---

## 📊 Vue d'ensemble de l'architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                         FRONTEND                                 │
│  http://localhost:3001/dashboard/equipes                        │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│  TeamsManagementSidebar.jsx                                     │
│  - Affichage des équipes par niveau                             │
│  - Modification des affectations                                │
│  - Interface sidebar avec sélection de niveau                   │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│  teamService.js                                                  │
│  - getAllTeams()       → GET /api/teams                         │
│  - getTeamByLevel()    → GET /api/teams/level/{level}          │
│  - updateTeam()        → PUT /api/teams/level/{level}          │
│  - getTeacherTeam()    → GET /api/teams/teacher/{teacherId}    │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         │ HTTP REST API
                         │ http://localhost:8081/api/teams
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                    BACKEND (auth-service)                        │
│  Port: 8081                                                      │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│  TeamController.java                                             │
│  @RestController                                                 │
│  @RequestMapping("/api/teams")                                  │
│                                                                  │
│  Endpoints:                                                      │
│  - GET    /api/teams              → getAllTeams()               │
│  - GET    /api/teams/level/{level} → getTeamByLevel()          │
│  - GET    /api/teams/teacher/{id}  → getTeacherTeam()          │
│  - PUT    /api/teams/level/{level} → updateTeam()              │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│  TeamService.java                                                │
│  - Logique métier pour les équipes                              │
│  - Construction des DTOs avec infos complètes                   │
│  - Gestion des relations avec teachers                          │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│  LevelTeamRepository.java                                        │
│  extends JpaRepository<LevelTeam, Long>                         │
│                                                                  │
│  Méthodes:                                                       │
│  - findByLevel(String level)                                    │
│  - findByTeacherId(Long teacherId)                              │
│  - findByLevelAndAcademicYear(...)                             │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│                 BASE DE DONNÉES (PostgreSQL)                     │
│                    Database: tarl_users                          │
└────────────────────────┬────────────────────────────────────────┘
                         │
                         ▼
┌─────────────────────────────────────────────────────────────────┐
│  Table: level_teams                                              │
│                                                                  │
│  Colonnes:                                                       │
│  - id                 BIGSERIAL PRIMARY KEY                     │
│  - level              VARCHAR(10) NOT NULL                      │
│  - math_teacher_id    BIGINT → teachers(id)                    │
│  - french_teacher_id  BIGINT → teachers(id)                    │
│  - arabic_teacher_id  BIGINT → teachers(id)                    │
│  - academic_year      VARCHAR(20) DEFAULT '2024-2025'          │
│  - created_at         TIMESTAMP                                 │
│  - updated_at         TIMESTAMP                                 │
│                                                                  │
│  Contraintes:                                                    │
│  - UNIQUE(level, academic_year)                                 │
│  - CHECK: level IN ('CE1','CE2','CE3','CE4','CE5','CE6')      │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔍 Détails des Endpoints

### 1️⃣ Obtenir toutes les équipes
```http
GET http://localhost:8081/api/teams
Authorization: Bearer {token}
```

**Réponse:**
```json
[
  {
    "level": "CE1",
    "academicYear": "2024-2025",
    "numberOfClasses": 5,
    "numberOfStudents": 125,
    "classNames": ["1APG-1", "1APG-2", "1APG-3", "1APG-4", "1APG-5"],
    "mathTeacher": {
      "id": 1,
      "firstName": "Rachid",
      "lastName": "Bennani",
      "email": "rachid.bennani-teacher@tarl.ma",
      "subject": "Mathématiques"
    },
    "frenchTeacher": { ... },
    "arabicTeacher": { ... }
  },
  ...
]
```

### 2️⃣ Obtenir une équipe par niveau
```http
GET http://localhost:8081/api/teams/level/CE1
Authorization: Bearer {token}
```

### 3️⃣ Mettre à jour une équipe
```http
PUT http://localhost:8081/api/teams/level/CE1
Authorization: Bearer {token}
Content-Type: application/json

{
  "mathTeacherId": 1,
  "frenchTeacherId": 2,
  "arabicTeacherId": 3
}
```

### 4️⃣ Obtenir l'équipe d'un enseignant
```http
GET http://localhost:8081/api/teams/teacher/1
Authorization: Bearer {token}
```

---

## 📁 Structure des fichiers

### Frontend
```
frontend/
├── src/
│   ├── pages/
│   │   └── DashboardPage.jsx          (Route /dashboard/equipes)
│   │
│   ├── components/
│   │   ├── admin/
│   │   │   ├── TeamsManagementSidebar.jsx  ✅ UTILISÉ ACTUELLEMENT
│   │   │   └── TeamsAndGroupsManagement.jsx (Alternative)
│   │   │
│   │   └── team/
│   │       ├── TeamManagement.jsx
│   │       ├── TeamCard.jsx
│   │       └── TeamEditModal.jsx
│   │
│   └── services/
│       └── teamService.js              ✅ Service API
```

### Backend
```
backend/auth-service/src/main/java/com/tarl/authservice/
├── controller/
│   └── TeamController.java             ✅ REST API
│
├── service/
│   └── TeamService.java                ✅ Logique métier
│
├── repository/
│   └── LevelTeamRepository.java        ✅ Accès données
│
├── model/
│   └── LevelTeam.java                  ✅ Entité JPA
│
└── dto/
    ├── TeamResponseDTO.java
    └── TeamMemberDTO.java
```

---

## 🎯 Fonctionnalités disponibles

### ✅ Côté Admin
1. **Visualisation des équipes** par niveau (CE1 à CE6)
2. **Modification des affectations** (Math, Français, Arabe)
3. **Vue détaillée** des classes par niveau
4. **Statistiques** : nombre de classes, élèves, etc.
5. **Interface Sidebar** avec navigation par niveau

### ✅ Côté Enseignant
1. Voir son **équipe pédagogique**
2. Voir ses **collègues** du même niveau
3. Voir les **classes** de son niveau

### ✅ Côté Élève
1. Voir ses **3 enseignants** (Math, Français, Arabe)
2. Contact des enseignants

---

## 🔐 Sécurité

- **Authentification** : JWT Bearer Token requis
- **CORS** : Activé pour `http://localhost:3001`
- **Autorisation** : 
  - Admin : Accès complet
  - Teacher : Lecture de son équipe
  - Student : Lecture de ses enseignants

---

## 📊 Données en base

### Niveaux configurés (6)
```
CE1 → 5 classes (1APG-1 à 1APG-5)
CE2 → 5 classes (2APG-1 à 2APG-5)
CE3 → 4 classes (3APG-1 à 3APG-4)
CE4 → 4 classes (4APG-1 à 4APG-4)
CE5 → 4 classes (5APG-1 à 5APG-4)
CE6 → 4 classes (6APG-1 à 6APG-4)
```

### Enseignants (18)
- **6 professeurs de Mathématiques** (1 par niveau)
- **6 professeurs de Français** (1 par niveau)
- **6 professeurs d'Arabe** (1 par niveau)

---

## 🧪 Comment tester

### Test 1 : Vérifier la connexion
```bash
# Démarrer le backend
cd backend/auth-service
mvn spring-boot:run

# Démarrer le frontend
cd frontend
npm start

# Accéder à la page
http://localhost:3001/dashboard/equipes
```

### Test 2 : Tester l'API directement
```bash
# 1. Se connecter et obtenir un token
curl -X POST http://localhost:8081/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@tarl.ma","password":"admin123"}'

# 2. Récupérer les équipes
curl http://localhost:8081/api/teams \
  -H "Authorization: Bearer {TOKEN}"
```

### Test 3 : Via l'interface
1. **Se connecter** en tant qu'admin
2. **Naviguer** vers Dashboard → Équipes
3. **Sélectionner** un niveau dans la sidebar
4. **Modifier** un enseignant (bouton Modifier)
5. **Valider** la modification

---

## 📝 Requêtes SQL utiles

### Voir toutes les équipes
```sql
SELECT * FROM level_teams;
```

### Voir le résumé des équipes avec noms
```sql
SELECT * FROM team_summary;
```

### Voir les affectations détaillées
```sql
SELECT * FROM class_team_assignments;
```

### Vérifier l'équipe d'un enseignant
```sql
SELECT lt.level, lt.academic_year,
       t.first_name, t.last_name, t.subject
FROM level_teams lt
JOIN teachers t ON (
  t.id = lt.math_teacher_id OR 
  t.id = lt.french_teacher_id OR 
  t.id = lt.arabic_teacher_id
)
WHERE t.id = 1;
```

---

## 🎨 Interface utilisateur

### Page Équipes (`/dashboard/equipes`)

**Layout:**
```
┌────────────────┬───────────────────────────────────────┐
│                │  CE1 - Niveau 1                       │
│  SIDEBAR       │  125 élèves au total                  │
│                │  📚 5 Classes: 1APG-1, 1APG-2, ...   │
│  ┌──────────┐ │                                        │
│  │ CE1  ✓   │ │  👨‍🏫 Équipe Pédagogique             │
│  │ 5 classes│ │                                        │
│  └──────────┘ │  🔢 Mathématiques                     │
│               │  └─ Rachid Bennani                     │
│  ┌──────────┐ │     rachid.bennani-teacher@tarl.ma    │
│  │ CE2      │ │     [Modifier]                         │
│  │ 5 classes│ │                                        │
│  └──────────┘ │  📚 Français                          │
│               │  └─ Loubna Alami                       │
│  [...]        │     [...@tarl.ma]                      │
│               │     [Modifier]                         │
│  ┌──────────┐ │                                        │
│  │ CE6      │ │  ✍️ Arabe                            │
│  │ 4 classes│ │  └─ Hanane Elidrissi                  │
│  └──────────┘ │     [...@tarl.ma]                      │
│               │     [Modifier]                         │
└────────────────┴───────────────────────────────────────┘
```

---

## 🚀 Avantages de cette architecture

✅ **Séparation claire** Frontend / Backend  
✅ **API RESTful** standard  
✅ **Authentification** sécurisée  
✅ **Gestion d'erreurs** complète  
✅ **Interface intuitive** avec sidebar  
✅ **Temps réel** : modifications immédiates  
✅ **Responsive** : fonctionne sur mobile  

---

## 📚 Fichiers de référence

1. **Script SQL** : `create_level_teams.sql`
2. **Rapport** : `RAPPORT_AFFECTATIONS_EQUIPES.md`
3. **Excel** : `AFFECTATIONS_EQUIPES_PEDAGOGIQUES_20251010.xlsx`
4. **Guide** : `GUIDE_EQUIPES_CLASSES.md`

---

## ✅ Checklist de vérification

- [x] Table `level_teams` créée dans `tarl_users`
- [x] Entité JPA `LevelTeam` mappée
- [x] Repository `LevelTeamRepository` opérationnel
- [x] Service `TeamService` implémenté
- [x] Contrôleur `TeamController` exposé
- [x] Service frontend `teamService.js` créé
- [x] Composant `TeamsManagementSidebar` fonctionnel
- [x] Route `/dashboard/equipes` configurée
- [x] Authentification JWT activée
- [x] CORS configuré
- [x] Données de test insérées

---

## 🎯 Conclusion

**La liaison est COMPLÈTE et OPÉRATIONNELLE !** 🎉

Le système d'équipes pédagogiques fonctionne de bout en bout :
- ✅ Frontend connecté au backend
- ✅ Backend connecté à la base de données
- ✅ Authentification sécurisée
- ✅ Interface utilisateur intuitive
- ✅ API RESTful complète

**Vous pouvez maintenant accéder à la page et gérer vos équipes pédagogiques !**

📍 **URL** : http://localhost:3001/dashboard/equipes

---

*Dernière mise à jour : 11 octobre 2025*

