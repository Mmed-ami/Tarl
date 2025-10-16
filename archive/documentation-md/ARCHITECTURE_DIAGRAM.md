# 📐 Diagramme d'Architecture - Plateforme TARL

## 🏗️ Architecture Microservices

```
┌─────────────────────────────────────────────────────────────────────┐
│                        GATEWAY SERVICE (Port 8080)                   │
│                     Routage et Load Balancing                        │
└────────────────────────────┬────────────────────────────────────────┘
                             │
           ┌─────────────────┴─────────────────┐
           │                                   │
           ▼                                   ▼
┌──────────────────────┐            ┌──────────────────────┐
│   FRONTEND (React)   │            │  MOBILE (React Native)│
│   Port 3000          │            │                       │
└──────────────────────┘            └──────────────────────┘

                    │
      ┌─────────────┼─────────────┬─────────────┬─────────────┐
      │             │             │             │             │
      ▼             ▼             ▼             ▼             ▼
┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐
│   AUTH   │  │ASSESSMENT│  │    AI    │  │ CONTENT  │  │ANALYTICS │
│ SERVICE  │  │ SERVICE  │  │ SERVICE  │  │ SERVICE  │  │ SERVICE  │
│Port 8081 │  │Port 8082 │  │Port 8083 │  │Port 8084 │  │Port 8085 │
└────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘
     │             │             │             │             │
     ▼             ▼             ▼             ▼             ▼
┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐
│tarl_users│  │tarl_     │  │tarl_ai   │  │tarl_     │  │tarl_     │
│   (DB)   │  │assessmnts│  │   (DB)   │  │content   │  │analytics │
│          │  │   (DB)   │  │          │  │   (DB)   │  │   (DB)   │
└──────────┘  └──────────┘  └──────────┘  └──────────┘  └──────────┘
```

---

## 🗄️ Architecture des Bases de Données

### 1. TARL_USERS (Auth Service)

```
┌─────────────────────────────────────────────────────────────┐
│                         USERS (Auth)                         │
│  ┌─────────────────────────────────────────────────────┐   │
│  │ id, email, password, role, is_active, last_login    │   │
│  └─────────────┬───────────────────────┬───────────────┘   │
│                │                       │                     │
│       ┌────────▼────────┐     ┌────────▼────────┐          │
│       │    STUDENTS     │     │    TEACHERS     │          │
│       │  user_id (FK)   │     │  user_id (FK)   │          │
│       │  first_name     │     │  first_name     │          │
│       │  last_name      │     │  last_name      │          │
│       │  class_level    │     │  subject        │          │
│       │  school         │     │  school         │          │
│       └────────┬────────┘     └────────┬────────┘          │
│                │                       │                     │
│                │       CLASSES         │                     │
│                │    ┌──────────┐       │                     │
│                └────│id, level,│───────┘                     │
│                     │section   │                             │
│                     └────┬─────┘                             │
│                          │                                   │
│                  ┌───────▼──────────┐                        │
│                  │  TARL_GROUPS     │                        │
│                  │  ┌──────────┐    │                        │
│                  │  │ id       │    │                        │
│                  │  │ teacher  │    │                        │
│                  │  │ subject  │    │                        │
│                  │  │ level    │    │                        │
│                  │  └────┬─────┘    │                        │
│                  │       │          │                        │
│                  │  ┌────▼─────────────┐                     │
│                  │  │ TARL_GROUP_      │                     │
│                  │  │ STUDENTS         │                     │
│                  │  │ group_id (FK)    │                     │
│                  │  │ student_id (FK)  │                     │
│                  │  │ progress_%       │                     │
│                  │  └──────────────────┘                     │
│                  └─────────────────────┘                     │
└─────────────────────────────────────────────────────────────┘
```

### 2. TARL_ASSESSMENTS (Assessment Service)

