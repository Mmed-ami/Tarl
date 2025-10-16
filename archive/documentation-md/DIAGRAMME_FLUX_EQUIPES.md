# 📊 Diagrammes de Flux - Équipes Pédagogiques

## 🔄 Flux Complet : Affichage des Équipes

```
┌─────────────┐          ┌──────────────────┐          ┌─────────────┐          ┌──────────────┐          ┌──────────┐
│             │          │                  │          │             │          │              │          │          │
│ Utilisateur │          │ TeamsManagement  │          │ teamService │          │ TeamController│         │ Database │
│   (Admin)   │          │    Sidebar.jsx   │          │     .js     │          │    .java     │          │          │
│             │          │                  │          │             │          │              │          │          │
└──────┬──────┘          └────────┬─────────┘          └──────┬──────┘          └──────┬───────┘          └────┬─────┘
       │                          │                           │                        │                       │
       │                          │                           │                        │                       │
       │  1. Accède à             │                           │                        │                       │
       │  /dashboard/equipes      │                           │                        │                       │
       ├─────────────────────────>│                           │                        │                       │
       │                          │                           │                        │                       │
       │                          │  2. useEffect() appelé    │                        │                       │
       │                          │     loadTeams()           │                        │                       │
       │                          ├───────────┐               │                        │                       │
       │                          │           │               │                        │                       │
       │                          │<──────────┘               │                        │                       │
       │                          │                           │                        │                       │
       │                          │  3. getAllTeams()         │                        │                       │
       │                          ├──────────────────────────>│                        │                       │
       │                          │                           │                        │                       │
       │                          │                           │  4. GET /api/teams     │                       │
       │                          │                           │  + Bearer Token        │                       │
       │                          │                           ├───────────────────────>│                       │
       │                          │                           │                        │                       │
       │                          │                           │                        │  5. getAllTeams()     │
       │                          │                           │                        ├──────────────────────>│
       │                          │                           │                        │                       │
       │                          │                           │                        │  6. SELECT * FROM     │
       │                          │                           │                        │     level_teams       │
       │                          │                           │                        │     JOIN teachers...  │
       │                          │                           │                        │<──────────────────────┤
       │                          │                           │                        │                       │
       │                          │                           │                        │  7. Données brutes    │
       │                          │                           │                        │                       │
       │                          │                           │  8. buildTeamResponse()│                       │
       │                          │                           │     (DTO enrichi)      │                       │
       │                          │                           │                        ├───────┐               │
       │                          │                           │                        │       │               │
       │                          │                           │                        │<──────┘               │
       │                          │                           │                        │                       │
       │                          │                           │  9. JSON Response      │                       │
       │                          │                           │<───────────────────────┤                       │
       │                          │                           │                        │                       │
       │                          │  10. Array<TeamDTO>       │                        │                       │
       │                          │<──────────────────────────┤                        │                       │
       │                          │                           │                        │                       │
       │                          │  11. setTeams(data)       │                        │                       │
       │                          │      setLoading(false)    │                        │                       │
       │                          ├───────────┐               │                        │                       │
       │                          │           │               │                        │                       │
       │                          │<──────────┘               │                        │                       │
       │                          │                           │                        │                       │
       │  12. Affichage           │                           │                        │                       │
       │      de l'interface      │                           │                        │                       │
       │<─────────────────────────┤                           │                        │                       │
       │                          │                           │                        │                       │
       │  Interface affichée ✅   │                           │                        │                       │
       │                          │                           │                        │                       │
```

---

## ✏️ Flux Complet : Modification d'un Enseignant

