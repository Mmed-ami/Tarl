# CHAPITRE 3 : ANALYSE FONCTIONNELLE ET CONCEPTION

## PARTIE 2 : MODÉLISATION UML

---

## 3.4 Modélisation UML

La modélisation UML (Unified Modeling Language) permet de représenter visuellement la structure et le comportement du système. Nous utilisons quatre types de diagrammes :
1. **Diagrammes de cas d'utilisation** : Interactions acteurs ↔ système
2. **Diagrammes de classes** : Structure statique (entités, relations)
3. **Diagrammes de séquence** : Interactions dynamiques (flux de messages)
4. **Diagrammes d'activité** : Processus métier (workflow)

---

### 3.4.1 Diagramme de Cas d'Utilisation Global

Le diagramme de cas d'utilisation représente les fonctionnalités du système du point de vue des acteurs.

#### A. Diagramme Global (Représentation Textuelle)

```
┌────────────────────────────────────────────────────────────────────┐
│              PLATEFORME TARL - CAS D'UTILISATION                   │
└────────────────────────────────────────────────────────────────────┘

ACTEURS:
  🧒 Élève
  👨‍🏫 Enseignant
  🏫 Directeur
  ⚙️  Administrateur

┌─────────────────────────────────────────────────────────────────────┐
│                     SYSTÈME PLATEFORME TARL                          │
│                                                                      │
│  MODULE AUTHENTIFICATION                                            │
│  ├─ (🧒👨‍🏫🏫⚙️) Se connecter                                     │
│  ├─ (🧒👨‍🏫🏫⚙️) Gérer son profil                                 │
│  └─ (🧒👨‍🏫🏫⚙️) Se déconnecter                                   │
│                                                                      │
│  MODULE TESTS DE POSITIONNEMENT                                     │
│  ├─ (🧒) Passer un test de positionnement                           │
│  ├─ (🧒) Consulter ses résultats                                    │
│  ├─ (👨‍🏫) Créer/Programmer un test                                │
│  ├─ (👨‍🏫) Lancer un test                                          │
│  ├─ (👨‍🏫) Suivre la passation en temps réel                       │
│  ├─ (👨‍🏫) Consulter les résultats de classe                       │
│  └─ (⚙️) Gérer la banque de questions                              │
│                                                                      │
│  MODULE GROUPES TARL                                                │
│  ├─ (👨‍🏫) Déclencher l'analyse IA                                 │
│  ├─ (👨‍🏫) Visualiser les groupes proposés                         │
│  ├─ (👨‍🏫) Modifier les groupes manuellement                       │
│  ├─ (👨‍🏫) Valider les groupes                                     │
│  └─ (👨‍🏫) Exporter les groupes (PDF)                              │
│                                                                      │
│  MODULE RECOMMANDATION DE CONTENUS                                  │
│  ├─ (👨‍🏫) Consulter les recommandations IA                        │
│  ├─ (👨‍🏫) Accepter/Rejeter une recommandation                     │
│  ├─ (👨‍🏫) Assigner un contenu à un groupe/élève                   │
│  └─ (⚙️) Gérer le catalogue de contenus                            │
│                                                                      │
│  MODULE SUIVI ET ANALYTICS                                          │
│  ├─ (🧒) Visualiser son profil de compétences                       │
│  ├─ (🧒) Consulter son historique de tests                          │
│  ├─ (👨‍🏫) Consulter le dashboard de classe                        │
│  ├─ (👨‍🏫) Voir le profil détaillé d'un élève                      │
│  ├─ (👨‍🏫) Recevoir des alertes (élèves en difficulté)             │
│  ├─ (👨‍🏫) Générer des rapports                                    │
│  ├─ (🏫) Consulter le dashboard d'établissement                     │
│  ├─ (🏫) Comparer les classes                                       │
│  └─ (⚙️) Consulter les statistiques globales                       │
│                                                                      │
│  MODULE GAMIFICATION                                                │
│  ├─ (🧒) Visualiser ses points XP et niveau                         │
│  ├─ (🧒) Voir ses badges débloqués                                  │
│  ├─ (🧒) Consulter les défis en cours                               │
│  └─ (🧒) Visualiser le classement (optionnel)                       │
│                                                                      │
│  MODULE GESTION ADMINISTRATIVE                                      │
│  ├─ (🏫) Créer/Gérer des classes                                    │
│  ├─ (🏫) Créer/Gérer des comptes enseignants                        │
│  ├─ (🏫) Créer/Gérer des comptes élèves                             │
│  ├─ (⚙️) Créer/Gérer des établissements                            │
│  ├─ (⚙️) Créer/Gérer des comptes directeurs                         │
│  └─ (⚙️) Configurer les paramètres IA                              │
│                                                                      │
└─────────────────────────────────────────────────────────────────────┘

RELATIONS <<include>> (Dépendances):
  - "Passer un test" <<include>> "S'authentifier"
  - "Créer un test" <<include>> "Sélectionner des questions"
  - "Déclencher analyse IA" <<include>> "Vérifier que tests sont complétés"

RELATIONS <<extend>> (Extensions optionnelles):
  - "Modifier les groupes manuellement" <<extend>> "Visualiser les groupes proposés"
  - "Assigner un contenu" <<extend>> "Consulter les recommandations IA"
```