```
┌────────────────────────────────────────────────────────────────┐
│                    TARL_ASSESSMENTS                             │
│  ┌────────────────────────────────────────────────────────┐    │
│  │ assessment_id, level, subject, objectives (JSONB)      │    │
│  └────────┬──────────────────────────────┬────────────────┘    │
│           │                              │                      │
│  ┌────────▼──────────┐        ┌──────────▼──────────┐         │
│  │ TARL_OBJECTIVES   │        │  TARL_QUESTIONS     │         │
│  │ objective_id      │        │  question_id        │         │
│  │ objective_text    │        │  question_text      │         │
│  │ competence_level  │        │  correct_answer     │         │
│  └───────────────────┘        └──────────┬──────────┘         │
│                                           │                     │
│                              ┌────────────▼─────────────────┐  │
│                              │     TARL_SESSIONS            │  │
│                              │  session_id                  │  │
│                              │  student_id ────────┐        │  │
│                              │  assessment_id      │        │  │
│                              │  total_score        │        │  │
│                              │  status             │        │  │
│                              └────────┬────────────┘        │  │
│                                       │            │        │  │
│                        ┌──────────────▼─┐    ┌─────▼──────────┐│
│                        │  TARL_RESULTS  │    │ STUDENT_       ││
│                        │  result_id     │    │ RESPONSES      ││
│                        │  is_mastered   │    │ response_id    ││
│                        └────────────────┘    │ student_answer ││
│                                              │ is_correct     ││
│                                              └────────────────┘│
│                                                                 │
│                        ┌──────────────────────────────┐        │
│                        │  TARL_STUDENT_LEVELS         │        │
│                        │  student_id (ref externe)    │        │
│                        │  subject                     │        │
│                        │  validated_level             │        │
│                        │  is_current                  │        │
│                        └──────────────────────────────┘        │
│                                                                 │
│  ┌───────────────────── PLACEMENT TESTS ──────────────────┐   │
│  │  placement_tests → placement_test_domains →            │   │
│  │  placement_test_objectives → placement_test_questions  │   │
│  │  placement_test_sessions → placement_test_results      │   │
│  └────────────────────────────────────────────────────────┘   │
└────────────────────────────────────────────────────────────────┘
```

### 3. TARL_AI (AI Service)

```
┌─────────────────────────────────────────────────────────┐
│                     LEARNING_PATHS                       │
│  ┌─────────────────────────────────────────────────┐    │
│  │ id                                              │    │
│  │ user_id (ref externe vers users)               │    │
│  │ student_id (ref externe vers students)         │    │
│  │ subject                                         │    │
│  │ current_level                                   │    │
│  │ target_level                                    │    │
│  │ progress_percentage                             │    │
│  │ status (ACTIVE, COMPLETED, PAUSED)             │    │
│  └────────────────┬────────────────────────────────┘    │
│                   │                                      │
│          ┌────────▼──────────────────────────┐          │
│          │        PATH_STEPS                 │          │
│          │  ┌──────────────────────────┐     │          │
│          │  │ id                       │     │          │
│          │  │ learning_path_id (FK)    │     │          │
│          │  │ step_order               │     │          │
│          │  │ step_type (lesson/       │     │          │
│          │  │   exercise/assessment)   │     │          │
│          │  │ content_id (ref externe) │     │          │
│          │  │ title                    │     │          │
│          │  │ status                   │     │          │
│          │  │ score                    │     │          │
│          │  └──────────────────────────┘     │          │
│          └───────────────────────────────────┘          │
└─────────────────────────────────────────────────────────┘
```

---

## 🔄 Flux de Données

### Flux 1: Authentification

```
┌─────────┐         ┌─────────┐         ┌──────────────┐
│ Client  │────1───→│ Gateway │────2───→│ Auth Service │
└─────────┘         └─────────┘         └──────┬───────┘
     ▲                                          │
     │                                          3
     │                                          ▼
     │                                    ┌──────────┐
     └─────────────────5──────────────────│tarl_users│
              JWT Token                   │    DB    │
                                          └──────────┘

1. Login Request (email, password)
2. Route to Auth Service
3. Query DB: users, students/teachers
4. Generate JWT Token
5. Return JWT to client
```

### Flux 2: Passer un test TARL

```
┌─────────┐         ┌──────────────┐         ┌────────────┐
│ Student │────1───→│  Assessment  │────2───→│tarl_       │
│         │         │   Service    │         │assessments │
└─────────┘         └──────┬───────┘         └────────────┘
     ▲                     │
     │                     3 (Save results)
     │                     ▼
     │              ┌──────────────┐
     │              │tarl_sessions │
     │              │tarl_results  │
     │              └──────┬───────┘
     │                     │
     │                     4 (Update level)
     │                     ▼
     │              ┌──────────────────┐
     └─────5────────│tarl_student_     │
        Results     │    levels        │
                    └──────────────────┘

1. Start test session
2. Load questions from DB
3. Save answers & calculate score
4. Update validated level
5. Return results to student
```

