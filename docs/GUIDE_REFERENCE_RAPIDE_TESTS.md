# ⚡ GUIDE DE RÉFÉRENCE RAPIDE - SYSTÈMES DE TESTS

## 🎯 Quelle Table Utiliser ? (Aide-Mémoire)

### Pour les Tests de Placement

| Besoin | Table à utiliser | Exemple |
|--------|------------------|---------|
| Configurer un nouveau test TARL | `placement_tests` | Test CE3 Maths |
| Définir domaines d'évaluation | `placement_test_domains` | Numération, Calcul, Géométrie |
| Créer objectifs pédagogiques | `placement_test_objectives` | Objectif 1: Compter jusqu'à 100 |
| Ajouter des questions | `placement_test_questions` | Q: 7 + 5 = ? |
| Démarrer une session élève | `placement_test_sessions` | Session ID 123 pour Ali |
| Enregistrer résultat d'un test | `placement_test_results` | Score: 85% au test Débutant |
| Score par domaine | `placement_test_domain_scores` | Numération: 90%, Calcul: 75% |
| Niveau final de l'élève | `student_placement_levels` | Ali → CE3 en Maths |

### Pour les Tests H5P

| Besoin | Table à utiliser | Exemple |
|--------|------------------|---------|
| Créer un test H5P | `teacher_h5p_tests` | Test CE6 Géométrie par M. Bennani |
| Enregistrer résultat élève | `h5p_test_results` | Sara: 80% au test Géométrie |

---

## 🔍 Requêtes SQL Fréquentes

### Tests de Placement

```sql
-- 1. Obtenir le niveau actuel d'un élève en Maths
SELECT level, validated_at
FROM student_placement_levels
WHERE student_id = 123 
  AND subject = 'maths' 
  AND is_current_level = true;

-- 2. Voir tous les tests passés par un élève
SELECT 
    s.subject,
    s.current_level,
    s.final_level,
    s.tests_completed,
    s.completed_at
FROM placement_test_sessions s
WHERE s.student_id = 123
  AND s.session_status = 'completed'
ORDER BY s.completed_at DESC;

-- 3. Statistiques de réussite par niveau
SELECT 
    pt.level,
    COUNT(ptr.id) as total_tests,
    AVG(ptr.score_percentage) as avg_score,
    SUM(CASE WHEN ptr.result_status = 'passed' THEN 1 ELSE 0 END) as passed_count
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
WHERE pt.subject = 'maths'
GROUP BY pt.level
ORDER BY 
    CASE pt.level
        WHEN 'pre_bases' THEN 1
        WHEN 'debutant' THEN 2
        WHEN 'intermediaire' THEN 3
        WHEN 'avance' THEN 4
        WHEN 'excellent' THEN 5
    END;

-- 4. Performance par domaine pour un élève
SELECT 
    ptds.domain_name,
    ptds.questions_in_domain,
    ptds.correct_in_domain,
    ptds.domain_score_percentage,
    ptds.proficiency_level
FROM placement_test_domain_scores ptds
JOIN placement_test_sessions pts ON ptds.session_id = pts.id
WHERE pts.student_id = 123 
  AND pts.subject = 'maths'
  AND pts.session_status = 'completed'
ORDER BY ptds.domain_score_percentage DESC;

-- 5. Questions les plus difficiles (taux d'échec élevé)
SELECT 
    ptq.question_text,
    ptq.difficulty_level,
    COUNT(*) as times_asked,
    SUM(CASE WHEN ptr.result_status = 'failed' THEN 1 ELSE 0 END) as fail_count,
    ROUND(
        SUM(CASE WHEN ptr.result_status = 'failed' THEN 1 ELSE 0 END)::decimal / 
        COUNT(*)::decimal * 100, 2
    ) as fail_percentage
FROM placement_test_questions ptq
JOIN placement_test_results ptr ON ptq.test_id = ptr.test_id
GROUP BY ptq.id, ptq.question_text, ptq.difficulty_level
HAVING COUNT(*) >= 10
ORDER BY fail_percentage DESC
LIMIT 10;
```

### Tests H5P

