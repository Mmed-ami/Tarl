# 📊 DIAGRAMMES VISUELS - DESIGN DE LA PLATEFORME TARL

## 🎨 ARCHITECTURE VISUELLE COMPLÈTE

### 1. Architecture Globale en Couches

```
┌─────────────────────────────────────────────────────────────────────────┐
│                          🌐 COUCHE PRÉSENTATION                          │
│                                                                           │
│  ┌────────────────────────────────────────────────────────────────────┐ │
│  │                    Frontend React + Vite                            │ │
│  │  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────────────┐   │ │
│  │  │ Student  │  │ Teacher  │  │  Admin   │  │   Shared UI      │   │ │
│  │  │  Pages   │  │  Pages   │  │  Pages   │  │  Components      │   │ │
│  │  │ (10)     │  │ (12)     │  │ (15)     │  │  (34)            │   │ │
│  │  └──────────┘  └──────────┘  └──────────┘  └──────────────────┘   │ │
│  │                                                                      │ │
│  │  Services Layer:                                                    │ │
│  │  [authService] [testService] [groupService] [analyticsService]     │ │
│  └────────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────────┘
                                    ↕ HTTP/REST
┌─────────────────────────────────────────────────────────────────────────┐
│                         🚪 COUCHE API GATEWAY                            │
│                                                                           │
│  ┌────────────────────────────────────────────────────────────────────┐ │
│  │                  Spring Cloud Gateway :8080                         │ │
│  │                                                                      │ │
│  │  ┌─────────────┐  ┌──────────────┐  ┌────────────────────────┐   │ │
│  │  │   Routing   │  │ JWT Validation│  │  CORS Configuration    │   │ │
│  │  │   Rules     │  │   Filter      │  │  Load Balancing        │   │ │
│  │  └─────────────┘  └──────────────┘  └────────────────────────┘   │ │
│  └────────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────────┘
                                    ↕
┌─────────────────────────────────────────────────────────────────────────┐
│                        ⚙️ COUCHE MICROSERVICES                           │
│                                                                           │
│  ┌───────────┐  ┌────────────┐  ┌──────────┐  ┌─────────┐  ┌─────────┐ │
│  │   Auth    │  │ Assessment │  │    AI    │  │ Content │  │Analytics│ │
│  │  Service  │  │  Service   │  │ Service  │  │ Service │  │ Service │ │
│  │   :8081   │  │   :8082    │  │  :8083   │  │  :8084  │  │  :8085  │ │
│  │           │  │            │  │          │  │         │  │         │ │
│  │ ┌───────┐ │  │ ┌────────┐ │  │ ┌──────┐ │  │ ┌─────┐ │  │ ┌─────┐ │ │
│  │ │Users  │ │  │ │Tests   │ │  │ │K-    │ │  │ │H5P  │ │  │ │Stats│ │ │
│  │ │Classes│ │  │ │Results │ │  │ │Means │ │  │ │Cont.│ │  │ │Rpts │ │ │
│  │ │Teams  │ │  │ │Analysis│ │  │ │Groups│ │  │ │Mgmt │ │  │ │Dash │ │ │
│  │ └───────┘ │  │ └────────┘ │  │ └──────┘ │  │ └─────┘ │  │ └─────┘ │ │
│  └───────────┘  └────────────┘  └──────────┘  └─────────┘  └─────────┘ │
└─────────────────────────────────────────────────────────────────────────┘
                                    ↕
┌─────────────────────────────────────────────────────────────────────────┐
│                         💾 COUCHE DONNÉES                                │
│                                                                           │
│  ┌────────────────────────────────────────────────────────────────────┐ │
│  │                      PostgreSQL Database                            │ │
│  │                                                                      │ │
│  │  ┌──────────┐  ┌─────────────┐  ┌────────┐  ┌─────────┐  ┌──────┐ │ │
│  │  │tarl_users│  │tarl_        │  │tarl_ai │  │tarl_    │  │tarl_ │ │ │
│  │  │          │  │assessments  │  │        │  │content  │  │anal. │ │ │
│  │  └──────────┘  └─────────────┘  └────────┘  └─────────┘  └──────┘ │ │
│  └────────────────────────────────────────────────────────────────────┘ │
│                                                                           │
│  ┌────────────────────────────────────────────────────────────────────┐ │
│  │                      Redis Cache Layer                              │ │
│  │  Sessions | JWT Tokens | Test Questions | Results | Groups         │ │
│  └────────────────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────────────────┘
```

---

