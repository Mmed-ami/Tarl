# Architecture Visuelle des Connexions Frontend-Backend

## 📊 Diagramme de Connexion Global

```
┌─────────────────────────────────────────────────────────────────────────┐
│                          FRONTEND (React + Vite)                         │
│                           Port: 5173 / 3000                              │
└───────────────────────────┬─────────────────────────────────────────────┘
                            │
                            │ HTTP/HTTPS Requests
                            │ /api/*
                            ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                     NGINX Proxy / Gateway Service                        │
│                              Port: 8080                                  │
└──────┬──────────┬──────────┬──────────┬──────────┬──────────┬──────────┘
       │          │          │          │          │          │
       ▼          ▼          ▼          ▼          ▼          ▼
   ┌──────┐  ┌────────┐ ┌────────┐ ┌────────┐ ┌─────────┐ ┌────────┐
   │Auth  │  │Assess  │ │  AI    │ │Content │ │Analytics│ │System  │
   │8081  │  │8082    │ │8083    │ │8084    │ │8085     │ │????    │
   │✅    │  │✅      │ │✅      │ │❌      │ │❌       │ │❌      │
   └──────┘  └────────┘ └────────┘ └────────┘ └─────────┘ └────────┘
      │          │          │          │          │            │
      ▼          ▼          ▼          ▼          ▼            ▼
   ┌──────────────────────────────────────────────────────────────┐
   │                    PostgreSQL Database                        │
   │                   tarl_assessments_db                         │
   └──────────────────────────────────────────────────────────────┘
```

---

## 🎨 Légende
- ✅ = Service Implémenté et Fonctionnel
- ⚠️ = Service Partiellement Fonctionnel
- ❌ = Service Non Implémenté

---

## 🔄 Flux de Données par Fonctionnalité

### 1. Authentification (Login)
```
┌──────────┐     POST /api/auth/login     ┌──────────┐     ┌──────────┐
│  Login   │ ──────────────────────────▶  │ Gateway  │ ──▶ │Auth      │
│  Page    │                               │          │     │Service   │
│          │ ◀──────────────────────────  │          │ ◀── │:8081     │
└──────────┘  JWT Token + User Info       └──────────┘     └──────────┘
                                                                  │
                                                                  ▼
                                                            ┌──────────┐
                                                            │PostgreSQL│
                                                            │users     │
                                                            └──────────┘
```

**Statut**: ✅ **Connecté à 100%**

---

### 2. Passer un Test TARL
```
┌──────────┐  GET /api/tests/by-level/CE6/by-subject/maths  ┌────────────┐
│Test Page │ ─────────────────────────────────────────────▶ │Gateway     │
│          │                                                 │            │
│          │ ◀───────────────────────────────────────────── │            │
└──────────┘     Test + Questions                           └─────┬──────┘
      │                                                            │
      │                                                            ▼
      │  POST /api/tests/:id/submit                     ┌────────────────┐
      └───────────────────────────────────────────────▶ │Assessment      │
                                                         │Service :8082   │
           Results + Analysis ◀───────────────────────  │                │
                                                         └───────┬────────┘
                                                                 │
                                                                 ▼
                                                         ┌────────────────┐
                                                         │PostgreSQL      │
                                                         │placement_tests │
                                                         │questions       │
                                                         │test_results    │
                                                         └────────────────┘
```

**Statut**: ✅ **Connecté à 100%**

---

### 3. Dashboard Enseignant
```
┌──────────────┐  GET /api/teachers/:id/dashboard  ┌──────────┐
│Teacher       │ ────────────────────────────────▶ │Gateway   │
│Dashboard     │                                    │          │
│              │ ◀──────────────────────────────── │          │
└──────────────┘    Classes + Students + Stats     └────┬─────┘
      │                                                  │
      │  GET /api/teachers/:id/tarl-groups              ▼
      └────────────────────────────────────────▶ ┌────────────┐
                                                  │Auth Service│
           TARL Groups + Students ◀──────────── │:8081       │
                                                  └──────┬─────┘
                                                         │
                                                         ▼
                                                  ┌──────────────┐
                                                  │PostgreSQL    │
                                                  │teachers      │
                                                  │level_teams   │
                                                  │tarl_groups   │
                                                  └──────────────┘
```

**Statut**: ✅ **Connecté à 100%**

---