#### B. Cas d'Utilisation Détaillé : "Passer un Test de Positionnement"

**Nom** : Passer un test de positionnement

**Acteur Principal** : Élève

**Acteurs Secondaires** : Assessment Service, AI Service

**Préconditions** :
- L'élève est authentifié
- Un test est disponible (statut ACTIF, dates valides)
- L'élève n'a pas déjà complété ce test

**Déclencheur** : L'élève clique sur "Commencer le test" depuis son dashboard

**Scénario Principal** :
1. Le système affiche les instructions du test (titre, durée, nombre de questions)
2. L'élève clique sur "Commencer"
3. Le système crée une session de test (`PlacementTestSession`)
4. Le système affiche la première question
5. L'élève lit la question et sélectionne/saisit sa réponse
6. L'élève clique sur "Suivant"
7. Le système enregistre la réponse (`StudentAnswer`) avec horodatage
8. **Répéter les étapes 4-7** pour les 20-30 questions
9. L'élève clique sur "Terminer le test"
10. Le système affiche un écran de confirmation : "Es-tu sûr ? Tu ne pourras plus modifier tes réponses."
11. L'élève confirme
12. Le système lance la correction automatique :
    a. Vérifier chaque réponse
    b. Calculer les points obtenus
    c. Calculer les scores par axe
    d. Déterminer le niveau TARL
13. Le système appelle l'AI Service pour générer un feedback personnalisé
14. Le système enregistre le résultat (`PlacementTestResult`)
15. Le système affiche les résultats à l'élève :
    - Score global
    - Scores par axe (graphique radar)
    - Niveau TARL obtenu
    - Feedback personnalisé
    - Badges débloqués (si applicable)
16. L'élève peut consulter les questions et voir ses erreurs

**Scénarios Alternatifs** :
- **A1** : L'élève quitte le test avant de le terminer
  - Le système sauvegarde les réponses déjà données
  - La session passe en statut `IN_PROGRESS`
  - L'élève peut reprendre le test plus tard à partir de la dernière question répondue
- **A2** : Le temps imparti est écoulé
  - Le système soumet automatiquement le test
  - Seules les questions répondues sont corrigées
- **A3** : Problème de connexion pendant le test
  - Le système a sauvegardé les réponses jusqu'à la dernière question validée
  - L'élève peut reprendre le test à sa reconnexion

**Postconditions** :
- Un résultat de test est enregistré
- L'élève connaît son niveau TARL
- L'enseignant voit le résultat dans son dashboard
- Les données sont disponibles pour le clustering IA

---

### 3.4.2 Diagramme de Classes

Le diagramme de classes représente la structure statique du système : les classes (entités), leurs attributs, et leurs relations.

#### A. Diagramme de Classes Simplifié (Domaine Métier)