## 🔄 FLUX DE DONNÉES DÉTAILLÉS

### Flux 1: Authentification Complète

```
┌──────────────────────────────────────────────────────────────────────────┐
│                    FLUX D'AUTHENTIFICATION JWT                            │
└──────────────────────────────────────────────────────────────────────────┘

Étape 1: Login
┌─────────┐                                                    ┌────────────┐
│ User    │  1. POST /api/auth/login                          │  Frontend  │
│         │    { username, password }                          │            │
└─────────┘    ────────────────────────────────────────────▶  └────────────┘
                                                                      │
                                                                      │
Étape 2: Validation                                                  ▼
                                                              ┌────────────┐
                                                              │  Gateway   │
                                                              │   :8080    │
                                                              └──────┬─────┘
                                                                      │
                                                                      ▼
Étape 3: Vérification DB                                      ┌────────────┐
                                                              │Auth Service│
                                                              │   :8081    │
                                                              └──────┬─────┘
                                                                      │
                                     ┌────────────────────────────────┤
                                     ▼                                ▼
                              ┌──────────┐                      ┌─────────┐
                              │PostgreSQL│                      │  Redis  │
                              │ Check    │                      │ Cache   │
                              │ User     │                      │ Session │
                              └──────────┘                      └─────────┘

Étape 4: Génération Tokens
                              ┌──────────────────────────────────────────┐
                              │  JWT Token Generation:                    │
                              │                                           │
                              │  Access Token:                            │
                              │  - Expiry: 15 minutes                     │
                              │  - Claims: {userId, username, roles}      │
                              │  - Algorithm: HS256                       │
                              │                                           │
                              │  Refresh Token:                           │
                              │  - Expiry: 7 days                         │
                              │  - Stored in: Redis + Response            │
                              └──────────────────────────────────────────┘

Étape 5: Response
┌─────────┐                                                    ┌────────────┐
│  User   │  ◀──── Response: {                                │  Frontend  │
│         │         accessToken,                               │            │
└─────────┘         refreshToken,                              └────────────┘
                    user: {id, name, role}                             │
                  }                                                     │
                                                                        ▼
Étape 6: Stockage Local                                        ┌────────────┐
                                                               │localStorage│
                                                               │  - access  │
                                                               │  - refresh │
                                                               │  - user    │
                                                               └────────────┘
```

### Flux 2: Passation de Test TARL (Détaillé)

