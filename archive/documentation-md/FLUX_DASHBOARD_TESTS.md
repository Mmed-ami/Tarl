# 🔄 Flux Complet: Dashboard Tests → Backend → Base de Données

## 📍 URL: `http://localhost:3001/dashboard/tests`

---

## 🎯 Flux de Données Complet

```
┌─────────────────────────────────────────────────────────────────────┐
│  FRONTEND (React)                                                   │
│  http://localhost:3001/dashboard/tests                             │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  DashboardPage.jsx (ligne 2360)                                     │
│  → Affiche le composant <AdminPlacementTestsPage />                │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  AdminPlacementTestsPage.jsx                                        │
│  • État: selectedLevel = 'CE6'                                      │
│  • Au montage: loadAllDataForLevel()                                │
│  • Pour chaque matière: charge les objectifs depuis l'API          │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  placementTestManagementService.js                                  │
│  getObjectivesByLevelAndSubject(level, subject, token)             │
│                                                                      │
│  Appelle:                                                            │
│  GET http://localhost:8082/api/placement-tests/ce6/maths/objectives│
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  BACKEND (Spring Boot)                                              │
│  http://localhost:8082                                              │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  PlacementTestController.java                                       │
│  @GetMapping("/{level}/{subject}/objectives")                       │
│  → Ligne 160-170                                                    │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  PlacementTestService.java                                          │
│  getObjectivesByLevelAndSubject(level, subject)                     │
│  → Ligne 185-212                                                    │
│                                                                      │
│  1. Trouve le test via: findBySubjectAndLevel()                     │
│  2. Récupère les objectifs du test                                  │
│  3. Pour chaque objectif, charge ses questions                      │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  Repositories (JPA)                                                 │
│  • PlacementTestRepository                                          │
│  • PlacementTestObjectiveRepository                                 │
│  • PlacementTestQuestionRepository                                  │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  BASE DE DONNÉES (PostgreSQL)                                       │
│                                                                      │
│  placement_tests                                                    │
│  ├─ id: 1                                                           │
│  ├─ subject: "maths"                                                │
│  ├─ level: "ce6"                                                    │
│  └─ objectives_count: 6                                             │
│                                                                      │
│  placement_test_objectives                                          │
│  ├─ id: 1                                                           │
│  ├─ test_id: 1                                                      │
│  ├─ objective_number: 1                                             │
│  ├─ title: "Numération et Sens du Nombre"                           │
│  └─ questions_count: 4                                              │
│                                                                      │
│  placement_test_questions                                           │
│  ├─ id: 1                                                           │
│  ├─ test_id: 1                                                      │
│  ├─ objective_id: 1                                                 │
│  ├─ question_number: 1                                              │
│  ├─ question_text: "Écris en chiffres..."                           │
│  ├─ correct_answer: "4023"                                          │
│  └─ explanation: "Le nombre..."                                     │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓ (Réponse remonte)
┌─────────────────────────────────────────────────────────────────────┐
│  RESPONSE (JSON)                                                    │
│  [                                                                   │
│    {                                                                 │
│      "id": 1,                                                        │
│      "title": "Numération et Sens du Nombre",                       │
│      "description": "Lire, écrire, comparer...",                    │
│      "questions": [                                                  │
│        {                                                             │
│          "id": 1,                                                    │
│          "questionText": "Écris en chiffres...",                    │
│          "correctAnswer": "4023",                                   │
│          "explanation": "..."                                        │
│        }                                                             │
│      ]                                                               │
│    }                                                                 │
│  ]                                                                   │
└─────────────────────────────────────────────────────────────────────┘
                              │
                              ↓
┌─────────────────────────────────────────────────────────────────────┐
│  AdminPlacementTestsPage.jsx                                        │
│  → Affiche les objectifs et questions dans l'interface             │
│  → Possibilité de créer/modifier/supprimer via les nouveaux endpoints│
└─────────────────────────────────────────────────────────────────────┘
```