```
┌─────────────────────────┐
│       User              │
├─────────────────────────┤
│ - id: Long              │
│ - username: String      │
│ - password: String      │
│ - firstName: String     │
│ - lastName: String      │
│ - email: String         │
│ - role: UserRole        │
│ - createdAt: DateTime   │
├─────────────────────────┤
│ + authenticate()        │
│ + hasPermission()       │
└────────┬────────────────┘
         │
         │ <<extends>>
         ├──────────────────┬──────────────────┬──────────────────┐
         │                  │                  │                  │
┌────────▼────────┐  ┌──────▼──────┐  ┌───────▼──────┐  ┌────────▼────────┐
│    Student      │  │  Teacher     │  │  Director    │  │ Administrator   │
├─────────────────┤  ├──────────────┤  ├──────────────┤  ├─────────────────┤
│ - dateOfBirth   │  │ - expertise  │  │ - school     │  │ - permissions   │
│ - class         │  │ - classes    │  │              │  │                 │
│ - tarlLevel     │  │              │  │              │  │                 │
│ - xpPoints      │  │              │  │              │  │                 │
└─────────────────┘  └──────────────┘  └──────────────┘  └─────────────────┘
         │                  │                  │
         │ 0..*        0..* │             0..* │
         │                  │                  │
         ▼                  ▼                  ▼
┌──────────────────────────────────────────────────────┐
│                  SchoolClass                          │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - level: EducationLevel (CE1-CE6)                     │
│ - section: String                                     │
│ - school: School                                      │
│ - teacher: Teacher                                    │
│ - students: List<Student>                             │
│ - year: String                                        │
└───────────────────────┬──────────────────────────────┘
                        │ 1
                        │
                        │ 0..*
                        ▼
┌──────────────────────────────────────────────────────┐
│              PlacementTest                            │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - title: String                                       │
│ - class: SchoolClass                                  │
│ - creator: User                                       │
│ - openingDate: DateTime                               │
│ - closingDate: DateTime                               │
│ - durationMinutes: Integer                            │
│ - status: TestStatus                                  │
│ - questions: List<PlacementQuestion>                  │
├──────────────────────────────────────────────────────┤
│ + launch()                                            │
│ + close()                                             │
│ + getStatistics()                                     │
└───────────────────────┬──────────────────────────────┘
                        │ 1
                        │
                        │ 0..*
                        ▼
┌──────────────────────────────────────────────────────┐
│            PlacementQuestion                          │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - test: PlacementTest                                 │
│ - axis: MathAxis                                      │
│ - level: String (CE1-CE6)                             │
│ - tarlLevel: TarlLevel                                │
│ - difficulty: Difficulty                              │
│ - type: QuestionType                                  │
│ - questionText: String                                │
│ - optionsJson: String                                 │
│ - correctAnswerJson: String                           │
│ - points: Integer                                     │
│ - estimatedTimeSeconds: Integer                       │
│ - explanation: String                                 │
│ - orderIndex: Integer                                 │
├──────────────────────────────────────────────────────┤
│ + checkAnswer(studentAnswer): Boolean                 │
└──────────────────────────────────────────────────────┘
                        │ 1
                        │
                        │ 0..*
                        ▼
┌──────────────────────────────────────────────────────┐
│         PlacementTestSession                          │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - student: Student                                    │
│ - test: PlacementTest                                 │
│ - startedAt: DateTime                                 │
│ - completedAt: DateTime                               │
│ - status: SessionStatus                               │
│ - currentQuestionIndex: Integer                       │
│ - answers: List<StudentAnswer>                        │
├──────────────────────────────────────────────────────┤
│ + start()                                             │
│ + submitAnswer(questionId, answer)                    │
│ + complete()                                          │
│ + calculateResult(): PlacementTestResult              │
└───────────────────────┬──────────────────────────────┘
                        │ 1
                        │
                        │ 0..1
                        ▼
┌──────────────────────────────────────────────────────┐
│          PlacementTestResult                          │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - student: Student                                    │
│ - test: PlacementTest                                 │
│ - session: PlacementTestSession                       │
│ - totalScore: Float                                   │
│ - scoreNumeration: Float                              │
│ - scoreCalcul: Float                                  │
│ - scoreMesures: Float                                 │
│ - scoreGeometrie: Float                               │
│ - scoreDonnees: Float                                 │
│ - scoreProblemes: Float                               │
│ - tarlLevelObtained: TarlLevel                        │
│ - totalTimeSeconds: Integer                           │
│ - feedback: String                                    │
│ - completedAt: DateTime                               │
├──────────────────────────────────────────────────────┤
│ + getTarlLevel(): TarlLevel                           │
│ + getWeakAxes(): List<MathAxis>                       │
│ + getStrongAxes(): List<MathAxis>                     │
└──────────────────────────────────────────────────────┘
                        │ 0..*
                        │
                        │ 1
                        ▼
┌──────────────────────────────────────────────────────┐
│               TarlGroup                               │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - class: SchoolClass                                  │
│ - name: String                                        │
│ - tarlLevel: TarlLevel                                │
│ - members: List<Student>                              │
│ - centroid: JSON (vecteur features)                   │
│ - createdAt: DateTime                                 │
│ - validatedBy: Teacher                                │
├──────────────────────────────────────────────────────┤
│ + addStudent(student)                                 │
│ + removeStudent(student)                              │
│ + getProfile(): GroupProfile                          │
└──────────────────────────────────────────────────────┘
                        │ 1
                        │
                        │ 0..*
                        ▼
┌──────────────────────────────────────────────────────┐
│          ContentRecommendation                        │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - group: TarlGroup                                    │
│ - content: PedagogicalContent                         │
│ - recommendationScore: Float                          │
│ - explanation: String                                 │
│ - status: RecommendationStatus                        │
│ - generatedAt: DateTime                               │
│ - reviewedBy: Teacher                                 │
│ - reviewedAt: DateTime                                │
├──────────────────────────────────────────────────────┤
│ + accept()                                            │
│ + reject()                                            │
└──────────────────────────────────────────────────────┘
                        │ 0..*
                        │
                        │ 1
                        ▼
┌──────────────────────────────────────────────────────┐
│         PedagogicalContent                            │
├──────────────────────────────────────────────────────┤
│ - id: Long                                            │
│ - title: String                                       │
│ - description: String                                 │
│ - type: ContentType                                   │
│ - targetAxis: MathAxis                                │
│ - targetLevel: TarlLevel                              │
│ - difficulty: Difficulty                              │
│ - contentUrl: String                                  │
│ - estimatedDurationMinutes: Integer                   │
│ - author: User                                        │
│ - status: ContentStatus                               │
├──────────────────────────────────────────────────────┤
│ + assign(group/student)                               │
└──────────────────────────────────────────────────────┘
```