```
┌──────────────────────────────────────────────────────────────────────────┐
│                   FLUX COMPLET: PASSER UN TEST TARL                       │
└──────────────────────────────────────────────────────────────────────────┘

PHASE 1: Sélection du Test
═══════════════════════════════════════════════════════════════════════════

👨‍🎓 Élève                         💻 Frontend                    🌐 Backend
  │                                  │                              │
  │ 1. Clique "Passer test"         │                              │
  ├──────────────────────────────▶  │                              │
  │                                  │                              │
  │                                  │ 2. GET /api/tests/          │
  │                                  │    by-level/CE6/            │
  │                                  │    by-subject/maths         │
  │                                  ├──────────────────────────▶  │
  │                                  │                              │
  │                                  │              3. Gateway Route│
  │                                  │                              ├─┐
  │                                  │                              │ │
  │                                  │              4. Check Redis  │ │
  │                                  │                 Cache        │ │
  │                                  │                              ▼ │
  │                                  │                        ┌─────────┐
  │                                  │                        │  Redis  │
  │                                  │                        │  Cache  │
  │                                  │                        └────┬────┘
  │                                  │                              │
  │                                  │         5. Cache Miss?       │
  │                                  │            Get from DB       │
  │                                  │                              ▼
  │                                  │                        ┌─────────┐
  │                                  │                        │  PSQL   │
  │                                  │                        │placement│
  │                                  │                        │ _tests  │
  │                                  │                        └────┬────┘
  │                                  │                              │
  │                                  │ ◀─────── 6. Response ────────┤
  │                                  │    {                         │
  │                                  │      testId: 123,            │
  │                                  │      level: "CE6",           │
  │                                  │      subject: "maths",       │
  │                                  │      questions: [15 Q],      │
  │                                  │      objectives: [5 Obj]     │
  │                                  │    }                         │
  │                                  │                              │
  │ ◀──── 7. Affiche Test ──────────┤                              │
  │       15 Questions               │                              │
  │       Interface Interactive      │                              │

PHASE 2: Répondre aux Questions
═══════════════════════════════════════════════════════════════════════════

  │                                  │                              │
  │ 8. Répond Q1: "3/4"             │                              │
  ├──────────────────────────────▶  │                              │
  │                                  │ 9. Store Local               │
  │                                  │    answers[0] = "3/4"        │
  │                                  │    time[0] = 45s             │
  │                                  │                              │
  │ 10. Répond Q2-Q15...            │                              │
  ├──────────────────────────────▶  │                              │
  │                                  │ 11. Collect all answers      │
  │                                  │     + timestamps             │
  │                                  │                              │

PHASE 3: Soumission et Analyse
═══════════════════════════════════════════════════════════════════════════

  │                                  │                              │
  │ 12. Clique "Soumettre"          │                              │
  ├──────────────────────────────▶  │                              │
  │                                  │                              │
  │                                  │ 13. POST /api/tests/123/    │
  │                                  │     submit                   │
  │                                  │     Body: {                  │
  │                                  │       studentId: 456,        │
  │                                  │       answers: [...]         │
  │                                  │     }                        │
  │                                  ├──────────────────────────▶  │
  │                                  │                              │
  │                                  │         14. Analyse Auto     │
  │                                  │             ┌──────────────┐ │
  │                                  │             │  For Q1-15:  │ │
  │                                  │             │              │ │
  │                                  │             │ • Compare    │ │
  │                                  │             │   answer     │ │
  │                                  │             │              │ │
  │                                  │             │ • Detect     │ │
  │                                  │             │   error type │ │
  │                                  │             │              │ │
  │                                  │             │ • Calculate  │ │
  │                                  │             │   score      │ │
  │                                  │             │              │ │
  │                                  │             │ • Identify   │ │
  │                                  │             │   objectives │ │
  │                                  │             └──────────────┘ │
  │                                  │                              │
  │                                  │         15. Stockage         │
  │                                  │                              ▼
  │                                  │                        ┌─────────┐
  │                                  │                        │  PSQL   │
  │                                  │                        │ results │
  │                                  │                        │ answers │
  │                                  │                        └────┬────┘
  │                                  │                              │
  │                                  │         16. Update Cache     │
  │                                  │                              ▼
  │                                  │                        ┌─────────┐
  │                                  │                        │  Redis  │
  │                                  │                        └─────────┘
  │                                  │                              │
  │                                  │ ◀──── 17. Response ──────────┤
  │                                  │    {                         │
  │                                  │      resultId: 789,          │
  │                                  │      score: 86.67,           │
  │                                  │      totalQuestions: 15,     │
  │                                  │      correctAnswers: 13,     │
  │                                  │      objectiveScores: [      │
  │                                  │        {obj1: 100%},         │
  │                                  │        {obj2: 66%},          │
  │                                  │        ...                   │
  │                                  │      ],                      │
  │                                  │      errors: [               │
  │                                  │        {Q4: "Calcul"},       │
  │                                  │        {Q8: "Conversion"}    │
  │                                  │      ]                       │
  │                                  │    }                         │
  │                                  │                              │
  │ ◀─── 18. Affiche Résultats ─────┤                              │
  │      • Score: 86.67%             │                              │
  │      • Graphiques par objectif   │                              │
  │      • Erreurs détaillées        │                              │
  │      • Recommandations           │                              │
```

### Flux 3: Création de Groupes TARL par IA