### Flux 3: Formation des groupes TARL

```
┌──────────┐      ┌─────────────┐      ┌──────────┐
│ Teacher  │──1──→│Auth Service │──2──→│tarl_users│
└──────────┘      └─────────────┘      └────┬─────┘
     ▲                                       │
     │                                       3 (Get students
     │                                          with levels)
     │                                       ▼
     │            ┌───────────────────┐  ┌────────────────┐
     │            │Assessment Service │←─│tarl_student_   │
     │            └────────┬──────────┘  │    levels      │
     │                     │              └────────────────┘
     │                     4 (Group by level)
     │                     ▼
     │            ┌─────────────────┐
     └─────5──────│  tarl_groups    │
    Display       │  tarl_group_    │
    groups        │   students      │
                  └─────────────────┘

1. Request student list
2. Get students from class
3. Fetch student levels
4. Create/assign groups
5. Display grouped students
```

### Flux 4: Parcours d'apprentissage personnalisé

```
┌──────────┐      ┌────────────┐      ┌─────────────┐
│ Student  │──1──→│ AI Service │──2──→│learning_    │
└──────────┘      └─────┬──────┘      │  paths      │
     ▲                  │              └─────────────┘
     │                  │
     │                  3 (Analyze level)
     │                  ▼
     │         ┌─────────────────┐
     │         │Assessment Service│
     │         └────────┬─────────┘
     │                  │
     │                  4 (Get current level)
     │                  ▼
     │         ┌──────────────────┐
     │         │tarl_student_     │
     │         │    levels        │
     │         └────────┬─────────┘
     │                  │
     │                  5 (Generate path steps)
     │                  ▼
     │         ┌──────────────────┐
     └────6────│   path_steps     │
  Personalized │ (lessons, exos,  │
     path      │  assessments)    │
               └──────────────────┘

1. Request learning path
2. Check existing path
3. Analyze student level
4. Get validated levels
5. Generate personalized steps
6. Return personalized path
```

---

## 🔐 Sécurité et Authentification

```
┌───────────────────────────────────────────────────────────┐
│                    JWT Authentication Flow                 │
└───────────────────────────────────────────────────────────┘

     ┌────────┐                                  ┌────────┐
     │ Client │                                  │  Auth  │
     │        │                                  │Service │
     └───┬────┘                                  └────┬───┘
         │                                            │
         │  POST /login (email, password)             │
         │───────────────────────────────────────────→│
         │                                            │
         │                                  ┌─────────▼────────┐
         │                                  │ Verify password  │
         │                                  │ (PlainText 🔴)   │
         │                                  └─────────┬────────┘
         │                                            │
         │            JWT Token                       │
         │←───────────────────────────────────────────│
         │    { userId, role, exp: 15min }            │
         │    Refresh Token (7 days)                  │
         │                                            │
         │                                            │
         │  GET /students (Authorization: Bearer JWT) │
         │───────────────────────────────────────────→│
         │                                            │
         │                                  ┌─────────▼────────┐
         │                                  │  Verify JWT      │
         │                                  │  Check exp       │
         │                                  └─────────┬────────┘
         │                                            │
         │              Student Data                  │
         │←───────────────────────────────────────────│
         │                                            │

⚠️ PROBLÈME DE SÉCURITÉ DÉTECTÉ:
- Les mots de passe sont en TEXTE CLAIR (PlainTextPasswordEncoder)
- Format: nom2025! (ex: alami2025!)
- URGENT: Migrer vers BCryptPasswordEncoder
```

---

## 📊 Relations Inter-Services