#### B. Énumérations (Enums)

```java
public enum UserRole {
    ADMIN,
    DIRECTOR,
    TEACHER,
    STUDENT
}

public enum EducationLevel {
    CE1, CE2, CE3, CE4, CE5, CE6
}

public enum MathAxis {
    NUMERATION,          // Numération et Sens du Nombre
    CALCUL,              // Calculs Opératoires
    MESURES,             // Mesures et Grandeurs
    GEOMETRIE,           // Géométrie
    DONNEES,             // Organisation et Gestion de Données
    PROBLEMES            // Résolution de Problèmes
}

public enum TarlLevel {
    DEBUTANT,            // Niveau 1
    INTERMEDIAIRE,       // Niveau 2
    AVANCE,              // Niveau 3
    EXCELLENT            // Niveau 4
}

public enum Difficulty {
    EASY,
    MEDIUM,
    HARD
}

public enum QuestionType {
    MCQ,                 // Multiple Choice Question
    FILL_BLANK,          // Texte à trous
    DRAG_DROP,           // Glisser-déposer
    ASSOCIATION,         // Association
    SHORT_ANSWER,        // Réponse courte
    TRUE_FALSE           // Vrai/Faux
}

public enum TestStatus {
    DRAFT,               // Brouillon
    ACTIVE,              // Actif (élèves peuvent le passer)
    CLOSED               // Fermé
}

public enum SessionStatus {
    IN_PROGRESS,         // En cours
    COMPLETED,           // Terminé
    ABANDONED            // Abandonné
}

public enum ContentType {
    LESSON,              // Cours
    EXERCISE,            // Exercice
    VIDEO,               // Vidéo
    GAME,                // Jeu éducatif
    QUIZ                 // Quiz
}

public enum RecommendationStatus {
    PENDING,             // En attente de validation enseignant
    ACCEPTED,            // Acceptée
    REJECTED             // Rejetée
}
```