```
┌──────────────────────────────────────────────────────────────────────────┐
│              FLUX ALGORITHME K-MEANS: CRÉATION GROUPES TARL              │
└──────────────────────────────────────────────────────────────────────────┘

INPUT: Classe CE6 avec 30 élèves ayant passé le test de maths
═══════════════════════════════════════════════════════════════════════════

👨‍🏫 Enseignant                      🤖 AI Service                 📊 Données
  │                                    │                             │
  │ 1. Clique "Créer Groupes TARL"    │                             │
  ├────────────────────────────────▶  │                             │
  │    { classId: 10,                 │                             │
  │      level: "CE6",                │                             │
  │      subject: "maths" }           │                             │
  │                                    │                             │
  │                                    │ 2. Récupère résultats      │
  │                                    │    de TOUS les élèves      │
  │                                    ├─────────────────────────▶  │
  │                                    │                             │
  │                                    │ ◀─── 30 résultats ─────────┤
  │                                    │                             │
  │                                    │ 3. EXTRACTION FEATURES      │
  │                                    │    (Pour chaque élève)      │
  │                                    ├─┐                           │
  │                                    │ │ For i = 1 to 30:         │
  │                                    │ │                           │
  │                                    │ │ features[i] = [           │
  │                                    │ │   scoreGlobal,            │
  │                                    │ │   tauxErreurObj1,         │
  │                                    │ │   tauxErreurObj2,         │
  │                                    │ │   tauxErreurObj3,         │
  │                                    │ │   tauxErreurObj4,         │
  │                                    │ │   tauxErreurObj5,         │
  │                                    │ │   tempsMoyen,             │
  │                                    │ │   difficultéMax           │
  │                                    │ │ ]                         │
  │                                    │ │                           │
  │                                    ◀─┘                           │
  │                                    │                             │
  │                     Exemple Features Matrix (30 élèves x 8 dim):│
  │                                    │                             │
  │        ┌────────────────────────────────────────────────────┐   │
  │        │ Élève  Score  Obj1 Obj2 Obj3 Obj4 Obj5 Temps Diff  │   │
  │        ├────────────────────────────────────────────────────┤   │
  │        │  1     93%    0.1  0.0  0.2  0.0  0.1   35s   3    │   │
  │        │  2     45%    0.8  0.6  0.7  0.9  0.5   89s   1    │   │
  │        │  3     78%    0.3  0.2  0.4  0.2  0.3   52s   2    │   │
  │        │  ...   ...    ...  ...  ...  ...  ...   ...  ...   │   │
  │        │  30    82%    0.2  0.3  0.1  0.3  0.2   48s   2    │   │
  │        └────────────────────────────────────────────────────┘   │
  │                                    │                             │
  │                                    │ 4. NORMALISATION            │
  │                                    │    (Min-Max Scaling)        │
  │                                    ├─┐                           │
  │                                    │ │ normalized = (x - min) /  │
  │                                    │ │              (max - min)  │
  │                                    ◀─┘                           │
  │                                    │                             │
  │                                    │ 5. K-MEANS ALGORITHM        │
  │                                    │    (k = 3 clusters)         │
  │                                    ├─┐                           │
  │                                    │ │                           │
  │                                    │ │ Step 1: Init 3 centroids  │
  │                                    │ │   C1, C2, C3 (random)     │
  │                                    │ │                           │
  │                                    │ │ Step 2: ITERATE           │
  │                                    │ │   For each iteration:     │
  │                                    │ │                           │
  │                                    │ │   a) Assign students      │
  │                                    │ │      to nearest centroid  │
  │                                    │ │                           │
  │                                    │ │   b) Update centroids     │
  │                                    │ │      (mean of cluster)    │
  │                                    │ │                           │
  │                                    │ │   c) Check convergence    │
  │                                    │ │      (centroids stable?)  │
  │                                    │ │                           │
  │                                    │ │ Step 3: Converged!        │
  │                                    │ │   Final clusters found    │
  │                                    ◀─┘                           │
  │                                    │                             │
  │               Résultats Clustering (Exemple):                   │
  │                                    │                             │
  │        ┌──────────────────────────────────────────────────┐     │
  │        │  Cluster 1 (10 élèves) - Score moyen: 42%        │     │
  │        │  → Parcours RENFORCEMENT                         │     │
  │        │  Élèves: #2, #5, #7, #11, #15, #18, #22, ...     │     │
  │        │                                                   │     │
  │        │  Cluster 2 (12 élèves) - Score moyen: 73%        │     │
  │        │  → Parcours STANDARD                             │     │
  │        │  Élèves: #3, #4, #8, #9, #13, #14, #19, ...      │     │
  │        │                                                   │     │
  │        │  Cluster 3 (8 élèves) - Score moyen: 91%         │     │
  │        │  → Parcours APPROFONDISSEMENT                    │     │
  │        │  Élèves: #1, #6, #10, #12, #16, #20, ...         │     │
  │        └──────────────────────────────────────────────────┘     │
  │                                    │                             │
  │                                    │ 6. INTERPRÉTATION TARL      │
  │                                    ├─┐                           │
  │                                    │ │ Cluster 1 (score bas)     │
  │                                    │ │   → Renforcement          │
  │                                    │ │                           │
  │                                    │ │ Cluster 2 (score moyen)   │
  │                                    │ │   → Standard              │
  │                                    │ │                           │
  │                                    │ │ Cluster 3 (score haut)    │
  │                                    │ │   → Approfondissement     │
  │                                    ◀─┘                           │
  │                                    │                             │
  │                                    │ 7. CRÉATION GROUPES DB      │
  │                                    ├─────────────────────────▶  │
  │                                    │                             │
  │                                    │   INSERT learning_groups    │
  │                                    │   INSERT group_students     │
  │                                    │                             │
  │                                    │ 8. CALCUL STATISTIQUES      │
  │                                    ├─┐                           │
  │                                    │ │ Pour chaque groupe:       │
  │                                    │ │   - Nb élèves             │
  │                                    │ │   - Score moyen           │
  │                                    │ │   - Objectifs maîtrisés   │
  │                                    │ │   - Recommandations       │
  │                                    ◀─┘                           │
  │                                    │                             │
  │                                    │ 9. CACHE REDIS              │
  │                                    ├─────────────────────────▶  │
  │                                    │                             │
  │ ◀────── 10. RESPONSE ──────────────┤                             │
  │  {                                 │                             │
  │    groups: [                       │                             │
  │      {                             │                             │
  │        id: 1,                      │                             │
  │        name: "CE6 Maths - Renf",   │                             │
  │        pathway: "RENFORCEMENT",    │                             │
  │        studentCount: 10,           │                             │
  │        avgScore: 42%,              │                             │
  │        students: [...]             │                             │
  │      },                            │                             │
  │      { ... }, // Standard          │                             │
  │      { ... }  // Approfondissement │                             │
  │    ],                              │                             │
  │    metrics: {                      │                             │
  │      silhouetteScore: 0.78,        │                             │
  │      iterations: 12                │                             │
  │    }                               │                             │
  │  }                                 │                             │
  │                                    │                             │
  │ 11. AFFICHAGE FRONTEND             │                             │
  │     ┌──────────────────────────┐   │                             │
  │     │ 📊 3 Groupes Créés       │   │                             │
  │     │                          │   │                             │
  │     │ 🔴 Renforcement (10)     │   │                             │
  │     │ 🟡 Standard (12)         │   │                             │
  │     │ 🟢 Approfondissement (8) │   │                             │
  │     │                          │   │                             │
  │     │ [Voir Détails]           │   │                             │
  │     └──────────────────────────┘   │                             │
```

