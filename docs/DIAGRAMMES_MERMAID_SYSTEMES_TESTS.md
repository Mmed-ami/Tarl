# 🎨 DIAGRAMMES MERMAID - SYSTÈMES DE TESTS

## 📊 Diagrammes Entité-Relations Complets

### 1️⃣ SYSTÈME DE PLACEMENT (8 Tables)

```mermaid
erDiagram
    PLACEMENT_TESTS ||--o{ PLACEMENT_TEST_DOMAINS : "a des domaines"
    PLACEMENT_TESTS ||--o{ PLACEMENT_TEST_OBJECTIVES : "a des objectifs"
    PLACEMENT_TESTS ||--o{ PLACEMENT_TEST_QUESTIONS : "contient"
    PLACEMENT_TESTS ||--o{ PLACEMENT_TEST_SESSIONS : "génère"
    
    PLACEMENT_TEST_OBJECTIVES ||--o{ PLACEMENT_TEST_QUESTIONS : "contient"
    
    PLACEMENT_TEST_SESSIONS ||--o{ PLACEMENT_TEST_RESULTS : "produit"
    PLACEMENT_TEST_SESSIONS ||--o{ PLACEMENT_TEST_DOMAIN_SCORES : "génère"
    PLACEMENT_TEST_SESSIONS ||--o{ STUDENT_PLACEMENT_LEVELS : "détermine"
    
    STUDENTS ||--o{ PLACEMENT_TEST_SESSIONS : "passe"
    STUDENTS ||--o{ STUDENT_PLACEMENT_LEVELS : "a des niveaux"

    PLACEMENT_TESTS {
        bigint id PK
        varchar subject "maths, arabe, français"
        varchar level "pre_bases, debutant, etc"
        varchar level_display_name
        text description
        int duration_minutes
        int max_questions
        decimal passing_threshold
        int objectives_count
        boolean is_active
        timestamp created_at
        timestamp updated_at
    }
    
    PLACEMENT_TEST_DOMAINS {
        bigint id PK
        bigint test_id FK
        varchar domain_name "numération, calcul, etc"
        varchar domain_name_ar
        text description
        int question_count
        decimal weight_percentage
        int display_order
        timestamp created_at
        timestamp updated_at
    }
    
    PLACEMENT_TEST_OBJECTIVES {
        bigint id PK
        bigint test_id FK
        int objective_number
        varchar title
        text description
        int questions_count
        decimal passing_threshold
        timestamp created_at
        timestamp updated_at
    }
    
    PLACEMENT_TEST_QUESTIONS {
        bigint id PK
        bigint test_id FK
        bigint objective_id FK
        int question_number
        text question_text
        varchar question_type
        jsonb options
        text correct_answer
        text explanation
        varchar difficulty_level
        int time_limit_seconds
        decimal points
        timestamp created_at
        timestamp updated_at
    }
    
    PLACEMENT_TEST_SESSIONS {
        bigint id PK
        bigint student_id FK
        varchar subject
        varchar current_level
        varchar session_status
        int tests_completed
        int total_time_spent
        timestamp started_at
        timestamp completed_at
        varchar final_level
        jsonb metadata
        timestamp created_at
        timestamp updated_at
    }
    
    PLACEMENT_TEST_RESULTS {
        bigint id PK
        bigint session_id FK
        bigint test_id FK
        bigint student_id FK
        decimal score_percentage
        int total_questions
        int correct_answers
        int objectives_passed
        int objectives_failed
        varchar result_status
        int time_spent_minutes
        jsonb detailed_answers
        timestamp completed_at
        timestamp created_at
        timestamp updated_at
    }
    
    PLACEMENT_TEST_DOMAIN_SCORES {
        bigint id PK
        bigint result_id FK
        bigint domain_id FK
        bigint session_id FK
        varchar domain_name
        int questions_in_domain
        int correct_in_domain
        decimal domain_score_percentage
        varchar proficiency_level
        timestamp created_at
        timestamp updated_at
    }
    
    STUDENT_PLACEMENT_LEVELS {
        bigint id PK
        bigint student_id FK
        bigint session_id FK
        varchar subject
        varchar level
        varchar level_display_name
        boolean is_current_level
        timestamp validated_at
        timestamp created_at
        timestamp updated_at
    }
    
    STUDENTS {
        bigint id PK
        varchar name
        varchar email
    }
```

### 2️⃣ SYSTÈME H5P (2 Tables)