---

## 📋 Endpoints Disponibles

### 🔍 Lecture (GET)
| Endpoint | Description |
|----------|-------------|
| `GET /{level}/{subject}/objectives` | Récupérer objectifs + questions |
| `GET /subject/{subject}` | Tous les tests d'une matière |
| `GET /{testId}` | Détails d'un test |

### ✏️ Écriture (POST/PUT/DELETE)
| Endpoint | Description |
|----------|-------------|
| `POST /objectives` | Créer un objectif ✅ NOUVEAU |
| `PUT /objectives/{id}` | Modifier un objectif ✅ NOUVEAU |
| `DELETE /objectives/{id}` | Supprimer un objectif ✅ NOUVEAU |
| `POST /questions` | Créer une question ✅ NOUVEAU |
| `PUT /questions/{id}` | Modifier une question ✅ NOUVEAU |
| `DELETE /questions/{id}` | Supprimer une question ✅ NOUVEAU |

---

## 🎨 Interface Utilisateur

### Niveaux (Sidebar)
```
┌──────────────┐
│  CE1         │
│  CE2         │
│  CE3         │
│  CE4         │
│  CE5         │
│ ▶ CE6 ◀      │ ← Sélectionné
└──────────────┘
```

### Matières (Contenu Principal)
```
┌────────────────────────────────────────────┐
│ 🔢 Mathématiques                           │
│ ┌──────────────────────────────────────┐   │
│ │ Obj 1: Numération et Sens du Nombre  │   │
│ │ • Q1: Écris en chiffres...           │   │
│ │ • Q2: Compare les nombres...         │   │
│ └──────────────────────────────────────┘   │
│                                             │
│ 📝 Français                                │
│ 📖 Arabe                                   │
└────────────────────────────────────────────┘
```

---

## 🔐 Authentification

Chaque requête inclut le token de l'utilisateur connecté:
```javascript
headers: {
  'Authorization': `Bearer ${currentUser.token}`
}
```

---

## 🎯 Données Affichées par Niveau

### Pour CE6 - Mathématiques:
1. **Numération et Sens du Nombre** (4 questions)
2. **Calculs Opératoires** (5 questions)
3. **Mesures et Grandeurs** (3 questions)
4. **Géométrie** (2 questions)
5. **Organisation et Gestion de Données** (2 questions)
6. **Résolution de Problèmes** (4 questions)

**Total: 6 objectifs, 20 questions**

---

## 📊 Structure des Données

### Objectif
```json
{
  "id": 1,
  "testId": 1,
  "objectiveNumber": 1,
  "title": "Numération et Sens du Nombre",
  "description": "Lire, écrire, comparer...",
  "questionsCount": 4,
  "passingThreshold": 70.0,
  "questions": [...]
}
```

### Question
```json
{
  "id": 1,
  "testId": 1,
  "objectiveId": 1,
  "questionNumber": 1,
  "questionText": "Écris en chiffres...",
  "questionType": "open_ended",
  "correctAnswer": "4023",
  "explanation": "Le nombre...",
  "difficultyLevel": "medium",
  "timeLimitSeconds": 60,
  "points": 1.0
}
```

---

## 🚀 Fallback (Données Hardcodées)

Si l'API ne répond pas, le frontend affiche des données hardcodées dans `testStructure` (AdminPlacementTestsPage.jsx, lignes 24-279).

Cela garantit que l'interface reste fonctionnelle même sans backend.

---

## ✅ Résumé

| Composant | Statut | Description |
|-----------|--------|-------------|
| Frontend | ✅ OK | Affiche les tests par niveau/matière |
| Service | ✅ OK | Appelle les bons endpoints |
| Backend | ✅ OK | Endpoints CRUD complets |
| Database | ✅ OK | Tables et relations existantes |
| Port | ✅ 8082 | Correctement configuré |

**Tout est prêt à utiliser! 🎉**