```sql
-- 1. Tous les tests créés par un enseignant
SELECT 
    test_id,
    titre,
    matiere,
    niveau,
    nombre_questions,
    duree_minutes,
    total_attempts,
    average_score,
    is_published
FROM teacher_h5p_tests
WHERE teacher_id = 456
  AND is_active = true
ORDER BY created_at DESC;

-- 2. Résultats d'un élève pour tous les tests H5P
SELECT 
    t.titre,
    t.matiere,
    t.niveau,
    r.score_percentage,
    r.time_spent_minutes,
    r.completed_at,
    r.attempt_number
FROM h5p_test_results r
JOIN teacher_h5p_tests t ON r.test_id = t.id
WHERE r.student_id = 123
  AND r.status = 'completed'
ORDER BY r.completed_at DESC;

-- 3. Tests H5P les plus populaires
SELECT 
    t.test_id,
    t.titre,
    t.matiere,
    t.niveau,
    t.total_attempts,
    t.average_score,
    COUNT(DISTINCT r.student_id) as unique_students
FROM teacher_h5p_tests t
LEFT JOIN h5p_test_results r ON t.id = r.test_id
WHERE t.is_published = true
  AND t.is_active = true
GROUP BY t.id
ORDER BY t.total_attempts DESC
LIMIT 10;

-- 4. Performance moyenne par matière et niveau (H5P)
SELECT 
    t.matiere,
    t.niveau,
    COUNT(DISTINCT r.id) as total_attempts,
    AVG(r.score_percentage) as avg_score,
    COUNT(DISTINCT r.student_id) as unique_students
FROM teacher_h5p_tests t
JOIN h5p_test_results r ON t.id = r.test_id
WHERE r.status = 'completed'
GROUP BY t.matiere, t.niveau
ORDER BY t.matiere, 
    CASE t.niveau
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;

-- 5. Tests H5P publics disponibles pour partage
SELECT 
    t.test_id,
    t.titre,
    t.matiere,
    t.niveau,
    teachers.name as created_by_name,
    t.total_attempts,
    t.average_score,
    t.published_at
FROM teacher_h5p_tests t
JOIN teachers ON t.teacher_id = teachers.id
WHERE t.is_public = true
  AND t.is_active = true
  AND t.is_published = true
ORDER BY t.published_at DESC;
```

---

## 📊 Endpoints API Essentiels

### API Tests de Placement

```http
### 1. Démarrer une session de placement
POST /api/placement-tests/start
Content-Type: application/json

{
  "studentId": 123,
  "subject": "maths"
}

Response: 200 OK
{
  "sessionId": 456,
  "testId": 789,
  "level": "debutant",
  "questions": [...],
  "durationMinutes": 20
}


### 2. Soumettre les réponses d'un test
POST /api/placement-tests/sessions/{sessionId}/submit
Content-Type: application/json

{
  "answers": [
    {"questionId": 1, "answer": "12"},
    {"questionId": 2, "answer": "B"},
    ...
  ]
}

Response: 200 OK
{
  "score": 85.0,
  "objectivesPassed": 3,
  "objectivesFailed": 1,
  "nextAction": "LEVEL_UP",
  "nextLevel": "intermediaire",
  "nextTestId": 790
}


### 3. Obtenir le niveau final
GET /api/placement-tests/sessions/{sessionId}/final-level

Response: 200 OK
{
  "sessionId": 456,
  "finalLevel": "intermediaire",
  "levelDisplayName": "CE3",
  "testsCompleted": 2,
  "totalTimeSpent": 35
}


### 4. Historique des sessions d'un élève
GET /api/placement-tests/students/{studentId}/sessions?subject=maths

Response: 200 OK
[
  {
    "sessionId": 456,
    "subject": "maths",
    "finalLevel": "intermediaire",
    "completedAt": "2025-10-01T10:30:00Z"
  },
  ...
]


### 5. Niveaux actuels de l'élève
GET /api/placement-tests/students/{studentId}/current-levels

Response: 200 OK
[
  {
    "subject": "maths",
    "level": "intermediaire",
    "levelDisplayName": "CE3",
    "validatedAt": "2025-10-01T11:00:00Z"
  },
  {
    "subject": "francais",
    "level": "avance",
    "levelDisplayName": "CE4",
    "validatedAt": "2025-10-01T14:30:00Z"
  },
  {
    "subject": "arabe",
    "level": "debutant",
    "levelDisplayName": "CE2",
    "validatedAt": "2025-10-01T16:00:00Z"
  }
]
```

### API Tests H5P