```mermaid
erDiagram
    TEACHERS ||--o{ TEACHER_H5P_TESTS : "crée"
    TEACHER_H5P_TESTS ||--o{ H5P_TEST_RESULTS : "génère"
    STUDENTS ||--o{ H5P_TEST_RESULTS : "passe"
    
    TEACHER_H5P_TESTS {
        bigint id PK
        bigint teacher_id FK
        varchar test_id UK "identifiant unique"
        varchar titre
        varchar titre_ar
        text description
        text description_ar
        varchar matiere "maths, francais, arabe"
        varchar matiere_ar
        varchar niveau "CE1-CE6"
        varchar h5p_file_name
        text h5p_file_path
        bigint h5p_file_size
        int nombre_questions
        int duree_minutes
        decimal passing_score
        jsonb h5p_content
        jsonb h5p_metadata
        boolean is_published
        boolean is_active
        int total_attempts
        decimal average_score
        timestamp created_at
        timestamp updated_at
        timestamp published_at
    }
    
    H5P_TEST_RESULTS {
        bigint id PK
        bigint test_id FK
        bigint student_id FK
        decimal score_obtained
        decimal score_percentage
        int time_spent_minutes
        jsonb responses
        varchar status "completed, in_progress"
        int attempt_number
        timestamp started_at
        timestamp completed_at
        timestamp created_at
        timestamp updated_at
    }
    
    TEACHERS {
        bigint id PK
        varchar name
        varchar email
    }
    
    STUDENTS {
        bigint id PK
        varchar name
        varchar email
    }
```

---

## 🔄 Diagrammes de Flux

### Flux du Test de Placement (Adaptatif)

```mermaid
flowchart TD
    Start([Élève s'inscrit]) --> CreateSession[Créer Session<br/>placement_test_sessions]
    CreateSession --> SetInitialLevel[Définir niveau initial:<br/>DEBUTANT]
    
    SetInitialLevel --> LoadTest[Charger Test<br/>depuis placement_tests]
    LoadTest --> LoadQuestions[Charger Questions<br/>placement_test_questions]
    
    LoadQuestions --> StudentAnswers{Élève répond<br/>aux questions}
    
    StudentAnswers --> CalculateScore[Calculer Score]
    CalculateScore --> SaveResults[Sauvegarder dans<br/>placement_test_results]
    SaveResults --> SaveDomainScores[Sauvegarder dans<br/>placement_test_domain_scores]
    
    SaveDomainScores --> CheckScore{Score >= 70%<br/>ET<br/>Objectifs OK?}
    
    CheckScore -->|OUI| LevelUp[⬆️ MONTER de niveau]
    CheckScore -->|NON - 2+ échecs| LevelDown[⬇️ DESCENDRE de niveau]
    CheckScore -->|NON - acceptable| StayLevel[➡️ RESTER au niveau]
    
    LevelUp --> HasNextLevel{Niveau suivant<br/>existe?}
    HasNextLevel -->|OUI| UpdateSession[Mettre à jour session<br/>current_level]
    HasNextLevel -->|NON| Finalize
    
    UpdateSession --> LoadTest
    
    LevelDown --> HasPreviousLevel{Niveau précédent<br/>existe?}
    HasPreviousLevel -->|OUI| UpdateSession
    HasPreviousLevel -->|NON| Finalize
    
    StayLevel --> Finalize[Finaliser Session]
    
    Finalize --> SaveFinalLevel[Sauvegarder dans<br/>student_placement_levels]
    SaveFinalLevel --> End([Niveau final déterminé:<br/>CE1, CE2, CE3, CE4, CE5, CE6])
    
    style Start fill:#90EE90
    style End fill:#FFB6C1
    style LevelUp fill:#98FB98
    style LevelDown fill:#FFA07A
    style StayLevel fill:#FFD700
```

### Flux du Test H5P (Fixe)

```mermaid
flowchart TD
    Start([Enseignant crée test]) --> CreateTest[Créer Test H5P<br/>teacher_h5p_tests]
    CreateTest --> UploadContent[Upload contenu H5P<br/>fichier .h5p]
    UploadContent --> SaveMetadata[Sauvegarder métadonnées<br/>niveau, matière, etc.]
    
    SaveMetadata --> Publish{Publier?}
    Publish -->|OUI| SetPublished[is_published = true]
    Publish -->|NON| SetDraft[is_published = false]
    
    SetPublished --> WaitStudent[Attendre élèves]
    SetDraft --> WaitStudent
    
    WaitStudent --> StudentStart([Élève démarre test])
    StudentStart --> LoadH5P[Charger contenu H5P<br/>depuis teacher_h5p_tests]
    LoadH5P --> DisplayQuestions[Afficher 5 questions<br/>interactives]
    
    DisplayQuestions --> StudentAnswers[Élève répond<br/>drag-drop, QCM, etc.]
    StudentAnswers --> SubmitTest[Soumettre test]
    
    SubmitTest --> CalculateScore[Calculer score H5P]
    CalculateScore --> SaveResult[Sauvegarder dans<br/>h5p_test_results]
    
    SaveResult --> UpdateStats[Mettre à jour statistiques<br/>total_attempts, average_score]
    UpdateStats --> End([Test terminé<br/>Note affichée])
    
    style Start fill:#87CEEB
    style End fill:#FFB6C1
    style StudentStart fill:#90EE90
```

