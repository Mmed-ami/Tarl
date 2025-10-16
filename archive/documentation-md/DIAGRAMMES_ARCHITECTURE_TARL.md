# 📐 DIAGRAMMES D'ARCHITECTURE - PLATEFORME TARL

## Vue Visuelle Complète du Système

---

## TABLE DES MATIÈRES

1. [Architecture Globale](#1-architecture-globale)
2. [Flux de Données](#2-flux-de-données)
3. [Architecture Microservices](#3-architecture-microservices)
4. [Modèle de Données](#4-modèle-de-données)
5. [Flux d'Authentification](#5-flux-dauthentification)
6. [Système de Tests](#6-système-de-tests)
7. [Intelligence Artificielle](#7-intelligence-artificielle)
8. [Déploiement](#8-déploiement)

---

## 1. ARCHITECTURE GLOBALE

### 1.1 Vue d'Ensemble Système

```
┌─────────────────────────────────────────────────────────────────────┐
│                      UTILISATEURS FINAUX                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐          │
│  │  Élève   │  │Enseignant│  │Directeur │  │  Admin   │          │
│  │  (600+)  │  │   (18)   │  │  (N)     │  │   (1)    │          │
│  └─────┬────┘  └─────┬────┘  └─────┬────┘  └─────┬────┘          │
│        │             │             │             │                 │
│        └─────────────┴─────────────┴─────────────┘                 │
│                           │                                         │
│                    HTTPS/REST API                                   │
└───────────────────────────┼─────────────────────────────────────────┘
                            │
┌───────────────────────────▼─────────────────────────────────────────┐
│                    COUCHE PRÉSENTATION                              │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │              APPLICATION REACT (Port 3001)                  │   │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │   │
│  │  │Pages Pub │  │ Pages    │  │ Pages    │  │ Pages    │   │   │
│  │  │          │  │ Élèves   │  │ Profs    │  │ Admin    │   │   │
│  │  └──────────┘  └──────────┘  └──────────┘  └──────────┘   │   │
│  │                                                             │   │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐                 │   │
│  │  │ Contexts │  │ Services │  │Components│                 │   │
│  │  │(Auth,    │  │ (API     │  │ (UI)     │                 │   │
│  │  │ Lang)    │  │  Calls)  │  │          │                 │   │
│  │  └──────────┘  └──────────┘  └──────────┘                 │   │
│  └────────────────────────────────────────────────────────────┘   │
└───────────────────────────┼─────────────────────────────────────────┘
                            │
                     JSON via HTTPS
                            │
┌───────────────────────────▼─────────────────────────────────────────┐
│                    COUCHE APPLICATION (Backend)                      │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │              API GATEWAY (Port 8080)                        │   │
│  │          Spring Cloud Gateway - Point d'Entrée             │   │
│  │                                                             │   │
│  │  • Routage intelligent                                      │   │
│  │  • Authentification JWT                                     │   │
│  │  • Load Balancing                                           │   │
│  │  • Rate Limiting                                            │   │
│  └───┬─────────┬─────────┬─────────┬─────────┬─────────────┬──┘   │
│      │         │         │         │         │             │      │
│  ┌───▼───┐ ┌──▼───┐ ┌───▼───┐ ┌──▼───┐ ┌───▼───┐ ┌──────▼─────┐ │
│  │ Auth  │ │Assess│ │  AI   │ │Content│ │Analyt │ │   Future   │ │
│  │  Svc  │ │ Svc  │ │  Svc  │ │  Svc  │ │  Svc  │ │  Services  │ │
│  │(8081) │ │(8082)│ │(8083) │ │(8084) │ │(8085) │ │            │ │
│  └───┬───┘ └──┬───┘ └───┬───┘ └──┬───┘ └───┬───┘ └────────────┘ │
│      │        │         │        │         │                     │
└──────┼────────┼─────────┼────────┼─────────┼─────────────────────┘
       │        │         │        │         │
       └────────┴─────────┴────────┴─────────┘
                        │
┌───────────────────────▼─────────────────────────────────────────────┐
│                    COUCHE DONNÉES                                   │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │           POSTGRESQL 15 (Port 5433 → 5432)                  │   │
│  │                                                             │   │
│  │  ┌─────────────┐  ┌──────────────┐  ┌──────────────┐      │   │
│  │  │tarl_users   │  │tarl_assess   │  │  tarl_ai     │      │   │
│  │  │             │  │ments         │  │              │      │   │
│  │  │• users      │  │• placement_  │  │• learning_   │      │   │
│  │  │• students   │  │  tests (8)   │  │  paths       │      │   │
│  │  │• teachers   │  │• h5p_tests   │  │• recommenda  │      │   │
│  │  │• classes    │  │  (2)         │  │  tions       │      │   │
│  │  └─────────────┘  └──────────────┘  └──────────────┘      │   │
│  │                                                             │   │
│  │  ┌─────────────┐  ┌──────────────┐                         │   │
│  │  │tarl_content │  │tarl_analytics│                         │   │
│  │  │             │  │              │                         │   │
│  │  │• content    │  │• progress    │                         │   │
│  │  │• resources  │  │• stats       │                         │   │
│  │  └─────────────┘  └──────────────┘                         │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │                VOLUMES PERSISTANTS                          │   │
│  │  postgres_data: /var/lib/postgresql/data                   │   │
│  └────────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
```

### 1.2 Stack Technologique par Couche

```
┌─────────────────────────────────────────────────────────────┐
│                  PRÉSENTATION (Frontend)                    │
├─────────────────────────────────────────────────────────────┤
│  React 19.1.1           │  Framework UI principal          │
│  Vite 7.1.0             │  Build tool rapide               │
│  React Router 7.8.0     │  Routing SPA                     │
│  Tailwind CSS 3.4.4     │  Styling utility-first           │
│  Axios 1.6.0            │  HTTP Client                     │
│  Chart.js 4.5.0         │  Graphiques                      │
│  Framer Motion 12.23.12 │  Animations                      │
│  Vitest 3.2.4           │  Testing framework               │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│                  APPLICATION (Backend)                      │
├─────────────────────────────────────────────────────────────┤
│  Spring Boot 3.1.0      │  Framework Java                  │
│  Java 17                │  Langage                         │
│  Spring Cloud 2022.0.3  │  Microservices                   │
│  Spring Security 6.x    │  Sécurité                        │
│  Spring Data JPA 3.x    │  ORM                             │
│  JWT (JJWT)             │  Authentication tokens           │
│  Maven                  │  Build tool                      │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│                  DONNÉES (Database)                         │
├─────────────────────────────────────────────────────────────┤
│  PostgreSQL 15          │  SGBD relationnel                │
│  HikariCP               │  Connection pool                 │
│  Flyway/Liquibase       │  Migrations (prévu)              │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│                  INFRASTRUCTURE                             │
├─────────────────────────────────────────────────────────────┤
│  Docker                 │  Conteneurisation                │
│  Docker Compose         │  Orchestration                   │
│  Nginx                  │  Reverse Proxy (prévu)           │
└─────────────────────────────────────────────────────────────┘
```

---

## 2. FLUX DE DONNÉES

### 2.1 Flux Authentification Utilisateur

```
┌─────────┐                                                    ┌─────────┐
│ Client  │                                                    │ Server  │
│(Browser)│                                                    │(Backend)│
└────┬────┘                                                    └────┬────┘
     │                                                              │
     │ 1. POST /api/auth/login                                     │
     │    { email, password }                                      │
     ├────────────────────────────────────────────────────────────▶│
     │                                                              │
     │                           2. Vérification credentials        │
     │                              dans tarl_users DB              │
     │                                                     ┌────────▼────────┐
     │                                                     │  PostgreSQL     │
     │                                                     │  SELECT * FROM  │
     │                                                     │  users WHERE... │
     │                                                     └────────┬────────┘
     │                                                              │
     │                           3. Si OK: Génération JWT           │
     │                              Access Token (15 min)           │
     │                              Refresh Token (7 jours)         │
     │                                                              │
     │ 4. Réponse avec tokens                                      │
     │    { token, refreshToken, user: {...} }                     │
     │◀────────────────────────────────────────────────────────────┤
     │                                                              │
     │ 5. Stockage tokens (localStorage)                           │
     │                                                              │
     │ 6. Requête avec token                                       │
     │    Header: Authorization: Bearer {token}                    │
     ├────────────────────────────────────────────────────────────▶│
     │                                                              │
     │                           7. Validation JWT                  │
     │                              Extraction email, role          │
     │                              Vérification signature          │
     │                                                              │
     │ 8. Réponse avec données protégées                           │
     │◀────────────────────────────────────────────────────────────┤
     │                                                              │
     │ 9. Si token expiré: POST /api/auth/refresh                  │
     │    { refreshToken }                                          │
     ├────────────────────────────────────────────────────────────▶│
     │                                                              │
     │ 10. Nouveau access_token                                    │
     │◀────────────────────────────────────────────────────────────┤
     │                                                              │
```

### 2.2 Flux Passage de Test

```
┌────────┐        ┌─────────┐        ┌──────────┐        ┌──────┐
│ Élève  │        │Frontend │        │ Backend  │        │  DB  │
└───┬────┘        └────┬────┘        └────┬─────┘        └──┬───┘
    │                  │                   │                 │
    │ 1. Clic "Passer test"                │                 │
    ├─────────────────▶│                   │                 │
    │                  │                   │                 │
    │                  │ 2. GET /api/tests/{id}/start        │
    │                  ├──────────────────▶│                 │
    │                  │                   │                 │
    │                  │                   │ 3. Créer session│
    │                  │                   ├────────────────▶│
    │                  │                   │                 │
    │                  │                   │ 4. Session créée│
    │                  │                   │◀────────────────┤
    │                  │                   │                 │
    │                  │ 5. Questions      │                 │
    │                  │◀──────────────────┤                 │
    │                  │                   │                 │
    │ 6. Affichage questions                │                 │
    │◀─────────────────┤                   │                 │
    │                  │                   │                 │
    │ 7. Réponses      │                   │                 │
    ├─────────────────▶│                   │                 │
    │                  │                   │                 │
    │                  │ 8. POST /api/tests/sessions/{id}/submit
    │                  │    { answers: [...] }               │
    │                  ├──────────────────▶│                 │
    │                  │                   │                 │
    │                  │                   │ 9. Calcul score │
    │                  │                   │    Correction   │
    │                  │                   │    IA feedback  │
    │                  │                   │                 │
    │                  │                   │10. Sauvegarde   │
    │                  │                   │   résultats     │
    │                  │                   ├────────────────▶│
    │                  │                   │                 │
    │                  │11. Résultats +    │                 │
    │                  │    feedback IA    │                 │
    │                  │◀──────────────────┤                 │
    │                  │                   │                 │
    │12. Affichage résultats                │                 │
    │◀─────────────────┤                   │                 │
    │                  │                   │                 │
```

### 2.3 Flux Formation Groupes TARL (IA)

```
┌───────────┐      ┌─────────┐      ┌─────────┐      ┌────────┐      ┌────┐
│Enseignant │      │Frontend │      │ Backend │      │AI Svc  │      │ DB │
└─────┬─────┘      └────┬────┘      └────┬────┘      └───┬────┘      └─┬──┘
      │                 │                 │               │             │
      │ 1. Clic "Analyser classe"         │               │             │
      ├────────────────▶│                 │               │             │
      │                 │                 │               │             │
      │                 │ 2. POST /api/tarl/analyze       │             │
      │                 │    {classId}    │               │             │
      │                 ├────────────────▶│               │             │
      │                 │                 │               │             │
      │                 │                 │ 3. GET élèves │             │
      │                 │                 │    + résultats│             │
      │                 │                 ├──────────────────────────▶│
      │                 │                 │               │             │
      │                 │                 │ 4. Données    │             │
      │                 │                 │◀──────────────────────────┤
      │                 │                 │               │             │
      │                 │                 │ 5. Appel AI   │             │
      │                 │                 │   clustering  │             │
      │                 │                 ├──────────────▶│             │
      │                 │                 │               │             │
      │                 │                 │               │ 6. Extract  │
      │                 │                 │               │   features  │
      │                 │                 │               │   (10 dims) │
      │                 │                 │               │             │
      │                 │                 │               │ 7. K-Means  │
      │                 │                 │               │   (k=4)     │
      │                 │                 │               │             │
      │                 │                 │               │ 8. DBSCAN   │
      │                 │                 │               │   refinement│
      │                 │                 │               │             │
      │                 │                 │               │ 9. Validate │
      │                 │                 │               │   Silhouette│
      │                 │                 │               │             │
      │                 │                 │10. Groupes    │             │
      │                 │                 │   + profils   │             │
      │                 │                 │◀──────────────┤             │
      │                 │                 │               │             │
      │                 │                 │11. Sauvegarde │             │
      │                 │                 │    groupes    │             │
      │                 │                 ├──────────────────────────▶│
      │                 │                 │               │             │
      │                 │12. Groupes TARL │               │             │
      │                 │    créés        │               │             │
      │                 │◀────────────────┤               │             │
      │                 │                 │               │             │
      │13. Affichage 4 groupes            │               │             │
      │◀────────────────┤                 │               │             │
      │                 │                 │               │             │
```

---

## 3. ARCHITECTURE MICROSERVICES

### 3.1 Détail des Services

```
┌─────────────────────────────────────────────────────────────────────┐
│                       API GATEWAY (Port 8080)                       │
│                     Spring Cloud Gateway                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  Routes:                                                            │
│  ├─ /api/auth/**         → auth-service:8081                       │
│  ├─ /api/users/**        → auth-service:8081                       │
│  ├─ /api/tests/**        → assessment-service:8082                 │
│  ├─ /api/assessments/**  → assessment-service:8082                 │
│  ├─ /api/tarl/**         → ai-service:8083                         │
│  ├─ /api/ai/**           → ai-service:8083                         │
│  ├─ /api/content/**      → content-service:8084                    │
│  ├─ /api/analytics/**    → analytics-service:8085                  │
│  └─ /api/health          → all services                            │
│                                                                     │
│  Filtres:                                                           │
│  ├─ JwtAuthenticationFilter (validation token)                     │
│  ├─ CorsFilter (gestion CORS)                                      │
│  ├─ RateLimitFilter (limite requêtes)                              │
│  └─ LoggingFilter (logs requêtes)                                  │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                   AUTH SERVICE (Port 8081)                          │
│                 Service d'Authentification                          │
├─────────────────────────────────────────────────────────────────────┤
│  Database: tarl_users                                               │
│                                                                     │
│  Endpoints:                                                         │
│  ├─ POST   /api/auth/login              Connexion                  │
│  ├─ POST   /api/auth/register           Inscription                │
│  ├─ POST   /api/auth/logout             Déconnexion                │
│  ├─ POST   /api/auth/refresh            Refresh token              │
│  ├─ GET    /api/auth/verify             Vérifier token             │
│  ├─ GET    /api/users/profile           Profil user                │
│  ├─ PUT    /api/users/profile           Modifier profil            │
│  ├─ GET    /api/users                   Liste users (admin)        │
│  └─ GET    /api/students/by-class/{id}  Élèves par classe          │
│                                                                     │
│  Composants:                                                        │
│  ├─ JwtTokenUtil          Génération/validation JWT                │
│  ├─ AuthController        Endpoints auth                           │
│  ├─ UserController        Gestion users                            │
│  ├─ UserService           Logique métier                           │
│  └─ Repositories          Accès données (JPA)                      │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                ASSESSMENT SERVICE (Port 8082)                       │
│                 Service d'Évaluation                                │
├─────────────────────────────────────────────────────────────────────┤
│  Database: tarl_assessments                                         │
│                                                                     │
│  Endpoints:                                                         │
│  ├─ POST   /api/tests                     Créer test               │
│  ├─ GET    /api/tests/{id}                Détails test             │
│  ├─ GET    /api/tests/class/{id}          Tests classe             │
│  ├─ POST   /api/tests/{id}/start          Démarrer session         │
│  ├─ POST   /api/tests/sessions/{id}/submit Soumettre réponses      │
│  ├─ GET    /api/tests/sessions/{id}/results Résultats              │
│  ├─ GET    /api/placement-tests/student/{id} Tests placement       │
│  └─ POST   /api/placement-tests/{id}/analyze Analyser résultats    │
│                                                                     │
│  Tables (10):                                                       │
│  ├─ Placement Tests (8 tables)                                     │
│  │  ├─ placement_tests                                             │
│  │  ├─ placement_test_domains                                      │
│  │  ├─ placement_test_objectives                                   │
│  │  ├─ placement_test_questions                                    │
│  │  ├─ placement_test_sessions                                     │
│  │  ├─ placement_test_results                                      │
│  │  ├─ placement_test_domain_scores                                │
│  │  └─ student_placement_levels                                    │
│  └─ H5P Tests (2 tables)                                           │
│     ├─ teacher_h5p_tests                                           │
│     └─ h5p_test_results                                            │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                    AI SERVICE (Port 8083)                           │
│              Service Intelligence Artificielle                      │
├─────────────────────────────────────────────────────────────────────┤
│  Database: tarl_ai                                                  │
│                                                                     │
│  Endpoints:                                                         │
│  ├─ POST   /api/ai/cluster              Clustering élèves          │
│  ├─ POST   /api/ai/recommend            Recommandations            │
│  ├─ POST   /api/ai/predict              Prédiction progression     │
│  ├─ POST   /api/ai/feedback             Génération feedback        │
│  └─ GET    /api/learning-paths/{id}     Parcours apprentissage     │
│                                                                     │
│  Algorithmes (prévu):                                               │
│  ├─ K-Means + DBSCAN        Formation groupes TARL                 │
│  ├─ Collaborative Filtering  Recommandation contenu                │
│  ├─ Random Forest           Prédiction progression                 │
│  └─ NLP Templates           Génération feedbacks                   │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                 CONTENT SERVICE (Port 8084)                         │
│                Service de Contenu Pédagogique                       │
├─────────────────────────────────────────────────────────────────────┤
│  Database: tarl_content                                             │
│                                                                     │
│  Endpoints:                                                         │
│  ├─ POST   /api/content                 Créer contenu              │
│  ├─ GET    /api/content/{id}            Détails contenu            │
│  ├─ GET    /api/content/search          Rechercher                 │
│  ├─ GET    /api/content/by-level/{level} Par niveau               │
│  ├─ GET    /api/content/by-axis/{axis}  Par axe                   │
│  └─ PUT    /api/content/{id}            Modifier contenu           │
│                                                                     │
│  Types de contenu:                                                  │
│  ├─ Cours (théorie)                                                │
│  ├─ Exercices (pratique)                                           │
│  ├─ Vidéos (explications)                                          │
│  └─ Jeux éducatifs                                                 │
└─────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                ANALYTICS SERVICE (Port 8085)                        │
│                  Service d'Analytiques                              │
├─────────────────────────────────────────────────────────────────────┤
│  Database: tarl_analytics                                           │
│                                                                     │
│  Endpoints:                                                         │
│  ├─ GET    /api/analytics/student/{id}       Stats élève           │
│  ├─ GET    /api/analytics/class/{id}         Stats classe          │
│  ├─ GET    /api/analytics/school/{id}        Stats école           │
│  ├─ GET    /api/analytics/dashboard          Dashboard global      │
│  ├─ GET    /api/analytics/progression/{id}   Progression           │
│  └─ POST   /api/analytics/export             Export données        │
│                                                                     │
│  Métriques:                                                         │
│  ├─ Progression individuelle/collective                            │
│  ├─ Taux de réussite par axe                                       │
│  ├─ Temps passé sur plateforme                                     │
│  └─ Taux de complétion                                             │
└─────────────────────────────────────────────────────────────────────┘
```

### 3.2 Communication Inter-Services

```
┌─────────────────────────────────────────────────────────────┐
│               COMMUNICATION SYNCHRONE (REST)                 │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Gateway ──HTTP──▶ Auth Service                            │
│         ──HTTP──▶ Assessment Service                       │
│         ──HTTP──▶ AI Service                               │
│         ──HTTP──▶ Content Service                          │
│         ──HTTP──▶ Analytics Service                        │
│                                                             │
│  Assessment ──HTTP──▶ AI Service                           │
│             (pour analyse résultats)                        │
│                                                             │
│  AI Service ──HTTP──▶ Content Service                      │
│             (pour recommandations)                          │
│                                                             │
│  Analytics  ──HTTP──▶ Assessment Service                   │
│             (pour récupérer données)                        │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│            COMMUNICATION ASYNCHRONE (Future)                │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  Message Queue (RabbitMQ/Kafka):                           │
│  ├─ test.completed → AI Service (clustering)               │
│  ├─ student.registered → Analytics (tracking)              │
│  ├─ group.created → Content Service (recommandations)      │
│  └─ progress.updated → Notification Service (alertes)      │
└─────────────────────────────────────────────────────────────┘
```

---

## 4. MODÈLE DE DONNÉES

### 4.1 Schéma Relationnel Simplifié

```
┌─────────────────────────────────────────────────────────────────────┐
│                      DATABASE: tarl_users                           │
└─────────────────────────────────────────────────────────────────────┘

                    ┌────────────────┐
                    │     users      │
                    ├────────────────┤
                    │ id (PK)        │
                    │ email          │
                    │ password       │
                    │ first_name     │
                    │ last_name      │
                    │ role           │
                    │ created_at     │
                    └────────┬───────┘
                             │
                    ┌────────┴─────────────────┐
                    │                          │
            ┌───────▼───────┐          ┌──────▼────────┐
            │   students    │          │   teachers    │
            ├───────────────┤          ├───────────────┤
            │ user_id (FK)  │          │ user_id (FK)  │
            │ class_id (FK) │          │ grade_level   │
            │ tarl_level    │          │ specialization│
            │ birth_date    │          └───────┬───────┘
            └───────┬───────┘                  │
                    │                          │
                    │              ┌───────────▼───────┐
                    │              │     classes       │
                    │              ├───────────────────┤
                    │              │ id (PK)           │
                    └──────────────┤ name              │
                                   │ grade_level       │
                                   │ teacher_id (FK)   │
                                   │ school_id (FK)    │
                                   └───────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                   DATABASE: tarl_assessments                        │
└─────────────────────────────────────────────────────────────────────┘

        ┌──────────────────┐
        │ placement_tests  │
        ├──────────────────┤
        │ id (PK)          │
        │ name             │
        │ grade_level      │
        │ status           │
        └────────┬─────────┘
                 │
    ┌────────────┴────────────────┐
    │                             │
┌───▼──────────────┐    ┌─────────▼──────────┐
│placement_test_   │    │placement_test_     │
│  questions       │    │  sessions          │
├──────────────────┤    ├────────────────────┤
│ id (PK)          │    │ id (PK)            │
│ test_id (FK)     │    │ test_id (FK)       │
│ domain_id (FK)   │    │ student_id (FK)    │
│ question_text    │    │ start_time         │
│ difficulty       │    │ end_time           │
│ correct_answer   │    │ status             │
└──────────────────┘    └────────┬───────────┘
                                 │
                        ┌────────▼───────────────┐
                        │placement_test_results  │
                        ├────────────────────────┤
                        │ id (PK)                │
                        │ session_id (FK)        │
                        │ total_score            │
                        │ tarl_level_obtained    │
                        │ completed_at           │
                        └────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                      DATABASE: tarl_ai                              │
└─────────────────────────────────────────────────────────────────────┘

        ┌────────────────────┐
        │  learning_paths    │
        ├────────────────────┤
        │ id (PK)            │
        │ student_id (FK)    │
        │ tarl_level         │
        │ status             │
        └────────┬───────────┘
                 │
        ┌────────▼──────────────┐
        │  recommendations      │
        ├───────────────────────┤
        │ id (PK)               │
        │ learning_path_id (FK) │
        │ content_id (FK)       │
        │ score                 │
        │ algorithm             │
        └───────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                    DATABASE: tarl_content                           │
└─────────────────────────────────────────────────────────────────────┘

        ┌────────────────────┐
        │     content        │
        ├────────────────────┤
        │ id (PK)            │
        │ title              │
        │ type               │
        │ tarl_level         │
        │ axis               │
        │ difficulty         │
        │ content_data       │
        │ created_by (FK)    │
        └────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                  DATABASE: tarl_analytics                           │
└─────────────────────────────────────────────────────────────────────┘

        ┌────────────────────┐
        │  student_progress  │
        ├────────────────────┤
        │ id (PK)            │
        │ student_id (FK)    │
        │ date               │
        │ axis               │
        │ score              │
        │ time_spent         │
        └────────────────────┘
```

### 4.2 Relations Clés

```
┌─────────────────────────────────────────────────────────────┐
│                    RELATIONS PRINCIPALES                    │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  École (1) ────────── (N) Classes                          │
│                                                             │
│  Classe (1) ────────── (N) Élèves                          │
│                                                             │
│  Classe (1) ────────── (1) Enseignant                      │
│                                                             │
│  Élève (1) ─────────── (N) Sessions Test                   │
│                                                             │
│  Session (1) ──────────(1) Résultat                        │
│                                                             │
│  Test (1) ─────────────(N) Questions                       │
│                                                             │
│  Question (1) ──────── (1) Domaine                         │
│                                                             │
│  Groupe TARL (1) ───── (N) Élèves                          │
│                                                             │
│  Parcours (1) ───────── (N) Recommandations                │
│                                                             │
│  Recommandation (N) ──── (1) Contenu                       │
└─────────────────────────────────────────────────────────────┘
```

---

## 5. FLUX D'AUTHENTIFICATION

### 5.1 Génération et Validation JWT

```
┌─────────────────────────────────────────────────────────────────────┐
│                   GÉNÉRATION JWT (Login)                            │
└─────────────────────────────────────────────────────────────────────┘

1. Utilisateur envoie credentials
   ┌──────────────────────────────┐
   │ email: "eleve@tarl.ma"       │
   │ password: "alami2025!"       │
   └──────────────────────────────┘

2. Vérification en BD
   SELECT * FROM users WHERE email = 'eleve@tarl.ma'
   └─▶ Si trouvé: Vérifier password
       └─▶ Si OK: Générer JWT

3. Génération Access Token (15 min)
   ┌──────────────────────────────────────────────┐
   │ Header:                                      │
   │ {                                            │
   │   "alg": "HS512",                           │
   │   "typ": "JWT"                              │
   │ }                                            │
   ├──────────────────────────────────────────────┤
   │ Payload (Claims):                            │
   │ {                                            │
   │   "sub": "eleve@tarl.ma",                   │
   │   "role": "STUDENT",                        │
   │   "userId": 123,                            │
   │   "iat": 1697200000,                        │
   │   "exp": 1697200900  (15 min plus tard)    │
   │ }                                            │
   ├──────────────────────────────────────────────┤
   │ Signature:                                   │
   │ HMACSHA512(                                 │
   │   base64(header) + "." + base64(payload),   │
   │   secret_key                                │
   │ )                                            │
   └──────────────────────────────────────────────┘

4. Génération Refresh Token (7 jours)
   ┌──────────────────────────────────────────────┐
   │ Payload:                                     │
   │ {                                            │
   │   "sub": "eleve@tarl.ma",                   │
   │   "userId": 123,                            │
   │   "iat": 1697200000,                        │
   │   "exp": 1697804800  (7 jours plus tard)   │
   │ }                                            │
   └──────────────────────────────────────────────┘

5. Retour client
   ┌──────────────────────────────────────────────┐
   │ {                                            │
   │   "token": "eyJhbGc...",                    │
   │   "refreshToken": "eyJhbGc...",             │
   │   "user": {                                  │
   │     "id": 123,                               │
   │     "email": "eleve@tarl.ma",               │
   │     "firstName": "Ahmed",                    │
   │     "lastName": "Alami",                     │
   │     "role": "STUDENT"                        │
   │   }                                          │
   │ }                                            │
   └──────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────┐
│                   VALIDATION JWT (Requête)                          │
└─────────────────────────────────────────────────────────────────────┘

1. Client envoie requête avec token
   ┌──────────────────────────────────────────────┐
   │ GET /api/tests/student/123                   │
   │ Headers:                                     │
   │   Authorization: Bearer eyJhbGc...          │
   └──────────────────────────────────────────────┘

2. JwtAuthenticationFilter intercepte
   ├─▶ Extraction token du header
   │   └─▶ Header "Authorization: Bearer {token}"
   │       └─▶ Extrait substring(7) → token
   │
   ├─▶ Validation signature
   │   └─▶ HMACSHA512(header.payload, secret_key)
   │       └─▶ Compare avec signature du token
   │           └─▶ Si différent: REJECT ❌
   │
   ├─▶ Vérification expiration
   │   └─▶ exp < current_time ?
   │       └─▶ Si expiré: REJECT ❌
   │
   ├─▶ Extraction claims
   │   └─▶ email = payload.sub
   │   └─▶ role = payload.role
   │   └─▶ userId = payload.userId
   │
   └─▶ Création Authentication
       └─▶ UsernamePasswordAuthenticationToken
           └─▶ SecurityContext.setAuthentication()

3. Si validation OK ✅
   └─▶ Requête continue vers controller
       └─▶ Accès autorisé selon rôle

4. Si validation échoue ❌
   └─▶ HTTP 401 Unauthorized
       └─▶ Client doit refresh token ou re-login
```

---

## 6. SYSTÈME DE TESTS

### 6.1 Architecture Duale - Tests Placement vs H5P

```
┌─────────────────────────────────────────────────────────────────────┐
│                    SYSTÈME DE TESTS TARL                            │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  ┌─────────────────────────────┐  ┌───────────────────────────┐   │
│  │  TESTS DE POSITIONNEMENT    │  │      TESTS H5P            │   │
│  │       (8 tables)            │  │      (2 tables)           │   │
│  ├─────────────────────────────┤  ├───────────────────────────┤   │
│  │                             │  │                           │   │
│  │ Objectif:                   │  │ Objectif:                 │   │
│  │ • Déterminer niveau TARL    │  │ • Évaluation formative    │   │
│  │ • Diagnostic initial        │  │ • Suivi compétences       │   │
│  │                             │  │                           │   │
│  │ Caractéristiques:           │  │ Caractéristiques:         │   │
│  │ • Adaptatif                 │  │ • Fixe                    │   │
│  │ • 1 fois (inscription)      │  │ • Multiple fois           │   │
│  │ • Algorithme complexe       │  │ • CRUD simple             │   │
│  │ • Créé par système/admin    │  │ • Créé par enseignants    │   │
│  │                             │  │                           │   │
│  │ Tables:                     │  │ Tables:                   │   │
│  │ 1. placement_tests          │  │ 1. teacher_h5p_tests      │   │
│  │ 2. placement_test_domains   │  │ 2. h5p_test_results       │   │
│  │ 3. placement_test_objectives│  │                           │   │
│  │ 4. placement_test_questions │  │                           │   │
│  │ 5. placement_test_sessions  │  │                           │   │
│  │ 6. placement_test_results   │  │                           │   │
│  │ 7. placement_test_domain_   │  │                           │   │
│  │    scores                   │  │                           │   │
│  │ 8. student_placement_levels │  │                           │   │
│  └─────────────────────────────┘  └───────────────────────────┘   │
└─────────────────────────────────────────────────────────────────────┘
```

### 6.2 Flux Test Adaptatif (Placement)

```
┌────────────────────────────────────────────────────────────────┐
│           ALGORITHME ADAPTATIF - TEST PLACEMENT                │
└────────────────────────────────────────────────────────────────┘

START
  │
  ▼
┌─────────────────────────────────┐
│ 1. Initialisation               │
│ • Niveau initial = classe élève │
│ • Exemple: Élève CE3 → Niveau 3 │
└────────────┬────────────────────┘
             │
             ▼
┌─────────────────────────────────────────────┐
│ 2. Première série de questions              │
│ • Sélection 5 questions niveau actuel       │
│ • Domaines variés (6 axes)                  │
└────────────┬────────────────────────────────┘
             │
             ▼
┌─────────────────────────────────────────────┐
│ 3. Calcul score intermédiaire               │
│ • Score = (nb_correctes / total) × 100      │
└────────────┬────────────────────────────────┘
             │
             ▼
         ┌───┴───┐
         │ Score?│
         └───┬───┘
             │
    ┌────────┼────────┐
    │        │        │
    ▼        ▼        ▼
┌─────┐  ┌─────┐  ┌─────┐
│≥ 80%│  │50-80│  │< 50%│
└──┬──┘  └──┬──┘  └──┬──┘
   │        │        │
   ▼        ▼        ▼
┌────┐   ┌────┐   ┌────┐
│+1  │   │ =  │   │-1  │
│Niv │   │Niv │   │Niv │
└─┬──┘   └─┬──┘   └─┬──┘
  │        │        │
  └────────┼────────┘
           │
           ▼
    ┌──────────────┐
    │ Max 3 séries │
    │  ou niveau   │
    │   stable ?   │
    └──────┬───────┘
           │
      ┌────┴────┐
      │   Oui   │   Non
      ▼         └─────────┐
┌──────────────┐          │
│ 4. Calcul    │          │
│    final     │◀─────────┘
│              │
│ • Score total│
│ • Par domaine│
│ • Niveau TARL│
└──────┬───────┘
       │
       ▼
┌────────────────────────────────┐
│ 5. Attribution niveau TARL     │
│                                │
│ Score < 50%  → Niveau 1        │
│ Score 50-69% → Niveau 2        │
│ Score 70-84% → Niveau 3        │
│ Score ≥ 85%  → Niveau 4        │
└────────┬───────────────────────┘
         │
         ▼
       END
```

### 6.3 Types de Questions H5P

```
┌───────────────────────────────────────────────────────────────┐
│                  TYPES H5P UTILISÉS                           │
├───────────────────────────────────────────────────────────────┤
│                                                               │
│  1. MULTIPLE CHOICE (QCM)                                     │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Question: Quel est le résultat de 45 + 37 ?        │     │
│  │ ○ 72                                                │     │
│  │ ○ 82                                                │     │
│  │ ● 92  ← Bonne réponse                              │     │
│  │ ○ 102                                               │     │
│  └─────────────────────────────────────────────────────┘     │
│                                                               │
│  2. DRAG AND DROP (Glisser-déposer)                          │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Ordonne du plus petit au plus grand:                │     │
│  │                                                      │     │
│  │  [12] [45] [23] [78] [9]  ← À déplacer             │     │
│  │                                                      │     │
│  │  [___][___][___][___][___]  ← Zones de dépôt       │     │
│  └─────────────────────────────────────────────────────┘     │
│                                                               │
│  3. FILL IN THE BLANKS (Texte à trous)                       │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Complète:                                            │     │
│  │ 5 × 8 = [___]                                       │     │
│  │                                                      │     │
│  │ Réponse attendue: 40                                │     │
│  └─────────────────────────────────────────────────────┘     │
│                                                               │
│  4. IMAGE HOTSPOTS (Points chauds sur image)                 │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Clique sur tous les triangles:                      │     │
│  │                                                      │     │
│  │  [Image avec formes géométriques]                   │     │
│  │   ▲ ● ■ ▲ ◆ ▲                                      │     │
│  └─────────────────────────────────────────────────────┘     │
│                                                               │
│  5. ARITHMETIC QUIZ (Calculs)                                │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Effectue: 456 + 289 = [_____]                       │     │
│  │                                                      │     │
│  │ Vérification automatique en temps réel              │     │
│  └─────────────────────────────────────────────────────┘     │
│                                                               │
│  6. TRUE/FALSE (Vrai ou Faux)                                │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Un carré a 5 côtés.                                 │     │
│  │ ○ Vrai                                              │     │
│  │ ● Faux  ← Bonne réponse                            │     │
│  └─────────────────────────────────────────────────────┘     │
│                                                               │
│  7. MEMORY GAME (Jeu de mémoire)                             │
│  ┌─────────────────────────────────────────────────────┐     │
│  │ Associe la fraction à sa représentation:            │     │
│  │                                                      │     │
│  │  [1/2] ↔ [██░░]                                    │     │
│  │  [1/4] ↔ [█░░░]                                    │     │
│  │  [3/4] ↔ [███░]                                    │     │
│  └─────────────────────────────────────────────────────┘     │
└───────────────────────────────────────────────────────────────┘
```

---

## 7. INTELLIGENCE ARTIFICIELLE

### 7.1 Pipeline IA Complet

```
┌─────────────────────────────────────────────────────────────────────┐
│                    PIPELINE IA - VUE D'ENSEMBLE                     │
└─────────────────────────────────────────────────────────────────────┘

1. COLLECTE DONNÉES
   ┌──────────────────────────────────────────────────┐
   │ Source: Résultats tests élèves                   │
   │ • Scores par axe (6 axes)                        │
   │ • Temps de réponse                               │
   │ • Patterns d'erreurs                             │
   │ • Niveau TARL actuel                             │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
2. EXTRACTION FEATURES (10 dimensions)
   ┌──────────────────────────────────────────────────┐
   │ Vecteur_Élève = [                                │
   │   Score_Numération,      # Axe 1                 │
   │   Score_Calcul,          # Axe 2                 │
   │   Score_Mesures,         # Axe 3                 │
   │   Score_Géométrie,       # Axe 4                 │
   │   Score_Données,         # Axe 5                 │
   │   Score_Problèmes,       # Axe 6                 │
   │   Temps_Moyen_Réponse,                           │
   │   Taux_Erreurs_Calcul,                           │
   │   Taux_Erreurs_Compréhension,                    │
   │   Niveau_TARL_Actuel                             │
   │ ]                                                 │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
3. NORMALISATION (StandardScaler)
   ┌──────────────────────────────────────────────────┐
   │ Pour chaque feature:                             │
   │ X_normalized = (X - μ) / σ                       │
   │                                                   │
   │ Où:                                              │
   │ • μ = moyenne                                    │
   │ • σ = écart-type                                 │
   │                                                   │
   │ Résultat: Toutes features sur même échelle       │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
4. CLUSTERING K-MEANS (k=4)
   ┌──────────────────────────────────────────────────┐
   │ Algorithme:                                       │
   │ 1. Init: K-Means++ (choix centroïdes)            │
   │ 2. Assignation: Chaque point → cluster proche    │
   │ 3. Update: Recalcul centroïdes                   │
   │ 4. Répéter jusqu'à convergence                   │
   │                                                   │
   │ Résultat: 4 clusters (groupes TARL)              │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
5. RAFFINEMENT DBSCAN
   ┌──────────────────────────────────────────────────┐
   │ Paramètres:                                       │
   │ • eps = 0.5      (rayon voisinage)               │
   │ • min_samples = 3                                │
   │                                                   │
   │ Détection:                                        │
   │ • Outliers (élèves très différents)              │
   │ • Sous-groupes spécifiques                       │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
6. VALIDATION
   ┌──────────────────────────────────────────────────┐
   │ Métriques:                                        │
   │                                                   │
   │ • Silhouette Score > 0.5                         │
   │   (qualité séparation clusters)                  │
   │                                                   │
   │ • Davies-Bouldin Index < 1.5                     │
   │   (compacité + séparation)                       │
   │                                                   │
   │ • Taille groupes: 6-15 élèves                    │
   │   (contrainte pédagogique)                       │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
7. PROFILAGE GROUPES
   ┌──────────────────────────────────────────────────┐
   │ Pour chaque groupe:                               │
   │                                                   │
   │ • Niveau TARL assigné (1-4)                      │
   │ • Lacunes identifiées (axes faibles)             │
   │ • Forces identifiées (axes forts)                │
   │ • Recommandations pédagogiques                   │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
8. RECOMMANDATION CONTENU
   ┌──────────────────────────────────────────────────┐
   │ Système Hybride:                                  │
   │                                                   │
   │ A. Collaborative Filtering                       │
   │    • Élèves similaires                           │
   │    • Historique succès                           │
   │                                                   │
   │ B. Content-Based                                 │
   │    • Matching lacunes ↔ objectifs contenu        │
   │                                                   │
   │ Score = 0.4×Pertinence + 0.3×Difficulté +        │
   │         0.2×Succès_Similaires + 0.1×Nouveauté    │
   │                                                   │
   │ Top 10 contenus par groupe                       │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
9. PRÉDICTION PROGRESSION
   ┌──────────────────────────────────────────────────┐
   │ Random Forest Regressor:                          │
   │                                                   │
   │ Features (10):                                    │
   │ • Score actuel, précédent                        │
   │ • Progression récente, moyenne                   │
   │ • Tendance (hausse/baisse)                       │
   │ • Niveau TARL, nb tests                          │
   │ • Taux participation, temps hebdo                │
   │ • Taux complétion                                │
   │                                                   │
   │ Sorties:                                          │
   │ • Probabilité progression (0-100%)               │
   │ • Temps estimé (jours)                           │
   │ • Risque décrochage (LOW/MED/HIGH)               │
   └────────────┬─────────────────────────────────────┘
                │
                ▼
10. GÉNÉRATION FEEDBACKS
    ┌──────────────────────────────────────────────────┐
    │ Templates Intelligents:                           │
    │                                                   │
    │ • Encouragement adapté au score                  │
    │ • Analyse erreurs par axe                        │
    │ • Conseils personnalisés                         │
    │ • Prochaine étape recommandée                    │
    │ • Multilingue (AR/FR)                            │
    └────────────┬─────────────────────────────────────┘
                 │
                 ▼
               OUTPUT
    ┌──────────────────────────────────────────────────┐
    │ Résultats retournés au Backend:                   │
    │                                                   │
    │ • 4 Groupes TARL formés                          │
    │ • Top 10 recommandations/groupe                  │
    │ • Prédictions progression                        │
    │ • Feedbacks personnalisés                        │
    │ • Alertes (élèves à risque)                      │
    └───────────────────────────────────────────────────┘
```

---

## 8. DÉPLOIEMENT

### 8.1 Architecture Docker Compose

```
┌─────────────────────────────────────────────────────────────────────┐
│                    DOCKER COMPOSE STACK                             │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  Network: tarl_network (bridge)                                     │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ POSTGRES (Container: tarl_postgres)                        │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Image: postgres:15                                 │     │   │
│  │ │ Port: 5433:5432                                    │     │   │
│  │ │ Env:                                               │     │   │
│  │ │  • POSTGRES_DB=tarl_users                         │     │   │
│  │ │  • POSTGRES_USER=postgres                         │     │   │
│  │ │  • POSTGRES_PASSWORD=SecureP@ssw0rd2023          │     │   │
│  │ │ Volume: postgres_data:/var/lib/postgresql/data    │     │   │
│  │ │ Init: ./database/init-db.sql                      │     │   │
│  │ │ Health: pg_isready (10s interval)                 │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ GATEWAY SERVICE (Container: tarl_gateway_service)          │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./backend/gateway-service/Dockerfile        │     │   │
│  │ │ Port: 8080:8080                                    │     │   │
│  │ │ Env:                                               │     │   │
│  │ │  • JWT_SECRET=...                                 │     │   │
│  │ │  • AUTH_SERVICE_URL=http://user-service:8081      │     │   │
│  │ │  • ASSESSMENT_SERVICE_URL=...                     │     │   │
│  │ │ Depends: postgres, user-service                   │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ USER SERVICE (Container: tarl_user_service)                │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./backend/auth-service/Dockerfile           │     │   │
│  │ │ Port: 8081:8081                                    │     │   │
│  │ │ Env:                                               │     │   │
│  │ │  • DB_HOST=postgres                               │     │   │
│  │ │  • DB_NAME=tarl_users                             │     │   │
│  │ │  • JWT_SECRET=...                                 │     │   │
│  │ │ Depends: postgres                                  │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ ASSESSMENT SERVICE (Container: tarl_assessment_service)    │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./backend/assessment-service/Dockerfile     │     │   │
│  │ │ Port: 8082:8082                                    │     │   │
│  │ │ DB: tarl_assessments                              │     │   │
│  │ │ Depends: postgres (healthy)                        │     │   │
│  │ │ Restart: on-failure                                │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ AI SERVICE (Container: tarl_ai_service)                    │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./backend/ai-service/Dockerfile             │     │   │
│  │ │ Port: 8083:8083                                    │     │   │
│  │ │ DB: tarl_ai                                       │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ CONTENT SERVICE (Container: tarl_content_service)          │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./backend/content-service/Dockerfile        │     │   │
│  │ │ Port: 8084:8084                                    │     │   │
│  │ │ DB: tarl_content                                  │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ ANALYTICS SERVICE (Container: tarl_analytics_service)      │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./backend/analytics-service/Dockerfile      │     │   │
│  │ │ Port: 8085:8085                                    │     │   │
│  │ │ DB: tarl_analytics                                │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
│  ┌────────────────────────────────────────────────────────────┐   │
│  │ FRONTEND (Container: tarl_frontend)                        │   │
│  │ ┌────────────────────────────────────────────────────┐     │   │
│  │ │ Build: ./frontend/Dockerfile                       │     │   │
│  │ │ Port: 3001:3000                                    │     │   │
│  │ │ Env:                                               │     │   │
│  │ │  • VITE_API_URL=http://localhost:8080/api         │     │   │
│  │ │ Depends: gateway, assessment, ai, content, analyt │     │   │
│  │ └────────────────────────────────────────────────────┘     │   │
│  └────────────────────────────────────────────────────────────┘   │
│                                                                     │
└─────────────────────────────────────────────────────────────────────┘

Volumes:
  postgres_data: Persistance données PostgreSQL

Network:
  tarl_network: Bridge network pour communication inter-conteneurs
```

### 8.2 Démarrage et Gestion

```
┌─────────────────────────────────────────────────────────────────────┐
│                    COMMANDES DOCKER COMPOSE                         │
├─────────────────────────────────────────────────────────────────────┤
│                                                                     │
│  DÉMARRAGE                                                          │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose up -d                                         │  │
│  │ └─▶ Lance tous les services en arrière-plan                 │  │
│  │                                                               │  │
│  │ docker-compose up                                            │  │
│  │ └─▶ Lance avec logs en temps réel                           │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  ARRÊT                                                              │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose down                                          │  │
│  │ └─▶ Arrête et supprime conteneurs (garde volumes)           │  │
│  │                                                               │  │
│  │ docker-compose down -v                                       │  │
│  │ └─▶ Supprime aussi les volumes (⚠️  perte données)          │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  LOGS                                                               │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose logs -f                                       │  │
│  │ └─▶ Affiche logs de tous les services                       │  │
│  │                                                               │  │
│  │ docker-compose logs -f [service]                             │  │
│  │ └─▶ Logs d'un service spécifique                            │  │
│  │     Exemple: docker-compose logs -f gateway-service          │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  ÉTAT                                                               │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose ps                                            │  │
│  │ └─▶ Liste état de tous les services                         │  │
│  │                                                               │  │
│  │ docker-compose top                                           │  │
│  │ └─▶ Affiche processus en cours                              │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  REDÉMARRAGE                                                        │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose restart                                       │  │
│  │ └─▶ Redémarre tous les services                             │  │
│  │                                                               │  │
│  │ docker-compose restart [service]                             │  │
│  │ └─▶ Redémarre un service spécifique                         │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  BUILD                                                              │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose build                                         │  │
│  │ └─▶ Rebuild toutes les images                               │  │
│  │                                                               │  │
│  │ docker-compose build --no-cache                              │  │
│  │ └─▶ Rebuild sans cache                                       │  │
│  └──────────────────────────────────────────────────────────────┘  │
│                                                                     │
│  EXEC (Accès conteneur)                                            │
│  ┌──────────────────────────────────────────────────────────────┐  │
│  │ docker-compose exec postgres bash                            │  │
│  │ └─▶ Shell dans conteneur PostgreSQL                         │  │
│  │                                                               │  │
│  │ docker-compose exec postgres psql -U postgres               │  │
│  │ └─▶ Accès psql direct                                        │  │
│  └──────────────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────────────┘
```

---

## 📊 CONCLUSION

Ce document présente l'architecture complète de la **Plateforme TARL** sous forme de diagrammes visuels et schémas détaillés.

### Points Clés

✅ **Architecture microservices** bien structurée  
✅ **Flux de données** clairement définis  
✅ **Sécurité JWT** robuste  
✅ **Système de tests** dual (Placement + H5P)  
✅ **Intelligence Artificielle** pour personnalisation  
✅ **Déploiement Docker** simplifié  

### Utilisation

Ces diagrammes servent de **référence visuelle** pour :
- Comprendre l'architecture globale
- Onboarding nouveaux développeurs
- Documentation technique
- Présentations projet

---

**Document créé le :** 13 Octobre 2025  
**Type :** Diagrammes d'Architecture  
**Version :** 1.0  

**🎓 Plateforme TARL - Architecture Visuelle Complète**