```http
### 1. Créer un nouveau test H5P
POST /api/h5p/tests/create
Content-Type: multipart/form-data

{
  "teacherId": 456,
  "titre": "Test CE6 Géométrie",
  "matiere": "maths",
  "niveau": "CE6",
  "nombreQuestions": 5,
  "dureeMinutes": 15,
  "passingScore": 70.0,
  "h5pFile": <binary>
}

Response: 201 Created
{
  "id": 789,
  "testId": "H5P_GEOM_CE6_001",
  "titre": "Test CE6 Géométrie",
  "created": true
}


### 2. Obtenir un test H5P
GET /api/h5p/tests/{testId}

Response: 200 OK
{
  "id": 789,
  "testId": "H5P_GEOM_CE6_001",
  "titre": "Test CE6 Géométrie",
  "matiere": "maths",
  "niveau": "CE6",
  "nombreQuestions": 5,
  "dureeMinutes": 15,
  "h5pContent": {...},
  "isPublished": true
}


### 3. Soumettre résultat d'un test H5P
POST /api/h5p/tests/{testId}/submit
Content-Type: application/json

{
  "studentId": 123,
  "scoreObtained": 4,
  "scorePercentage": 80.0,
  "timeSpentMinutes": 12,
  "responses": {
    "q1": "A",
    "q2": "correct",
    "q3": "wrong",
    "q4": "B",
    "q5": "correct"
  }
}

Response: 200 OK
{
  "resultId": 999,
  "saved": true,
  "passed": true
}


### 4. Tests H5P par niveau et matière
GET /api/h5p/tests?matiere=maths&niveau=CE6&published=true

Response: 200 OK
[
  {
    "id": 789,
    "testId": "H5P_GEOM_CE6_001",
    "titre": "Test CE6 Géométrie",
    "teacherName": "M. Bennani",
    "nombreQuestions": 5,
    "dureeMinutes": 15,
    "totalAttempts": 45,
    "averageScore": 78.5
  },
  ...
]


### 5. Résultats d'un élève pour un test H5P
GET /api/h5p/tests/{testId}/results?studentId=123

Response: 200 OK
[
  {
    "resultId": 999,
    "attemptNumber": 1,
    "scorePercentage": 80.0,
    "timeSpentMinutes": 12,
    "completedAt": "2025-10-12T10:30:00Z",
    "status": "completed"
  },
  ...
]
```

---

## 🎨 Composants Frontend

### Tests de Placement

| Composant | Fichier | Utilisation |
|-----------|---------|-------------|
| **Interface principale** | `PlacementTestPage.jsx` | Page complète du test |
| **Session de test** | `PlacementTestSession.jsx` | Gestion d'une session |
| **Question** | `PlacementTestQuestion.jsx` | Affichage question unique |
| **Barre de progression** | `PlacementTestProgress.jsx` | Avancement du test |
| **Résultats** | `PlacementTestResults.jsx` | Écran de résultats |
| **Niveau final** | `PlacementTestFinalLevel.jsx` | Affichage niveau obtenu |

### Tests H5P

| Composant | Fichier | Utilisation |
|-----------|---------|-------------|
| **Liste des tests** | `H5PTestsPage.jsx` | Page liste tests H5P |
| **Test H5P** | `H5PTestPlayer.jsx` | Player H5P interactif |
| **Création** | `CreateH5PTest.jsx` | Formulaire création test |
| **Résultats** | `H5PTestResults.jsx` | Résultats élève |
| **Statistiques** | `H5PTestStats.jsx` | Stats pour enseignant |

---

## 🔧 Services Backend

### PlacementTestService.java

```java
// Méthodes principales
public PlacementTestDto startSession(Long studentId, String subject)
public PlacementTestDto processTestResults(Long sessionId, List<AnswerDto> answers)
public String determineFinalLevel(Long sessionId)
public List<PlacementTestDto> getPlacementTestsBySubject(String subject)
public StudentPlacementLevelDto getCurrentLevel(Long studentId, String subject)
```

### TeacherH5PTestService.java

```java
// Méthodes principales
public TeacherH5PTestDto createTest(Long teacherId, CreateTestRequest request)
public TeacherH5PTestDto getTestById(Long testId)
public List<TeacherH5PTestDto> getTestsByTeacher(Long teacherId)
public void saveTestResult(Long testId, Long studentId, ResultDto result)
public List<H5PTestResultDto> getStudentResults(Long studentId, Long testId)
```

---

## ✅ Checklist de Développement

### Ajouter une nouvelle fonctionnalité Placement

- [ ] Identifier la table concernée (parmi les 8)
- [ ] Modifier l'entité JPA correspondante
- [ ] Mettre à jour le Repository
- [ ] Ajouter la logique dans PlacementTestService
- [ ] Créer l'endpoint dans PlacementTestController
- [ ] Tester l'algorithme adaptatif
- [ ] Mettre à jour le frontend (PlacementTestSession.jsx)
- [ ] Tester le flux complet (start → submit → final level)