```
┌─────────────────────────────────────────────────────────────┐
│          Relations logiques (pas de FK physiques)           │
└─────────────────────────────────────────────────────────────┘

AUTH SERVICE          ASSESSMENT SERVICE         AI SERVICE
(tarl_users)         (tarl_assessments)         (tarl_ai)
┌───────────┐        ┌────────────────┐        ┌──────────────┐
│  students │        │ tarl_sessions  │        │learning_paths│
│  ┌─────┐  │        │  ┌──────────┐  │        │ ┌──────────┐ │
│  │ id  │──┼────────┼─→│student_id│  │        │ │student_id│ │
│  └─────┘  │        │  └──────────┘  │        │ └────┬─────┘ │
└───────────┘        │                │        └──────┼───────┘
                     │ tarl_student_  │               │
                     │    levels      │               │
                     │  ┌──────────┐  │               │
                     │  │student_id│←─┼───────────────┘
                     │  └──────────┘  │    (référence logique)
                     └────────────────┘

⚠️ ATTENTION:
- Pas de contraintes FK au niveau DB
- Validation côté application nécessaire
- Risque de données orphelines
```

---

## 📈 Scalabilité

```
┌──────────────────────────────────────────────────────────┐
│              Load Balancing & Scaling Strategy            │
└──────────────────────────────────────────────────────────┘

                        ┌─────────────┐
                        │   Nginx     │
                        │Load Balancer│
                        └──────┬──────┘
                               │
        ┌──────────────────────┼──────────────────────┐
        │                      │                      │
   ┌────▼─────┐          ┌─────▼────┐          ┌─────▼────┐
   │ Gateway  │          │ Gateway  │          │ Gateway  │
   │Instance 1│          │Instance 2│          │Instance 3│
   └────┬─────┘          └────┬─────┘          └────┬─────┘
        │                     │                     │
        └──────────────┬──────┴──────┬──────────────┘
                       │             │
              ┌────────▼────┐   ┌────▼────────┐
              │Auth Service │   │Assessment   │
              │  (Stateless)│   │  Service    │
              └─────────────┘   └─────────────┘
                     │                 │
              ┌──────▼────────┐ ┌──────▼────────┐
              │  PostgreSQL   │ │  PostgreSQL   │
              │  (Master)     │ │  (Master)     │
              └───────┬───────┘ └───────┬───────┘
                      │                 │
              ┌───────▼───────┐ ┌───────▼───────┐
              │  PostgreSQL   │ │  PostgreSQL   │
              │  (Replica)    │ │  (Replica)    │
              └───────────────┘ └───────────────┘

STRATÉGIE:
✅ Services stateless (scale horizontal facile)
✅ DB avec réplication master-slave
✅ Load balancer pour distribution
⚠️  Besoin de cache (Redis) pour sessions
⚠️  Besoin de message queue pour sync inter-services
```

---

## 🔧 Technologies Utilisées

| Composant | Technologie | Version |
|-----------|-------------|---------|
| **Backend** | Spring Boot | 3.x |
| **Base de données** | PostgreSQL | 15+ |
| **ORM** | Hibernate/JPA | - |
| **API Gateway** | Spring Cloud Gateway | - |
| **Auth** | JWT | - |
| **Frontend** | React | 18+ |
| **Mobile** | React Native | - |

---

## 📝 Notes Importantes

### ⚠️ Problèmes Critiques Identifiés:

1. **Sécurité**: Mots de passe en texte clair
2. **Incohérence**: Plusieurs schémas DB différents
3. **Redondance**: Tables dupliquées dans assessment-service
4. **Configuration**: Stratégies Hibernate incohérentes
5. **Architecture**: Pas de contraintes FK inter-services
6. **Développement**: Content et Analytics services incomplets

### ✅ Points Forts:

1. Architecture microservices bien séparée
2. Utilisation de PostgreSQL (robuste)
3. JWT pour authentification
4. Structure modulaire et extensible
5. Support multilingue (FR/AR)
6. Système TARL bien défini

---

## 🚀 Prochaines Étapes Recommandées:

1. **URGENT**: Migrer les mots de passe vers BCrypt
2. Consolider les schémas de base de données
3. Implémenter Flyway/Liquibase pour migrations
4. Ajouter Redis pour cache et sessions
5. Implémenter RabbitMQ/Kafka pour messaging
6. Compléter Content et Analytics services
7. Ajouter monitoring (Prometheus/Grafana)
8. Implémenter CI/CD pipeline
9. Ajouter tests d'intégration
10. Documenter les APIs (Swagger/OpenAPI)