### 4. Regroupement Intelligent (AI)
```
┌──────────────┐  POST /api/ai/learning-groups/create  ┌──────────┐
│Group         │ ────────────────────────────────────▶ │Gateway   │
│Management    │    { classId, subject, level }        │          │
│              │                                        └────┬─────┘
│              │                                             │
│              │                                             ▼
│              │                                      ┌────────────┐
│              │ ◀──────────────────────────────────│AI Service  │
│              │   3 Groups (Renforcement,          │:8083       │
└──────────────┘   Standard, Approfondissement)     │            │
                                                     └──────┬─────┘
                         K-Means Clustering                │
                         Algorithm Running                 │
                                                            ▼
                                                     ┌──────────────┐
                                                     │PostgreSQL    │
                                                     │learning_     │
                                                     │  groups      │
                                                     │group_students│
                                                     └──────────────┘
```

**Statut**: ✅ **Connecté à 100%**

---

### 5. Gestion des Classes et Équipes
```
┌──────────────┐  GET /api/classes              ┌──────────┐
│Classes       │ ─────────────────────────────▶ │Gateway   │
│Management    │                                 │          │
│              │  GET /api/teams                 └────┬─────┘
│              │ ─────────────────────────────▶      │
│              │                                      ▼
│              │  GET /api/classes/:id/teachers  ┌──────────┐
│              │ ──────────────────────────────▶ │Auth      │
│              │                                  │Service   │
│              │ ◀──────────────────────────────│:8081     │
└──────────────┘   Classes with Teams           └────┬─────┘
                                                      │
                                                      ▼
                                               ┌──────────────┐
                                               │PostgreSQL    │
                                               │classes       │
                                               │level_teams   │
                                               │teachers      │
                                               └──────────────┘
```

**Statut**: ✅ **Connecté à 100%**

---

## ❌ Services Déconnectés

### 1. Analytics Service (Non Implémenté)
```
┌──────────────┐  GET /api/analytics/student/:id  ┌──────────┐
│Analytics     │ ──────────────────────────────▶  │Gateway   │
│Dashboard     │                                   │          │
│              │                                   └────┬─────┘
│              │                                        │
│              │                                        ▼
│              │                                   ┌─────────┐
│              │                                   │Analytics│
│              │         ⚠️ SERVICE                │Service  │
│              │         DÉSACTIVÉ                 │:8085    │
│              │         DANS FRONTEND             │❌       │
└──────────────┘                                   └─────────┘
```

**Problème**: Backend vide, aucun contrôleur implémenté

---

### 2. Content Service (Non Implémenté)
```
┌──────────────┐  GET/POST/PUT/DELETE /api/content  ┌──────────┐
│Content       │ ─────────────────────────────────▶ │Gateway   │
│Management    │                                     │          │
│              │                                     └────┬─────┘
│              │                                          │
│              │                                          ▼
│              │                                     ┌─────────┐
│              │         ⚠️ BACKEND                  │Content  │
│              │         NON IMPLÉMENTÉ              │Service  │
│              │         (Classe vide)               │:8084    │
│              │                                     │❌       │
└──────────────┘                                     └─────────┘
```

**Problème**: Seule la classe Application existe, pas de contrôleurs

---

### 3. Placement Tests (Endpoints Incompatibles) ⚠️
```
┌──────────────┐  GET /api/placement-tests/subject/:subject
│Placement     │ ────────────────────────────────────────────▶
│Test Page     │                                              ⚠️
│              │  ❌ ENDPOINT N'EXISTE PAS BACKEND            MISMATCH
│              │                                              
│              │  Backend offre:                              
│              │  GET /api/tests/by-level/:level/by-subject/:subject ✅
└──────────────┘
```

**Problème**: Frontend utilise des URLs différentes du backend

---

## 🔧 Plan de Connexion

### Phase 1: Corrections Immédiates (1-2 jours)
```
┌────────────────────────────────────────────────────────┐
│ 1. Corriger placementTestService.js                    │
│    - Aligner endpoints avec backend                    │
│    - Supprimer logique de session                      │
│                                                         │
│ 2. Ajouter endpoint student dashboard backend          │
│    - GET /api/students/:studentId/dashboard            │
└────────────────────────────────────────────────────────┘
```

### Phase 2: Services Manquants (1-2 semaines)
```
┌────────────────────────────────────────────────────────┐
│ 1. Implémenter Analytics Service                       │
│    - Créer contrôleurs                                 │
│    - Services d'analyse                                │
│    - Connexion DB                                      │
│                                                         │
│ 2. Implémenter Content Service                         │
│    - CRUD complet                                      │
│    - Gestion ressources                                │
│    - Upload fichiers                                   │
└────────────────────────────────────────────────────────┘
```