---

## 🏛️ Diagramme d'Architecture Globale

```mermaid
graph TB
    subgraph "Frontend React (Port 3001)"
        PlacementUI[Placement Test UI<br/>PlacementTestSession.jsx]
        H5PUI[H5P Test UI<br/>H5PTestsPage.jsx]
    end
    
    subgraph "Backend Spring Boot (Port 8082)"
        AssessmentService[Assessment Service]
        
        subgraph "Placement Controllers"
            PlacementController[PlacementTestController]
        end
        
        subgraph "H5P Controllers"
            H5PController[TeacherH5PController]
        end
        
        subgraph "Services"
            PlacementService[PlacementTestService<br/>Logique Adaptative]
            H5PService[TeacherH5PTestService<br/>Gestion Contenu]
        end
        
        subgraph "Repositories"
            PlacementRepo[8 Repositories Placement]
            H5PRepo[2 Repositories H5P]
        end
    end
    
    subgraph "Database PostgreSQL"
        subgraph "Placement System"
            PT[placement_tests]
            PTD[placement_test_domains]
            PTO[placement_test_objectives]
            PTQ[placement_test_questions]
            PTS[placement_test_sessions]
            PTR[placement_test_results]
            PTDS[placement_test_domain_scores]
            SPL[student_placement_levels]
        end
        
        subgraph "H5P System"
            TH5P[teacher_h5p_tests]
            H5PR[h5p_test_results]
        end
    end
    
    PlacementUI -->|HTTP REST| PlacementController
    H5PUI -->|HTTP REST| H5PController
    
    PlacementController --> PlacementService
    H5PController --> H5PService
    
    PlacementService --> PlacementRepo
    H5PService --> H5PRepo
    
    PlacementRepo --> PT
    PlacementRepo --> PTD
    PlacementRepo --> PTO
    PlacementRepo --> PTQ
    PlacementRepo --> PTS
    PlacementRepo --> PTR
    PlacementRepo --> PTDS
    PlacementRepo --> SPL
    
    H5PRepo --> TH5P
    H5PRepo --> H5PR
    
    style PlacementUI fill:#FFE4B5
    style H5PUI fill:#E0FFFF
    style PlacementService fill:#FFB6C1
    style H5PService fill:#B0E0E6
    style PT fill:#FFA07A
    style TH5P fill:#87CEEB
```

---

## 🔀 Diagramme de Décision: Quel Système Utiliser?

```mermaid
flowchart TD
    Start{Besoin<br/>d'évaluation}
    
    Start -->|Nouvel élève| Q1{Position initiale<br/>requise?}
    Start -->|Élève existant| Q2{Évaluation<br/>formative?}
    
    Q1 -->|OUI| Q3{Déterminer<br/>niveau TARL?}
    Q3 -->|OUI| Q4{Test doit<br/>s'adapter?}
    Q4 -->|OUI| UsePlacement[✅ UTILISER<br/>PLACEMENT TESTS]
    
    Q1 -->|NON| Q2
    Q3 -->|NON| Q2
    Q4 -->|NON| Q2
    
    Q2 -->|OUI| Q5{Contenu<br/>personnalisé?}
    Q5 -->|OUI| Q6{Créé par<br/>enseignant?}
    Q6 -->|OUI| Q7{Support<br/>multimédia?}
    Q7 -->|OUI ou NON| UseH5P[✅ UTILISER<br/>H5P TESTS]
    
    Q2 -->|NON| UsePlacement
    Q5 -->|NON| UsePlacement
    Q6 -->|NON| UsePlacement
    
    UsePlacement --> PlacementFeatures[
        📌 Fonctionnalités:
        • Test adaptatif
        • Algorithme progression
        • Niveau final déterminé
        • 8 tables
        • Logique complexe
    ]
    
    UseH5P --> H5PFeatures[
        📌 Fonctionnalités:
        • Test fixe
        • Contenu multimédia
        • Créé par enseignant
        • 2 tables
        • Logique simple
    ]
    
    style UsePlacement fill:#FFB6C1
    style UseH5P fill:#87CEEB
    style PlacementFeatures fill:#FFF0F5
    style H5PFeatures fill:#F0FFFF
```