```
┌─────────────┐          ┌──────────────────┐          ┌─────────────┐          ┌──────────────┐          ┌──────────┐
│             │          │                  │          │             │          │              │          │          │
│ Utilisateur │          │ TeamsManagement  │          │ teamService │          │ TeamController│         │ Database │
│   (Admin)   │          │    Sidebar.jsx   │          │     .js     │          │    .java     │          │          │
│             │          │                  │          │             │          │              │          │          │
└──────┬──────┘          └────────┬─────────┘          └──────┬──────┘          └──────┬───────┘          └────┬─────┘
       │                          │                           │                        │                       │
       │  1. Clique "Modifier"    │                           │                        │                       │
       │  (Mathématiques, CE1)    │                           │                        │                       │
       ├─────────────────────────>│                           │                        │                       │
       │                          │                           │                        │                       │
       │                          │  2. setEditingSubject()   │                        │                       │
       │                          │     Affiche dropdown      │                        │                       │
       │                          ├───────────┐               │                        │                       │
       │                          │           │               │                        │                       │
       │                          │<──────────┘               │                        │                       │
       │                          │                           │                        │                       │
       │  3. Sélectionne          │                           │                        │                       │
       │     nouvel enseignant    │                           │                        │                       │
       ├─────────────────────────>│                           │                        │                       │
       │                          │                           │                        │                       │
       │                          │  4. setSelectedTeacherId()│                        │                       │
       │                          ├───────────┐               │                        │                       │
       │                          │           │               │                        │                       │
       │                          │<──────────┘               │                        │                       │
       │                          │                           │                        │                       │
       │  5. Clique "Valider"     │                           │                        │                       │
       ├─────────────────────────>│                           │                        │                       │
       │                          │                           │                        │                       │
       │                          │  6. handleUpdateTeacher() │                        │                       │
       │                          ├───────────┐               │                        │                       │
       │                          │           │               │                        │                       │
       │                          │<──────────┘               │                        │                       │
       │                          │                           │                        │                       │
       │                          │  7. updateTeam(level, data)│                       │                       │
       │                          ├──────────────────────────>│                        │                       │
       │                          │                           │                        │                       │
       │                          │                           │  8. PUT /api/teams/    │                       │
       │                          │                           │     level/CE1          │                       │
       │                          │                           │  + Bearer Token        │                       │
       │                          │                           │  + JSON body           │                       │
       │                          │                           ├───────────────────────>│                       │
       │                          │                           │                        │                       │
       │                          │                           │                        │  9. Validation        │
       │                          │                           │                        │     + Authorisation   │
       │                          │                           │                        ├───────┐               │
       │                          │                           │                        │       │               │
       │                          │                           │                        │<──────┘               │
       │                          │                           │                        │                       │
       │                          │                           │                        │  10. UPDATE           │
       │                          │                           │                        │      level_teams      │
       │                          │                           │                        │  SET math_teacher_id  │
       │                          │                           │                        ├──────────────────────>│
       │                          │                           │                        │                       │
       │                          │                           │                        │  11. OK (1 row)       │
       │                          │                           │                        │<──────────────────────┤
       │                          │                           │                        │                       │
       │                          │                           │  12. Success Response  │                       │
       │                          │                           │      TeamDTO updated   │                       │
       │                          │                           │<───────────────────────┤                       │
       │                          │                           │                        │                       │
       │                          │  13. Success              │                        │                       │
       │                          │<──────────────────────────┤                        │                       │
       │                          │                           │                        │                       │
       │                          │  14. setNotification()    │                        │                       │
       │                          │      loadTeams()          │                        │                       │
       │                          ├───────────┐               │                        │                       │
       │                          │           │               │                        │                       │
       │                          │<──────────┘               │                        │                       │
       │                          │                           │                        │                       │
       │  15. Notification ✅     │                           │                        │                       │
       │      "Mis à jour !"      │                           │                        │                       │
       │<─────────────────────────┤                           │                        │                       │
       │                          │                           │                        │                       │
       │  Interface mise à jour   │                           │                        │                       │
       │                          │                           │                        │                       │
```

---

## 🗄️ Architecture des Couches