---

## 🏗️ STRUCTURE DE BASE DE DONNÉES

### Diagramme Relationnel Complet

```
┌─────────────────────────────────────────────────────────────────────────┐
│                      BASE DE DONNÉES: tarl_users                         │
└─────────────────────────────────────────────────────────────────────────┘

    ┌──────────────┐
    │    users     │
    ├──────────────┤
    │ id (PK)      │◀─────────┐
    │ username     │          │
    │ email        │          │ 1
    │ password     │          │
    │ created_at   │          │
    └──────────────┘          │
           │                  │
           │ 1                │
           │                  │
     ┌─────┴─────┐           │
     │           │           │
     ▼           ▼           │
┌─────────┐  ┌────────┐      │
│students │  │teachers│      │
├─────────┤  ├────────┤      │
│id (PK)  │  │id (PK) │      │
│user_id ─┼──┤user_id─┼──────┘
│level    │  │subject │
│...      │  │...     │
└────┬────┘  └───┬────┘
     │ *         │ *
     │           │
     │           │  ┌──────────────┐
     │           └──│level_teams   │
     │              ├──────────────┤
     │              │id (PK)       │
     │              │level         │
     │              │school_id     │
     │              └──────────────┘
     │                      │ *
     │                      │
     │              ┌───────▼────────────┐
     │              │level_team_teachers │
     │              ├────────────────────┤
     │              │team_id (FK)        │
     │              │teacher_id (FK)     │
     │              └────────────────────┘
     │
     │  ┌──────────┐
     └──│classes   │
        ├──────────┤
        │id (PK)   │
        │name      │
        │level     │
        │school_id │
        └─────┬────┘
              │ *
              │
      ┌───────▼───────────┐
      │class_students     │
      ├───────────────────┤
      │class_id (FK)      │
      │student_id (FK)    │
      └───────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│                    BASE DE DONNÉES: tarl_assessments                     │
└─────────────────────────────────────────────────────────────────────────┘

    ┌───────────────────┐
    │placement_tests    │
    ├───────────────────┤
    │id (PK)            │
    │level              │
    │subject            │
    │total_questions    │
    └─────────┬─────────┘
              │ 1
              │
              │  ┌───────────────────────────┐
              └──│placement_test_objectives  │
                 ├───────────────────────────┤
              ┌──│test_id (FK)               │
              │  │objective_code             │
              │  │description                │
              │  └─────────┬─────────────────┘
              │            │ 1
              │            │
              │            │  ┌───────────────────────────┐
              │            └──│placement_test_questions   │
              │               ├───────────────────────────┤
              │            ┌──│objective_id (FK)          │
              │            │  │question_text              │
              │            │  │correct_answer             │
              │            │  │difficulty_level           │
              │            │  └─────────┬─────────────────┘
              │            │            │ 1
              │            │            │
              │            │            │  ┌──────────────────────┐
              │            │            └──│student_answer_details│
              │            │               ├──────────────────────┤
              │            │               │result_id (FK)        │
              │            │               │question_id (FK)      │
              │            │               │student_answer        │
              │            │               │is_correct            │
              │            │               │error_type            │
              │            │               │time_spent_seconds    │
              │            │               └──────────────────────┘
              │            │
              │            │  ┌──────────────────────┐
              │            └──│placement_test_results│
              │               ├──────────────────────┤
              │               │id (PK)               │
              │               │test_id (FK)          │
              │               │student_id (FK)       │
              │               │score                 │
              │               │total_questions       │
              │               │correct_answers       │
              │               │completed_at          │
              │               └──────────────────────┘
              │
              │  ┌──────────────────────┐
              └──│test_results_summary  │
                 ├──────────────────────┤
                 │result_id (FK)        │
                 │objective_code        │
                 │score_percentage      │
                 │mastery_level         │
                 └──────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│                      BASE DE DONNÉES: tarl_ai                            │
└─────────────────────────────────────────────────────────────────────────┘

    ┌──────────────────┐
    │learning_groups   │
    ├──────────────────┤
    │id (PK)           │
    │class_id          │
    │level             │
    │subject           │
    │pathway_type      │     (RENFORCEMENT | STANDARD | APPROFONDISSEMENT)
    │created_by        │
    │created_at        │
    └────────┬─────────┘
             │ 1
             │
             │  ┌──────────────────────────┐
             └──│learning_group_students   │
                ├──────────────────────────┤
                │group_id (FK)             │
                │student_id (FK)           │
                │assigned_date             │
                │manually_assigned         │
                └──────────────────────────┘

    ┌──────────────────┐
    │grouping_results  │
    ├──────────────────┤
    │id (PK)           │
    │class_id          │
    │algorithm_type    │     (K_MEANS)
    │k_value           │     (3)
    │silhouette_score  │
    │iterations        │
    │created_at        │
    └────────┬─────────┘
             │ 1
             │
             │  ┌──────────────────┐
             └──│student_features  │
                ├──────────────────┤
                │result_id (FK)    │
                │student_id (FK)   │
                │feature_vector    │     [8 dimensions]
                │cluster_id        │
                └──────────────────┘

    ┌──────────────────┐
    │learning_paths    │
    ├──────────────────┤
    │id (PK)           │
    │student_id        │
    │group_id          │
    │pathway_type      │
    │current_step      │
    │total_steps       │
    │progress          │
    └────────┬─────────┘
             │ 1
             │
             │  ┌──────────────────────┐
             └──│learning_path_steps   │
                ├──────────────────────┤
                │path_id (FK)          │
                │step_order            │
                │title                 │
                │type                  │
                │status                │
                │content_id            │
                └──────────────────────┘
```