---

### 3.4.3 Diagrammes de Séquence

Les diagrammes de séquence montrent les interactions entre objets dans un ordre chronologique.

#### A. Séquence : "Élève Passe un Test de Positionnement"

```
Acteurs/Objets:
  - Élève
  - Frontend (React)
  - Gateway Service
  - User Service
  - Assessment Service
  - AI Service
  - PostgreSQL

┌────────┐  ┌──────────┐  ┌─────────┐  ┌──────────┐  ┌──────────────┐  ┌───────────┐  ┌──────────┐
│ Élève  │  │ Frontend │  │ Gateway │  │   User   │  │ Assessment   │  │    AI     │  │PostgreSQL│
│        │  │          │  │ Service │  │ Service  │  │  Service     │  │ Service   │  │          │
└───┬────┘  └────┬─────┘  └────┬────┘  └────┬─────┘  └──────┬───────┘  └─────┬─────┘  └────┬─────┘
    │            │              │             │                │                │             │
    │ 1. Clic    │              │             │                │                │             │
    │ "Commencer"│              │             │                │                │             │
    │───────────>│              │             │                │                │             │
    │            │              │             │                │                │             │
    │            │ 2. GET /api/tests/{id}/start (JWT)         │                │             │
    │            │─────────────>│             │                │                │             │
    │            │              │             │                │                │             │
    │            │              │ 3. Validate JWT             │                │             │
    │            │              │────────────>│                │                │             │
    │            │              │<────────────│                │                │             │
    │            │              │             │                │                │             │
    │            │              │ 4. POST /internal/tests/{id}/start           │             │
    │            │              │─────────────────────────────>│                │             │
    │            │              │             │                │                │             │
    │            │              │             │                │ 5. INSERT session            │
    │            │              │             │                │───────────────────────────>  │
    │            │              │             │                │<──────────────────────────   │
    │            │              │             │                │                │             │
    │            │              │             │                │ 6. SELECT questions          │
    │            │              │             │                │───────────────────────────>  │
    │            │              │             │                │<──────────────────────────   │
    │            │              │<─────────────────────────────│                │             │
    │            │<─────────────│             │                │                │             │
    │            │              │             │                │                │             │
    │            │ 7. Affiche   │             │                │                │             │
    │            │   questions  │             │                │                │             │
    │<───────────│              │             │                │                │             │
    │            │              │             │                │                │             │
    │ 8. Répond  │              │             │                │                │             │
    │   questions│              │             │                │                │             │
    │──────────> │              │             │                │                │             │
    │            │              │             │                │                │             │
    │            │ 9. POST /api/tests/sessions/{id}/answers   │                │             │
    │            │─────────────>│─────────────────────────────>│                │             │
    │            │              │             │                │ 10. INSERT answer            │
    │            │              │             │                │───────────────────────────>  │
    │            │              │             │                │<──────────────────────────   │
    │            │              │<─────────────────────────────│                │             │
    │            │<─────────────│             │                │                │             │
    │            │              │             │                │                │             │
    │ [Répéter 8-10 pour chaque question]                      │                │             │
    │            │              │             │                │                │             │
    │ 11. Clic   │              │             │                │                │             │
    │  "Terminer"│              │             │                │                │             │
    │──────────> │              │             │                │                │             │
    │            │              │             │                │                │             │
    │            │ 12. POST /api/tests/sessions/{id}/complete  │                │             │
    │            │─────────────>│─────────────────────────────>│                │             │
    │            │              │             │                │                │             │
    │            │              │             │                │ 13. Correction automatique   │
    │            │              │             │                │ (calcul scores)              │
    │            │              │             │                │                │             │
    │            │              │             │                │ 14. POST /ml/feedback/generate│
    │            │              │             │                │───────────────>│             │
    │            │              │             │                │                │             │
    │            │              │             │                │                │ 15. Génère  │
    │            │              │             │                │                │    feedback │
    │            │              │             │                │<───────────────│             │
    │            │              │             │                │                │             │
    │            │              │             │                │ 16. INSERT result            │
    │            │              │             │                │───────────────────────────>  │
    │            │              │             │                │<──────────────────────────   │
    │            │              │<─────────────────────────────│                │             │
    │            │<─────────────│             │                │                │             │
    │            │              │             │                │                │             │
    │            │ 17. Affiche  │             │                │                │             │
    │            │   résultats  │             │                │                │             │
    │<───────────│              │             │                │                │             │
    │            │              │             │                │                │             │
```