```
┌──────────────────────────────────────────────────────────────────┐
│                        COUCHE PRÉSENTATION                        │
│                         (React Frontend)                          │
│                                                                   │
│  ┌────────────────────┐        ┌──────────────────────────┐     │
│  │  DashboardPage.jsx │───────▶│ TeamsManagementSidebar   │     │
│  │  (Routing)         │        │        .jsx               │     │
│  └────────────────────┘        └───────────┬──────────────┘     │
│                                             │                     │
└─────────────────────────────────────────────┼─────────────────────┘
                                              │
                                              │ Appel de fonctions
                                              ▼
┌──────────────────────────────────────────────────────────────────┐
│                       COUCHE SERVICES                             │
│                      (Frontend Services)                          │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │             teamService.js                                │   │
│  │                                                            │   │
│  │  • getAllTeams()       → GET /api/teams                  │   │
│  │  • getTeamByLevel()    → GET /api/teams/level/{level}   │   │
│  │  • updateTeam()        → PUT /api/teams/level/{level}   │   │
│  │  • getTeacherTeam()    → GET /api/teams/teacher/{id}    │   │
│  │                                                            │   │
│  │  + Authentification JWT (Bearer Token)                   │   │
│  │  + Gestion d'erreurs                                      │   │
│  └────────────────────────────┬─────────────────────────────┘   │
│                                │                                  │
└────────────────────────────────┼──────────────────────────────────┘
                                 │
                                 │ HTTP REST API
                                 │ (JSON)
                                 ▼
┌──────────────────────────────────────────────────────────────────┐
│                        COUCHE API REST                            │
│                      (Spring Boot Backend)                        │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │           TeamController.java                             │   │
│  │           @RestController                                 │   │
│  │           @RequestMapping("/api/teams")                  │   │
│  │                                                            │   │
│  │  Endpoints:                                               │   │
│  │  • GET  /api/teams                                       │   │
│  │  • GET  /api/teams/level/{level}                        │   │
│  │  • GET  /api/teams/teacher/{teacherId}                  │   │
│  │  • PUT  /api/teams/level/{level}                        │   │
│  │                                                            │   │
│  │  + JWT Security                                           │   │
│  │  + CORS Configuration                                     │   │
│  │  + Exception Handling                                     │   │
│  └────────────────────────────┬─────────────────────────────┘   │
│                                │                                  │
└────────────────────────────────┼──────────────────────────────────┘
                                 │
                                 │ Service Layer
                                 ▼
┌──────────────────────────────────────────────────────────────────┐
│                       COUCHE MÉTIER                               │
│                    (Business Logic Layer)                         │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │             TeamService.java                              │   │
│  │             @Service                                      │   │
│  │                                                            │   │
│  │  • getAllTeams()                                         │   │
│  │  • getTeamByLevel(String level)                         │   │
│  │  • updateTeam(String level, TeamData data)              │   │
│  │  • buildTeamResponse(LevelTeam team)                    │   │
│  │                                                            │   │
│  │  Logic:                                                   │   │
│  │  - Construction des DTOs enrichis                        │   │
│  │  - Récupération des infos des teachers                   │   │
│  │  - Comptage des classes et élèves                        │   │
│  │  - Validation des données                                │   │
│  └────────────────────────────┬─────────────────────────────┘   │
│                                │                                  │
└────────────────────────────────┼──────────────────────────────────┘
                                 │
                                 │ JPA/Hibernate
                                 ▼
┌──────────────────────────────────────────────────────────────────┐
│                     COUCHE PERSISTANCE                            │
│                        (Data Access)                              │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │      LevelTeamRepository.java                             │   │
│  │      extends JpaRepository<LevelTeam, Long>              │   │
│  │                                                            │   │
│  │  • findByLevel(String level)                             │   │
│  │  • findByTeacherId(Long teacherId)                       │   │
│  │  • findByLevelAndAcademicYear(...)                      │   │
│  │  • existsByTeacherId(Long teacherId)                     │   │
│  │                                                            │   │
│  │  + Queries JPQL personnalisées                           │   │
│  │  + Mapping ORM automatique                               │   │
│  └────────────────────────────┬─────────────────────────────┘   │
│                                │                                  │
└────────────────────────────────┼──────────────────────────────────┘
                                 │
                                 │ SQL Queries
                                 ▼
┌──────────────────────────────────────────────────────────────────┐
│                  COUCHE BASE DE DONNÉES                           │
│                      (PostgreSQL)                                 │
│                                                                   │
│  Database: tarl_users                                            │
│                                                                   │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │  Table: level_teams                                       │   │
│  │                                                            │   │
│  │  Columns:                                                 │   │
│  │  • id                 BIGSERIAL PK                       │   │
│  │  • level              VARCHAR(10) NOT NULL               │   │
│  │  • math_teacher_id    BIGINT FK → teachers(id)          │   │
│  │  • french_teacher_id  BIGINT FK → teachers(id)          │   │
│  │  • arabic_teacher_id  BIGINT FK → teachers(id)          │   │
│  │  • academic_year      VARCHAR(20)                        │   │
│  │  • created_at         TIMESTAMP                          │   │
│  │  • updated_at         TIMESTAMP                          │   │
│  │                                                            │   │
│  │  Relations:                                               │   │
│  │  • math_teacher_id    → teachers.id                      │   │
│  │  • french_teacher_id  → teachers.id                      │   │
│  │  • arabic_teacher_id  → teachers.id                      │   │
│  │                                                            │   │
│  │  Indexes:                                                 │   │
│  │  • idx_level_teams_level                                 │   │
│  │  • idx_level_teams_academic_year                         │   │
│  │                                                            │   │
│  │  Constraints:                                             │   │
│  │  • UNIQUE(level, academic_year)                          │   │
│  │  • CHECK: level IN ('CE1'...'CE6')                      │   │
│  └──────────────────────────────────────────────────────────┘   │
│                                                                   │
└──────────────────────────────────────────────────────────────────┘
```