---

## 🎨 DESIGN SYSTEM COMPLET

### Palette de Couleurs

```
┌─────────────────────────────────────────────────────────────────────────┐
│                           SYSTÈME DE COULEURS                            │
└─────────────────────────────────────────────────────────────────────────┘

COULEURS PRINCIPALES:
  
  Primary (Bleu):
  ■ #3B82F6   - Blue-500    [Boutons principaux]
  ■ #2563EB   - Blue-600    [Hover state]
  ■ #1D4ED8   - Blue-700    [Active state]
  ■ #DBEAFE   - Blue-100    [Backgrounds légers]

  Secondary (Violet):
  ■ #8B5CF6   - Violet-500  [Accents, badges]
  ■ #7C3AED   - Violet-600  [Hover]
  ■ #A78BFA   - Violet-400  [Light variant]

  Success (Vert):
  ■ #10B981   - Green-500   [Messages succès]
  ■ #059669   - Green-600   [Hover]
  ■ #D1FAE5   - Green-100   [Background]

  Warning (Jaune):
  ■ #F59E0B   - Yellow-500  [Alertes]
  ■ #D97706   - Yellow-600  [Hover]
  ■ #FEF3C7   - Yellow-100  [Background]

  Danger (Rouge):
  ■ #EF4444   - Red-500     [Erreurs]
  ■ #DC2626   - Red-600     [Hover]
  ■ #FEE2E2   - Red-100     [Background]

COULEURS NEUTRES:
  
  Grays (Échelle):
  ■ #F9FAFB   - Gray-50     [Backgrounds]
  ■ #F3F4F6   - Gray-100    [Borders légers]
  ■ #E5E7EB   - Gray-200    [Dividers]
  ■ #D1D5DB   - Gray-300    [Disabled]
  ■ #9CA3AF   - Gray-400    [Placeholders]
  ■ #6B7280   - Gray-500    [Texte secondaire]
  ■ #4B5563   - Gray-600    [Texte principal]
  ■ #374151   - Gray-700    [Headings]
  ■ #1F2937   - Gray-800    [Dark mode text]
  ■ #111827   - Gray-900    [Dark backgrounds]

DARK MODE:
  
  Background:
  ■ #0F172A   - Slate-900   [Background principal]
  ■ #1E293B   - Slate-800   [Cards, panels]
  ■ #334155   - Slate-700   [Borders]

  Text:
  ■ #F1F5F9   - Slate-100   [Texte principal]
  ■ #CBD5E1   - Slate-300   [Texte secondaire]
```