### Phase 3: Features Avancées (2-4 semaines)
```
┌────────────────────────────────────────────────────────┐
│ 1. System Service                                      │
│    - Monitoring                                        │
│    - Logs                                              │
│    - Backups automatiques                              │
│                                                         │
│ 2. Optimisations                                       │
│    - Caching (Redis)                                   │
│    - Load balancing                                    │
│    - Monitoring avancé                                 │
└────────────────────────────────────────────────────────┘
```

---

## 📊 Matrice de Dépendances

```
┌──────────────┬──────┬────────┬─────┬────────┬──────────┬────────┐
│ Frontend     │ Auth │ Assess │ AI  │ Content│ Analytics│ System │
├──────────────┼──────┼────────┼─────┼────────┼──────────┼────────┤
│ Login        │  ✅  │   -    │  -  │   -    │    -     │   -    │
│ Dashboard    │  ✅  │   ✅   │  ✅ │   -    │    ❌    │   ❌   │
│ Tests        │  ✅  │   ✅   │  -  │   -    │    -     │   -    │
│ Groups       │  ✅  │   ✅   │  ✅ │   -    │    ❌    │   -    │
│ Classes      │  ✅  │   -    │  -  │   -    │    -     │   -    │
│ Content      │  ✅  │   -    │  -  │   ❌   │    -     │   -    │
│ Reports      │  ✅  │   ✅   │  ✅ │   -    │    ❌    │   ❌   │
└──────────────┴──────┴────────┴─────┴────────┴──────────┴────────┘
```

**Légende**:
- ✅ = Dépendance satisfaite
- ❌ = Dépendance manquante (bloque feature)
- ⚠️ = Dépendance partielle
- `-` = Pas de dépendance

---

## 🎯 Points d'Attention

### 1. **Gateway Configuration** ⚠️
Vérifier que le gateway route correctement:
```java
// Vérifier dans gateway-service/src/main/resources/application.properties
spring.cloud.gateway.routes[0].uri=http://auth-service:8081
spring.cloud.gateway.routes[1].uri=http://assessment-service:8082
spring.cloud.gateway.routes[2].uri=http://ai-service:8083
// ... etc
```

### 2. **CORS Configuration** ⚠️
S'assurer que tous les services autorisent le frontend:
```java
@CrossOrigin(origins = {"http://localhost:3000", "http://localhost:5173"})
```

### 3. **JWT Token Propagation** ✅
Vérifier que tous les services acceptent le même format JWT:
```
Authorization: Bearer <token>
```

### 4. **Base de Données Partagée** ⚠️
Certains services partagent la même DB:
- Auth Service → Tables: users, students, teachers, classes, teams
- Assessment Service → Tables: placement_tests, questions, results
- AI Service → Tables: learning_groups, learning_paths

**Attention**: Vérifier les migrations et éviter les conflits

---

## 📈 Métriques de Qualité

### Couverture Backend (%):
```
Auth Service:        ████████████████████ 100%
Assessment Service:  ████████████████████ 100%
AI Service:          ████████████████████ 100%
Teacher Features:    ████████████████████ 100%
Student Features:    ██████████████████░░  90%
Classes/Teams:       ████████████████████ 100%
Analytics:           ░░░░░░░░░░░░░░░░░░░░   0%
Content:             ░░░░░░░░░░░░░░░░░░░░   0%
System:              ░░░░░░░░░░░░░░░░░░░░   0%
                     ─────────────────────
TOTAL:               ████████████████░░░░  72%
```

### Endpoints Fonctionnels:
```
Total Endpoints Backend:  ~150
Total Endpoints Frontend: ~180
Correspondance Exacte:    ~108 (72%)
```

---

## 🚀 Prochaines Étapes Recommandées

1. ✅ **Corriger placementTestService.js** (Priorité 1)
2. ✅ **Tester tous les flux utilisateur** (Priorité 1)
3. ⚠️ **Implémenter Analytics Service** (Priorité 2)
4. ⚠️ **Implémenter Content Service** (Priorité 2)
5. ❌ **Créer System Service** (Priorité 3)
6. ❌ **Documentation API complète** (Priorité 3)
7. ❌ **Tests d'intégration E2E** (Priorité 3)

---

**Document créé le**: 14 Octobre 2025  
**Version**: 1.0