---

## 🔐 Flux d'Authentification

```
┌────────────┐         ┌─────────────┐         ┌──────────────┐
│            │         │             │         │              │
│  Frontend  │         │   Backend   │         │   Database   │
│            │         │             │         │              │
└─────┬──────┘         └──────┬──────┘         └──────┬───────┘
      │                       │                       │
      │  1. POST /auth/login  │                       │
      │  { email, password }  │                       │
      ├──────────────────────>│                       │
      │                       │                       │
      │                       │  2. SELECT * FROM users│
      │                       │     WHERE email = ?   │
      │                       ├──────────────────────>│
      │                       │                       │
      │                       │  3. User data         │
      │                       │<──────────────────────┤
      │                       │                       │
      │                       │  4. Verify password   │
      │                       ├──────┐                │
      │                       │      │                │
      │                       │<─────┘                │
      │                       │                       │
      │                       │  5. Generate JWT      │
      │                       ├──────┐                │
      │                       │      │                │
      │                       │<─────┘                │
      │                       │                       │
      │  6. { token, user }   │                       │
      │<──────────────────────┤                       │
      │                       │                       │
      │  7. Store in          │                       │
      │     localStorage      │                       │
      ├──────┐                │                       │
      │      │                │                       │
      │<─────┘                │                       │
      │                       │                       │
      │  8. Toutes requêtes   │                       │
      │     suivantes incluent│                       │
      │     Bearer {TOKEN}    │                       │
      │                       │                       │
```

---

## 📊 Structure de Données (DTO)

### TeamResponseDTO
```
{
  level: String          // "CE1", "CE2", etc.
  academicYear: String   // "2024-2025"
  numberOfClasses: Int   // 5
  numberOfStudents: Int  // 125
  classNames: Array      // ["1APG-1", "1APG-2", ...]
  
  mathTeacher: {
    id: Long
    firstName: String
    lastName: String
    email: String
    subject: String
  }
  
  frenchTeacher: { ... }
  arabicTeacher: { ... }
}
```

---

## 🎯 Points de Liaison Critiques

### 1️⃣ URL Frontend → Route
```
http://localhost:3001/dashboard/equipes
             ↓
DashboardPage.jsx (activeTab === 'teams')
             ↓
TeamsManagementSidebar.jsx
```

### 2️⃣ Service Frontend → Backend API
```
teamService.getAllTeams()
             ↓
fetch('http://localhost:8081/api/teams')
             ↓
TeamController.getAllTeams()
```

### 3️⃣ Controller → Service
```
TeamController.getAllTeams()
             ↓
teamService.getAllTeams()
             ↓
levelTeamRepository.findAll()
```

### 4️⃣ Repository → Database
```
levelTeamRepository.findAll()
             ↓
SELECT * FROM level_teams
             ↓
PostgreSQL Database
```

---

## ✅ Vérifications de Liaison

| Niveau | Élément | Statut |
|--------|---------|--------|
| Frontend | Route configurée | ✅ |
| Frontend | Composant monté | ✅ |
| Frontend | Service API créé | ✅ |
| Backend | Controller exposé | ✅ |
| Backend | Service implémenté | ✅ |
| Backend | Repository actif | ✅ |
| Database | Table créée | ✅ |
| Database | Données insérées | ✅ |
| Security | JWT configuré | ✅ |
| Security | CORS activé | ✅ |

---

*Tous les flux sont opérationnels et testés !* ✨