### Composants UI

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         COMPOSANTS UI (34 Total)                         │
└─────────────────────────────────────────────────────────────────────────┘

NAVIGATION & LAYOUT:
  ┌─────────────────┐
  │   Navbar        │  ← Navigation principale avec menu responsive
  ├─────────────────┤
  │   Sidebar       │  ← Navigation latérale avec icônes
  ├─────────────────┤
  │   Breadcrumb    │  ← Fil d'Ariane pour navigation
  ├─────────────────┤
  │   Footer        │  ← Pied de page avec liens
  └─────────────────┘

FORMULAIRES & INPUT:
  ┌─────────────────┐
  │   Input         │  ← Champ de texte avec validation
  │   [_________]   │
  ├─────────────────┤
  │   Select        │  ← Menu déroulant
  │   [Choisir ▼]   │
  ├─────────────────┤
  │   Checkbox      │  ← Case à cocher
  │   ☑ Option      │
  ├─────────────────┤
  │   Radio         │  ← Bouton radio
  │   ⦿ Option      │
  ├─────────────────┤
  │   Toggle        │  ← Interrupteur
  │   ⚫─────        │
  ├─────────────────┤
  │   Textarea      │  ── Zone de texte multi-ligne
  │   [          ]  │
  └─────────────────┘

BOUTONS & ACTIONS:
  ┌────────────────────────────────────────┐
  │  Button Primary   │ [  Valider  ]      │
  │  Button Secondary │ [  Annuler  ]      │
  │  Button Outline   │ [  Retour   ]      │
  │  Button Ghost     │ [  Options  ]      │
  │  Button Icon      │ [  ⚙       ]      │
  │  Button Loading   │ [  ⟳ ...    ]      │
  └────────────────────────────────────────┘

FEEDBACK & MESSAGES:
  ┌────────────────────────────────────────┐
  │  Alert Success   │ ✓ Opération réussie │
  │  Alert Warning   │ ⚠ Attention!        │
  │  Alert Error     │ ✗ Erreur détectée   │
  │  Alert Info      │ ℹ Information       │
  ├────────────────────────────────────────┤
  │  Toast           │ 🔔 Notification     │
  │  Modal           │ ⬜ Fenêtre popup    │
  │  Tooltip         │ 💬 Info-bulle       │
  │  Badge           │ 🏷 Label            │
  └────────────────────────────────────────┘

AFFICHAGE DE DONNÉES:
  ┌────────────────────────────────────────┐
  │  Card            │ 📄 Carte contenu    │
  │  Table           │ 📊 Tableau données  │
  │  List            │ 📋 Liste            │
  │  Avatar          │ 👤 Photo profil     │
  │  Progress        │ ▓▓▓▓░░░░ 50%        │
  │  Skeleton        │ ▓░▓░▓░ Loading...   │
  └────────────────────────────────────────┘

NAVIGATION AVANCÉE:
  ┌────────────────────────────────────────┐
  │  Tabs            │ [Tab1] Tab2  Tab3   │
  │  Accordion       │ ▼ Section           │
  │  Pagination      │ ◀ 1 2 [3] 4 5 ▶     │
  │  Dropdown        │ Menu ▼              │
  └────────────────────────────────────────┘

VISUALISATION:
  ┌────────────────────────────────────────┐
  │  Chart           │ 📈 Graphiques       │
  │  Stats Card      │ 📊 KPI Cards        │
  │  Heatmap         │ 🔥 Carte chaleur    │
  └────────────────────────────────────────┘