---

## 📈 Diagramme de Séquence: Test de Placement Complet

```mermaid
sequenceDiagram
    participant E as Élève
    participant UI as Frontend
    participant API as PlacementTestController
    participant SVC as PlacementTestService
    participant DB as Database (8 tables)
    
    Note over E,DB: PHASE 1: Démarrage
    E->>UI: S'inscrit
    UI->>API: POST /api/placement-tests/start
    API->>SVC: startSession(studentId, "maths")
    SVC->>DB: INSERT placement_test_sessions
    SVC->>DB: SELECT placement_tests WHERE level='debutant'
    DB-->>SVC: Test Débutant
    SVC->>DB: SELECT placement_test_questions WHERE test_id=X
    DB-->>SVC: 10 questions
    SVC-->>API: Session créée + Questions
    API-->>UI: Session 123 + Test Débutant
    UI-->>E: Affiche Test 1/3
    
    Note over E,DB: PHASE 2: Passage du Test
    E->>UI: Répond aux 10 questions
    UI->>API: POST /api/placement-tests/submit
    API->>SVC: processTestResults(sessionId, answers)
    
    Note over SVC,DB: Calcul et Analyse
    SVC->>DB: INSERT placement_test_results (score: 85%)
    SVC->>DB: INSERT placement_test_domain_scores (par domaine)
    SVC->>SVC: Analyser: 85% >= 70% ✅
    SVC->>SVC: Analyser: 4/4 objectifs OK ✅
    SVC->>SVC: Décision: MONTER au niveau Intermédiaire
    
    SVC->>DB: UPDATE placement_test_sessions SET current_level='intermediaire'
    SVC->>DB: SELECT placement_tests WHERE level='intermediaire'
    DB-->>SVC: Test Intermédiaire
    SVC->>DB: SELECT placement_test_questions WHERE test_id=Y
    DB-->>SVC: 12 questions
    SVC-->>API: Continuer + Test Intermédiaire
    API-->>UI: Test suivant
    UI-->>E: Affiche Test 2/3
    
    Note over E,DB: PHASE 3: Test Intermédiaire
    E->>UI: Répond aux 12 questions
    UI->>API: POST /api/placement-tests/submit
    API->>SVC: processTestResults(sessionId, answers)
    
    SVC->>DB: INSERT placement_test_results (score: 60%)
    SVC->>DB: INSERT placement_test_domain_scores
    SVC->>SVC: Analyser: 60% < 70% ❌
    SVC->>SVC: Analyser: 2/4 objectifs échoués ❌
    SVC->>SVC: Décision: DESCENDRE au niveau Débutant
    
    SVC->>DB: UPDATE placement_test_sessions SET final_level='debutant'
    SVC->>DB: INSERT student_placement_levels (CE2)
    SVC->>DB: UPDATE placement_test_sessions SET status='completed'
    
    SVC-->>API: Niveau final: CE2
    API-->>UI: Session terminée
    UI-->>E: 🎉 Niveau déterminé: CE2
```

---

## 📈 Diagramme de Séquence: Test H5P Simple

```mermaid
sequenceDiagram
    participant T as Enseignant
    participant UI as Frontend
    participant API as TeacherH5PController
    participant SVC as TeacherH5PTestService
    participant DB as Database (2 tables)
    participant E as Élève
    
    Note over T,DB: PHASE 1: Création du Test
    T->>UI: Crée nouveau test CE6
    T->>UI: Upload fichier .h5p + métadonnées
    UI->>API: POST /api/h5p/tests/create
    API->>SVC: createTest(teacherId, testData, h5pFile)
    SVC->>SVC: Valider contenu H5P
    SVC->>SVC: Extraire métadonnées (5 questions)
    SVC->>DB: INSERT teacher_h5p_tests
    DB-->>SVC: Test ID: 456
    SVC-->>API: Test créé
    API-->>UI: Success
    UI-->>T: ✅ Test publié
    
    Note over E,DB: PHASE 2: Élève passe le test
    E->>UI: Sélectionne Test CE6 Géométrie
    UI->>API: GET /api/h5p/tests/456
    API->>SVC: getTestById(456)
    SVC->>DB: SELECT teacher_h5p_tests WHERE id=456
    DB-->>SVC: Test + h5p_content
    SVC-->>API: Test complet
    API-->>UI: Test + contenu H5P
    UI-->>E: Affiche iframe H5P interactif
    
    E->>UI: Répond aux 5 questions
    E->>UI: Soumet test
    UI->>API: POST /api/h5p/tests/456/submit
    API->>SVC: submitTestResult(456, studentId, score, responses)
    SVC->>DB: INSERT h5p_test_results
    SVC->>DB: UPDATE teacher_h5p_tests (total_attempts++, avg_score)
    DB-->>SVC: Saved
    SVC-->>API: Result saved
    API-->>UI: Success
    UI-->>E: 🎉 Score: 80% (4/5)
```