**Durée estimée** : 40-50 secondes (dont 5-10s pour l'IA)

#### B. Séquence : "Enseignant Forme des Groupes TARL via IA"

```
Acteurs/Objets:
  - Enseignant
  - Frontend
  - Gateway Service
  - Assessment Service
  - AI Service

┌──────────┐  ┌──────────┐  ┌─────────┐  ┌──────────────┐  ┌───────────┐
│Enseignant│  │ Frontend │  │ Gateway │  │ Assessment   │  │    AI     │
│          │  │          │  │ Service │  │  Service     │  │ Service   │
└────┬─────┘  └────┬─────┘  └────┬────┘  └──────┬───────┘  └─────┬─────┘
     │             │              │               │                │
     │ 1. Clic     │              │               │                │
     │ "Relancer   │              │               │                │
     │ Analyse IA" │              │               │                │
     │────────────>│              │               │                │
     │             │              │               │                │
     │             │ 2. POST /api/ai/clustering/analyze           │
     │             │    { classId, testId }       │                │
     │             │─────────────>│               │                │
     │             │              │               │                │
     │             │              │ 3. GET /internal/classes/{id}/results
     │             │              │──────────────>│                │
     │             │              │               │                │
     │             │              │               │ 4. SELECT students, results
     │             │              │               │ FROM database  │
     │             │              │<──────────────│                │
     │             │              │               │                │
     │             │              │ 5. POST /ml/clustering/kmeans  │
     │             │              │    { vectors, k=4 }            │
     │             │              │───────────────────────────────>│
     │             │              │               │                │
     │             │              │               │                │ 6. K-Means
     │             │              │               │                │ Algorithm
     │             │              │               │                │
     │             │              │               │                │ 7. Validate
     │             │              │               │                │ (Silhouette)
     │             │              │               │                │
     │             │              │<───────────────────────────────│
     │             │              │ { labels, centroids, metrics } │
     │             │              │               │                │
     │             │              │ 8. Interpret clusters          │
     │             │              │    Map to TARL levels          │
     │             │              │               │                │
     │             │              │ 9. CREATE TarlGroup entities   │
     │             │              │    ASSIGN students to groups   │
     │             │              │──────────────>│                │
     │             │              │<──────────────│                │
     │             │              │               │                │
     │             │<─────────────│               │                │
     │             │ { groups, metrics }          │                │
     │<────────────│              │               │                │
     │             │              │               │                │
     │ 10. Affiche │              │               │                │
     │   groupes   │              │               │                │
     │<────────────│              │               │                │
     │             │              │               │                │
     │ 11. Valide/ │              │               │                │
     │   Modifie   │              │               │                │
     │────────────>│              │               │                │
     │             │              │               │                │
     │             │ 12. PUT /api/groups/{id}/validate           │
     │             │─────────────>│──────────────>│                │
     │             │              │<──────────────│                │
     │             │<─────────────│               │                │
     │             │              │               │                │
```

**Durée estimée** : 20-30 secondes pour une classe de 30 élèves

---

### 3.4.4 Diagramme d'Activité du Processus TARL

Le diagramme d'activité modélise le workflow du processus TARL complet, de l'évaluation initiale à la progression.

```
                         ┌──────────────────┐
                         │  DÉBUT DU        │
                         │  PROCESSUS TARL  │
                         └────────┬─────────┘
                                  │
                                  ▼
                        ┌──────────────────────┐
                        │ Élève inscrit dans   │
                        │ une classe           │
                        └────────┬─────────────┘
                                 │
                                 ▼
                 ╔═══════════════════════════════════╗
                 ║  PHASE 1: ÉVALUATION INITIALE     ║
                 ╚═══════════════════════════════════╝
                                 │
                   ┌─────────────▼──────────────┐
                   │ Enseignant programme un    │
                   │ test de positionnement     │
                   └─────────────┬──────────────┘
                                 │
                   ┌─────────────▼──────────────┐
                   │ Enseignant lance le test   │
                   │ (statut → ACTIF)           │
                   └─────────────┬──────────────┘
                                 │
                   ┌─────────────▼──────────────┐
                   │ Élève reçoit notification  │
                   └─────────────┬──────────────┘
                                 │
                   ┌─────────────▼──────────────┐
                   │ Élève passe le test        │
                   │ (20-30 questions, 40 min)  │
                   └─────────────┬──────────────┘
                                 │
                   ┌─────────────▼──────────────┐
                   │ Correction automatique     │
                   │ + Calcul scores par axe    │
                   └─────────────┬──────────────┘
                                 │
                   ┌─────────────▼──────────────┐
                   │ IA génère feedback         │
                   │ personnalisé               │
                   └─────────────┬──────────────┘
                                 │
                   ┌─────────────▼──────────────┐
                   │ Résultat affiché à l'élève │
                   │ et à l'enseignant          │
                   └─────────────┬──────────────┘
                                 │
                                 ▼
                 ╔═══════════════════════════════════╗
                 ║ PHASE 2: FORMATION DES GROUPES    ║
                 ╚═══════════════════════════════════╝
                                 │
                ┌────────────────▼────────────────┐
                │ Tous les élèves ont-ils passé   │
                │ le test ?                        │
                └────┬──────────────────┬──────────┘
                     │ Non              │ Oui
                     │                  │
                     ▼                  ▼
              ┌─────────────┐    ┌────────────────────┐
              │ Attendre    │    │ Enseignant déclenche│
              │             │    │ "Analyse IA"        │
              └─────────────┘    └─────────┬───────────┘
                                           │
                             ┌─────────────▼──────────────┐
                             │ Assessment Service         │
                             │ récupère résultats élèves  │
                             └─────────────┬──────────────┘
                                           │
                             ┌─────────────▼──────────────┐
                             │ Appel AI Service:          │
                             │ K-Means Clustering (k=4)   │
                             └─────────────┬──────────────┘
                                           │
                             ┌─────────────▼──────────────┐
                             │ AI calcule clusters        │
                             │ + métriques (silhouette)   │
                             └─────────────┬──────────────┘
                                           │
                             ┌─────────────▼──────────────┐
                             │ Interprétation clusters:   │
                             │ Attribution niveaux TARL   │
                             └─────────────┬──────────────┘
                                           │
                             ┌─────────────▼──────────────┐
                             │ Création 4 groupes TARL    │
                             │ + Affectation élèves       │
                             └─────────────┬──────────────┘
                                           │
                             ┌─────────────▼──────────────┐
                             │ Enseignant visualise       │
                             │ les groupes proposés       │
                             └─────────────┬──────────────┘
                                           │
                                ┌──────────▼─────────┐
                                │ Enseignant         │
                                │ valide/modifie ?   │
                                └──┬──────────┬──────┘
                                   │ Modifie  │ Valide
                                   │          │
                    ┌──────────────▼───┐      │
                    │ Ajustements      │      │
                    │ manuels          │      │
                    └──────────────┬───┘      │
                                   │          │
                                   └────┬─────┘
                                        │
                             ┌──────────▼──────────────┐
                             │ Groupes TARL validés    │
                             └──────────┬──────────────┘
                                        │
                                        ▼
                 ╔═══════════════════════════════════════╗
                 ║ PHASE 3: RECOMMANDATION DE CONTENUS   ║
                 ╚═══════════════════════════════════════╝
                                        │
                          ┌─────────────▼──────────────┐
                          │ Pour chaque groupe:        │
                          │ AI recommande contenus     │
                          └─────────────┬──────────────┘
                                        │
                          ┌─────────────▼──────────────┐
                          │ Système de recommandation  │
                          │ hybride (collaborative +   │
                          │ content-based)             │
                          └─────────────┬──────────────┘
                                        │
                          ┌─────────────▼──────────────┐
                          │ Top 10 contenus par groupe │
                          │ + explications             │
                          └─────────────┬──────────────┘
                                        │
                          ┌─────────────▼──────────────┐
                          │ Enseignant examine         │
                          │ recommandations            │
                          └─────────────┬──────────────┘
                                        │
                             ┌──────────▼─────────┐
                             │ Accepte ?          │
                             └──┬──────────┬──────┘
                                │ Oui      │ Non
                                │          │
                                │    ┌─────▼────────┐
                                │    │ Rejette ou   │
                                │    │ choisit autre│
                                │    └─────┬────────┘
                                │          │
                                └────┬─────┘
                                     │
                       ┌─────────────▼──────────────┐
                       │ Contenus assignés aux      │
                       │ groupes                    │
                       └─────────────┬──────────────┘
                                     │
                                     ▼
                 ╔═══════════════════════════════════════╗
                 ║   PHASE 4: APPRENTISSAGE              ║
                 ╚═══════════════════════════════════════╝
                                     │
                       ┌─────────────▼──────────────┐
                       │ Séances TARL en classe     │
                       │ (groupes homogènes)        │
                       └─────────────┬──────────────┘
                                     │
                       ┌─────────────▼──────────────┐
                       │ Élèves travaillent sur     │
                       │ contenus adaptés           │
                       └─────────────┬──────────────┘
                                     │
                       ┌─────────────▼──────────────┐
                       │ Exercices, activités       │
                       │ (plateforme ou papier)     │
                       └─────────────┬──────────────┘
                                     │
                       ┌─────────────▼──────────────┐
                       │ Tracking de progression    │
                       │ (temps, taux de réussite)  │
                       └─────────────┬──────────────┘
                                     │
                                     ▼
                 ╔═══════════════════════════════════════╗
                 ║ PHASE 5: RÉÉVALUATION                 ║
                 ╚═══════════════════════════════════════╝
                                     │
                        ┌────────────▼───────────┐
                        │ Après 3-4 semaines ou  │
                        │ seuil de progression   │
                        │ atteint                │
                        └────────────┬───────────┘
                                     │
                        ┌────────────▼───────────┐
                        │ Nouveau test de        │
                        │ positionnement         │
                        └────────────┬───────────┘
                                     │
                        ┌────────────▼───────────┐
                        │ Nouveaux résultats     │
                        └────────────┬───────────┘
                                     │
                             ┌───────▼──────┐
                             │ Progression ? │
                             └───┬──────┬───┘
                                 │ Oui  │ Non
                                 │      │
                  ┌──────────────▼──┐   │
                  │ Changement de   │   │
                  │ groupe TARL     │   │
                  │ (niveau ↑)      │   │
                  └──────────────┬──┘   │
                                 │      │
                                 │  ┌───▼─────────────┐
                                 │  │ Reste dans le   │
                                 │  │ même groupe     │
                                 │  │ + Renforcement  │
                                 │  └───┬─────────────┘
                                 │      │
                                 └───┬──┘
                                     │
                                     │
                        ┌────────────▼───────────┐
                        │ Nouvelle formation de  │
                        │ groupes (retour Phase 2)│
                        └────────────────────────┘
                                     │
                              [Cycle Continue]
```

---

**[FIN DE LA PARTIE 2 - MODÉLISATION UML]**

*La suite du Chapitre 3 (Conception technique, Modèle de données, Algorithmes IA) sera dans la Partie 3.*

---