```

---

## 🔄 PATTERNS D'ARCHITECTURE

### Pattern: Microservices Communication

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    PATTERN: INTER-SERVICE COMMUNICATION                  │
└─────────────────────────────────────────────────────────────────────────┘

SCENARIO: Afficher Dashboard Enseignant
═══════════════════════════════════════════════════════════════════════════

Frontend Request:
  GET /api/teachers/123/dashboard

Gateway Orchestration:
  
  ┌─────────────────────────────────────────────────────────────────┐
  │                    API Gateway :8080                             │
  │                                                                   │
  │  1. Validate JWT Token                                           │
  │  2. Extract teacherId from token                                 │
  │  3. Parallel Service Calls:                                      │
  │                                                                   │
  │     ┌────────────────────────────────────────────────────────┐  │
  │     │  PARALLEL EXECUTION                                     │  │
  │     │                                                          │  │
  │     │  Thread 1: Auth Service                                 │  │
  │     │  ├─ GET /api/teachers/123                               │  │
  │     │  ├─ GET /api/teachers/123/classes                       │  │
  │     │  └─ Response: { teacher, classes[] }                    │  │
  │     │                                                          │  │
  │     │  Thread 2: Assessment Service                           │  │
  │     │  ├─ GET /api/results/teacher/123/stats                  │  │
  │     │  └─ Response: { testStats, scores[] }                   │  │
  │     │                                                          │  │
  │     │  Thread 3: AI Service                                   │  │
  │     │  ├─ GET /api/learning-groups/teacher/123                │  │
  │     │  └─ Response: { groups[], recommendations[] }           │  │
  │     │                                                          │  │
  │     │  Thread 4: Redis Cache                                  │  │
  │     │  ├─ GET cache:teacher:123:dashboard                     │  │
  │     │  └─ Response: { cached_metrics }                        │  │
  │     └────────────────────────────────────────────────────────┘  │
  │                                                                   │
  │  4. Aggregate Responses                                          │
  │  5. Build Complete Dashboard Data                               │
  │  6. Cache Result (Redis)                                         │
  │  7. Return to Frontend                                           │
  └─────────────────────────────────────────────────────────────────┘

Response:
  {
    teacher: { id, name, subjects },
    classes: [
      { id: 10, name: "CE6-A", students: 30 },
      { id: 11, name: "CE5-B", students: 28 }
    ],
    tarlGroups: [
      { 
        classId: 10,
        groups: [
          { type: "RENFORCEMENT", count: 10, avgScore: 42 },
          { type: "STANDARD", count: 12, avgScore: 73 },
          { type: "APPROFONDISSEMENT", count: 8, avgScore: 91 }
        ]
      }
    ],
    stats: {
      totalStudents: 58,
      testsCompleted: 156,
      avgClassScore: 72.5
    },
    recommendations: [...]
  }
```

---

## 📱 RESPONSIVE DESIGN

```
┌─────────────────────────────────────────────────────────────────────────┐
│                         RESPONSIVE BREAKPOINTS                           │
└─────────────────────────────────────────────────────────────────────────┘

Mobile (< 640px):
  ┌─────────┐
  │ ☰  TARL │
  ├─────────┤
  │         │
  │  [Card] │
  │         │
  │  [Card] │
  │         │
  │  [Card] │
  │         │
  └─────────┘
  - Menu hamburger
  - Cartes empilées
  - 1 colonne
  - Touch optimisé

Tablet (640px - 1024px):
  ┌─────────────────────┐
  │ ☰  TARL    Profile  │
  ├─────────────────────┤
  │                     │
  │  [Card]    [Card]   │
  │                     │
  │  [Card]    [Card]   │
  │                     │
  └─────────────────────┘
  - Navigation collapsible
  - 2 colonnes
  - Grille adaptative

Desktop (> 1024px):
  ┌──────────────────────────────────────┐
  │ Sidebar │  TARL Dashboard   Profile  │
  ├─────────┴──────────────────────────┬─┤
  │                                     │ │
  │  [Card]   [Card]   [Card]   [Card] │ │
  │                                     │ │
  │  [Graph]          [Stats]          │ │
  │                                     │ │
  └─────────────────────────────────────┴─┘
  - Sidebar permanente
  - Multi-colonnes
  - Graphiques larges
  - Vue complète
```

---

**Document créé le:** 15 Octobre 2025  
**Version:** 1.0  
**Complément de:** RAPPORT_DESIGN_PLATEFORME_DETAILLE.md