---

## 🎯 Comparaison des Architectures

```mermaid
graph LR
    subgraph "PLACEMENT SYSTEM - Complexe"
        P1[placement_tests]
        P2[placement_test_domains]
        P3[placement_test_objectives]
        P4[placement_test_questions]
        P5[placement_test_sessions]
        P6[placement_test_results]
        P7[placement_test_domain_scores]
        P8[student_placement_levels]
        
        P1 --> P2
        P1 --> P3
        P1 --> P4
        P3 --> P4
        P5 --> P6
        P5 --> P7
        P5 --> P8
        P1 --> P5
        
        Logic1[Logique Adaptative<br/>Complexe]
        
        style Logic1 fill:#FFB6C1
    end
    
    subgraph "H5P SYSTEM - Simple"
        H1[teacher_h5p_tests]
        H2[h5p_test_results]
        
        H1 --> H2
        
        Logic2[Logique Simple<br/>CRUD]
        
        style Logic2 fill:#87CEEB
    end
    
    Student[STUDENT] --> P5
    Student --> H2
    
    style P1 fill:#FFA07A
    style P2 fill:#FFA07A
    style P3 fill:#FFA07A
    style P4 fill:#FFA07A
    style P5 fill:#FFA07A
    style P6 fill:#FFA07A
    style P7 fill:#FFA07A
    style P8 fill:#FFA07A
    
    style H1 fill:#87CEEB
    style H2 fill:#87CEEB
```

---

## 📊 Statistiques et Volumétrie

```mermaid
pie title Distribution des Tables (Total: 10)
    "Placement Tests" : 8
    "H5P Tests" : 2
```

```mermaid
pie title Distribution des Colonnes (Total: 139)
    "Placement Tests (100)" : 100
    "H5P Tests (39)" : 39
```

```mermaid
graph TD
    subgraph "Volume de Données Annuel"
        P[Placement Tests]
        H[H5P Tests]
        
        P --> P1[500 sessions<br/>1 par élève/matière]
        P --> P2[1,500 résultats<br/>3 matières × 500 élèves]
        P --> P3[1,500 niveaux<br/>stockés]
        
        H --> H1[18 tests initiaux<br/>+ nouveaux par profs]
        H --> H2[50,000+ résultats<br/>évaluations continues]
        
        style P fill:#FFB6C1
        style H fill:#87CEEB
    end
```

---

## 🔐 Matrice de Permissions

```mermaid
graph TB
    subgraph "Placement Tests - Permissions Système"
        Admin1[Admin: Lecture seule]
        Teacher1[Enseignant: Lecture seule]
        Student1[Élève: Passer tests]
        System1[Système: Contrôle total]
        
        style System1 fill:#FF6B6B
    end
    
    subgraph "H5P Tests - Permissions Utilisateurs"
        Admin2[Admin: Tout]
        Teacher2[Enseignant: Créer/Modifier ses tests]
        Student2[Élève: Passer tests]
        System2[Système: Aucun contrôle]
        
        style Teacher2 fill:#4ECDC4
    end
```

---

## 📝 Résumé Visuel

```mermaid
mindmap
  root((Systèmes de Tests<br/>TARL))
    Placement Tests
      8 Tables
        Configuration
        Questions
        Sessions
        Résultats
      Adaptatif
        Algorithme
        Progression
        Régression
      Système contrôlé
      Utilisation: 1 fois
    H5P Tests
      2 Tables
        Tests
        Résultats
      Fixe
        Contenu statique
        Multimédia
      Enseignants contrôlent
      Utilisation: Multiple
    Séparation
      Objectifs différents
      Complexité asymétrique
      Évolution indépendante
      Performance optimisée
```

---

**🎯 Conclusion Visuelle**

Les diagrammes montrent clairement que les deux systèmes sont **fondamentalement différents** dans leur:
- **Structure** (8 vs 2 tables)
- **Logique** (adaptative vs fixe)
- **Contrôle** (système vs utilisateurs)
- **Usage** (unique vs multiple)

La séparation est une décision architecturale justifiée et optimale! ✅