### Ajouter une nouvelle fonctionnalité H5P

- [ ] Identifier la table concernée (teacher_h5p_tests ou h5p_test_results)
- [ ] Modifier l'entité JPA
- [ ] Mettre à jour le Repository
- [ ] Ajouter la logique dans TeacherH5PTestService
- [ ] Créer l'endpoint dans TeacherH5PController
- [ ] Mettre à jour le frontend (H5PTestsPage.jsx)
- [ ] Tester l'upload et l'affichage H5P
- [ ] Vérifier les permissions (is_public, created_by)

---

## 🐛 Débogage Rapide

### Problème: L'élève ne progresse pas de niveau

**Cause possible:**
```sql
-- Vérifier les résultats
SELECT score_percentage, objectives_passed, objectives_failed, result_status
FROM placement_test_results
WHERE session_id = X;

-- Si score >= 70% mais ne monte pas, vérifier:
-- 1. Objectifs échoués (max 2)
-- 2. État de la session
SELECT session_status, current_level, tests_completed
FROM placement_test_sessions
WHERE id = X;
```

**Solution:** Revoir la logique dans `PlacementTestService.processTestResults()`

### Problème: Test H5P ne s'affiche pas

**Cause possible:**
```sql
-- Vérifier si test existe et est publié
SELECT is_published, is_active, h5p_file_path
FROM teacher_h5p_tests
WHERE id = X;
```

**Solutions:**
1. `is_published = false` → Publier le test
2. `h5p_file_path` NULL → Re-upload le fichier H5P
3. Vérifier les permissions CORS pour iframe H5P

### Problème: Score incorrect calculé

**Placement Tests:**
```java
// PlacementTestService.java - Méthode calculateScore()
// Vérifier:
// 1. Correspondance question_id avec correct_answer
// 2. Type de question (QCM vs calcul)
// 3. Pondération (points par question)
```

**H5P Tests:**
```javascript
// Frontend - H5PTestPlayer.jsx
// Vérifier:
// 1. Événement H5P "xAPI" capturé
// 2. Score normalisé (0-100)
// 3. Réponses JSON correctement sérialisées
```

---

## 📈 Métriques Importantes

### Placement Tests

| Métrique | Requête SQL |
|----------|-------------|
| Taux de réussite global | `SELECT AVG(CASE WHEN result_status = 'passed' THEN 100 ELSE 0 END) FROM placement_test_results` |
| Temps moyen par niveau | `SELECT level, AVG(total_time_spent) FROM placement_test_sessions GROUP BY level` |
| Distribution des niveaux finaux | `SELECT level, COUNT(*) FROM student_placement_levels WHERE is_current_level = true GROUP BY level` |

### H5P Tests

| Métrique | Requête SQL |
|----------|-------------|
| Tests les plus utilisés | `SELECT test_id, total_attempts FROM teacher_h5p_tests ORDER BY total_attempts DESC LIMIT 10` |
| Score moyen par matière | `SELECT matiere, AVG(average_score) FROM teacher_h5p_tests GROUP BY matiere` |
| Taux d'activité enseignants | `SELECT teacher_id, COUNT(*) FROM teacher_h5p_tests WHERE is_published = true GROUP BY teacher_id` |

---

## 🚨 Points d'Attention

### ⚠️ Placement Tests

1. **Ne JAMAIS modifier un test en cours d'utilisation**
   - Créer une nouvelle version si nécessaire
   - Marquer l'ancien comme `is_active = false`

2. **L'algorithme adaptatif est sensible**
   - Tester sur plusieurs scénarios (élève fort/faible)
   - Vérifier les seuils de passage (70%)
   - Limiter à 2 objectifs échoués maximum

3. **Sessions incomplètes**
   - Implémenter un mécanisme de timeout
   - Permettre la reprise de session

### ⚠️ H5P Tests

1. **Taille des fichiers H5P**
   - Limiter à 50 MB par fichier
   - Optimiser les images/vidéos

2. **Sécurité iframe**
   - Configurer Content-Security-Policy
   - Valider l'origine du contenu H5P

3. **Permissions enseignants**
   - Vérifier `created_by` avant modification
   - Respecter `is_public` pour le partage

---

## 📞 Contact Rapide

| Besoin | Contact |
|--------|---------|
| Algorithme adaptatif | Équipe Méthodologie TARL |
| Questions H5P | Équipe Contenu Pédagogique |
| Base de données | Équipe DevOps |
| Frontend/UX | Équipe Frontend |

---

**Dernière mise à jour:** 12 octobre 2025  
**Version:** 1.0

