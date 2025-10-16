# 👨‍🏫 GUIDE PROFESSEURS - GESTION DES TESTS

**Date** : 10 Octobre 2025  
**Système** : Plateforme TARL

---

## 🎯 PRINCIPE

Chaque professeur peut **UNIQUEMENT** créer et gérer les tests de **SA MATIÈRE** pour **SON NIVEAU**.

### Exemples CE6 :

| Professeur | Matière | Niveau | Droits sur les tests |
|------------|---------|--------|----------------------|
| **Salima Bougar** | Mathématiques | CE6 | Tests de **Maths CE6** uniquement |
| **Jalila Dib** | Français | CE6 | Tests de **Français CE6** uniquement |
| **Hassane Errachidi** | Arabe | CE6 | Tests d'**Arabe CE6** uniquement |

---

## 📊 VUE CRÉÉE : `teacher_tests_access`

Cette vue contient les permissions de chaque professeur :

```sql
SELECT * FROM teacher_tests_access WHERE teacher_email = 'MON_EMAIL@tarl.ma';
```

**Résultat** :
- `teacher_subject` : Votre matière (Mathématiques, Français, Arabe)
- `subject_code` : Code pour les tests (maths, francais, arabe)
- `teacher_level` : Votre niveau (CE1-CE6)

---

## 📝 GESTION DES TESTS

### 1. **Créer un nouveau test**

Exemple pour **Salima Bougar** (Maths CE6) :

```sql
INSERT INTO tests (
    test_name,
    subject,
    level,
    description,
    total_questions,
    time_limit_minutes,
    created_by,
    status
)
SELECT 
    'Test Maths CE6 - Addition',           -- Nom du test
    'maths',                                -- Matière
    'CE6',                                  -- Niveau
    'Test sur les additions',               -- Description
    20,                                     -- 20 questions
    30,                                     -- 30 minutes
    u.id,                                   -- ID du professeur
    'draft'                                 -- Statut (draft/active)
FROM users u
WHERE u.email = 'salima.bougar@tarl.ma';  -- Votre email
```

### 2. **Voir MES tests**

Exemple pour **Jalila Dib** (Français CE6) :

```sql
SELECT 
    t.id,
    t.test_name AS "Nom du test",
    t.subject AS "Matière",
    t.level AS "Niveau",
    t.total_questions AS "Nb questions",
    t.status AS "Statut",
    t.created_at AS "Créé le"
FROM tests t
JOIN users u ON t.created_by = u.id
WHERE u.email = 'jalila.dib@tarl.ma'      -- Votre email
  AND t.subject = 'francais'               -- Votre matière
  AND t.level = 'CE6'                      -- Votre niveau
ORDER BY t.created_at DESC;
```

### 3. **Modifier un de mes tests**

```sql
UPDATE tests
SET 
    test_name = 'Test Français CE6 - Conjugaison NOUVEAU',
    description = 'Description mise à jour',
    time_limit_minutes = 45,
    status = 'active'
WHERE id = 123                              -- ID du test
  AND created_by = (
      SELECT id FROM users WHERE email = 'jalila.dib@tarl.ma'
  );
```

### 4. **Supprimer un de mes tests**

```sql
DELETE FROM tests
WHERE id = 123                              -- ID du test
  AND created_by = (
      SELECT id FROM users WHERE email = 'jalila.dib@tarl.ma'
  );
```

### 5. **Voir TOUS les tests de ma matière** (créés par d'autres aussi)

```sql
SELECT 
    t.test_name AS "Test",
    t.level AS "Niveau",
    u.first_name || ' ' || u.last_name AS "Créé par",
    t.status AS "Statut"
FROM tests t
LEFT JOIN users u ON t.created_by = u.id
WHERE t.subject = 'maths'                   -- Ma matière
ORDER BY t.level, t.created_at DESC;
```

---

## 🔒 RÈGLES DE SÉCURITÉ

### ✅ CE QU'UN PROFESSEUR PEUT FAIRE :

1. ✅ **Créer** des tests pour **SA matière** et **SON niveau**
2. ✅ **Voir** ses propres tests
3. ✅ **Modifier** ses propres tests
4. ✅ **Supprimer** ses propres tests
5. ✅ **Voir** tous les tests de sa matière (lecture seule)

### ❌ CE QU'UN PROFESSEUR NE PEUT PAS FAIRE :

1. ❌ Créer des tests pour une autre matière
2. ❌ Modifier les tests d'un autre professeur
3. ❌ Supprimer les tests d'un autre professeur

---

## 📊 EXEMPLES PAR PROFESSEUR CE6

### 🔷 SALIMA BOUGAR (Maths CE6)

**Email** : salima.bougar@tarl.ma  
**Matière** : Mathématiques (`maths`)  
**Niveau** : CE6

#### Créer un test de maths :
```sql
INSERT INTO tests (test_name, subject, level, created_by)
SELECT 'Test Maths - Multiplication', 'maths', 'CE6', u.id
FROM users u WHERE u.email = 'salima.bougar@tarl.ma';
```

#### Voir mes tests de maths :
```sql
SELECT * FROM tests
WHERE created_by = (SELECT id FROM users WHERE email = 'salima.bougar@tarl.ma')
  AND subject = 'maths'
  AND level = 'CE6';
```

---

### 🔷 JALILA DIB (Français CE6)

**Email** : jalila.dib@tarl.ma  
**Matière** : Français (`francais`)  
**Niveau** : CE6

#### Créer un test de français :
```sql
INSERT INTO tests (test_name, subject, level, created_by)
SELECT 'Test Français - Grammaire', 'francais', 'CE6', u.id
FROM users u WHERE u.email = 'jalila.dib@tarl.ma';
```

#### Voir mes tests de français :
```sql
SELECT * FROM tests
WHERE created_by = (SELECT id FROM users WHERE email = 'jalila.dib@tarl.ma')
  AND subject = 'francais'
  AND level = 'CE6';
```

---

### 🔷 HASSANE ERRACHIDI (Arabe CE6)

**Email** : hassane.errachidi@tarl.ma  
**Matière** : Arabe (`arabe`)  
**Niveau** : CE6

#### Créer un test d'arabe :
```sql
INSERT INTO tests (test_name, subject, level, created_by)
SELECT 'Test Arabe - Lecture', 'arabe', 'CE6', u.id
FROM users u WHERE u.email = 'hassane.errachidi@tarl.ma';
```

#### Voir mes tests d'arabe :
```sql
SELECT * FROM tests
WHERE created_by = (SELECT id FROM users WHERE email = 'hassane.errachidi@tarl.ma')
  AND subject = 'arabe'
  AND level = 'CE6';
```

---

## 📱 INTÉGRATION BACKEND (JAVA)

### Service de gestion des tests :

```java
@Service
public class TeacherTestService {
    
    // Récupérer les tests d'un professeur
    public List<TestDTO> getMyTests(String teacherEmail) {
        String sql = "SELECT t.* FROM tests t " +
                    "JOIN users u ON t.created_by = u.id " +
                    "WHERE u.email = ?";
        // ...
    }
    
    // Créer un test (avec vérification de permission)
    public TestDTO createTest(String teacherEmail, TestDTO testData) {
        // 1. Vérifier que la matière correspond au professeur
        Teacher teacher = getTeacherByEmail(teacherEmail);
        
        if (!testData.getSubject().equals(teacher.getSubjectCode())) {
            throw new ForbiddenException("Vous ne pouvez créer que des tests de " + teacher.getSubject());
        }
        
        // 2. Créer le test
        String sql = "INSERT INTO tests (test_name, subject, level, created_by) " +
                    "SELECT ?, ?, ?, u.id FROM users u WHERE u.email = ?";
        // ...
    }
    
    // Modifier un test (avec vérification de propriété)
    public void updateTest(String teacherEmail, Long testId, TestDTO updates) {
        String sql = "UPDATE tests SET ... " +
                    "WHERE id = ? AND created_by = (" +
                    "  SELECT id FROM users WHERE email = ?" +
                    ")";
        // ...
    }
    
    // Supprimer un test (avec vérification de propriété)
    public void deleteTest(String teacherEmail, Long testId) {
        String sql = "DELETE FROM tests " +
                    "WHERE id = ? AND created_by = (" +
                    "  SELECT id FROM users WHERE email = ?" +
                    ")";
        // ...
    }
}
```

### Endpoints API :

```java
@RestController
@RequestMapping("/api/teacher/tests")
public class TeacherTestController {
    
    // Mes tests
    @GetMapping("/my-tests")
    public List<TestDTO> getMyTests(@AuthenticationPrincipal User user) {
        return testService.getMyTests(user.getEmail());
    }
    
    // Créer un test
    @PostMapping
    public TestDTO createTest(
        @AuthenticationPrincipal User user,
        @RequestBody TestDTO testData
    ) {
        return testService.createTest(user.getEmail(), testData);
    }
    
    // Modifier un test
    @PutMapping("/{testId}")
    public void updateTest(
        @PathVariable Long testId,
        @AuthenticationPrincipal User user,
        @RequestBody TestDTO updates
    ) {
        testService.updateTest(user.getEmail(), testId, updates);
    }
    
    // Supprimer un test
    @DeleteMapping("/{testId}")
    public void deleteTest(
        @PathVariable Long testId,
        @AuthenticationPrincipal User user
    ) {
        testService.deleteTest(user.getEmail(), testId);
    }
}
```

---

## 🎓 MAPPING DES MATIÈRES

Pour assurer la compatibilité entre la base de données et l'application :

| Matière (teachers) | Code (tests) | Exemple |
|-------------------|--------------|---------|
| Mathématiques | `maths` | Test de Maths CE6 |
| Français | `francais` | Test de Français CE6 |
| Arabe | `arabe` | Test d'Arabe CE6 |

---

## 📊 PERMISSIONS TOUS LES NIVEAUX

| Niveau | Maths | Français | Arabe |
|--------|-------|----------|-------|
| CE1 | Lamia Dreoua | Loubna Mansouri | Hanane Mani |
| CE2 | Fatima Zahra Zouine | Imane Loghzal | Nadia Hanim |
| CE3 | Jalal Harouch | Imane Mssili | Hanae Kadibouzaid |
| CE4 | Rabia Belahcen | Hajiba Meliani | Mohammed Chahidi |
| CE5 | Rachid Mamoun | Azzedine Alaoui | Abdelali Affane |
| CE6 | Salima Bougar | Jalila Dib | Hassane Errachidi |

Chaque professeur gère les tests de **SA matière** pour **SON niveau** uniquement.

---

## ✅ AVANTAGES DU SYSTÈME

1. ✅ **Sécurité** : Chaque prof voit uniquement ses tests
2. ✅ **Autonomie** : Les profs peuvent créer/modifier leurs tests
3. ✅ **Organisation** : Tests classés par matière et niveau
4. ✅ **Traçabilité** : On sait qui a créé chaque test (`created_by`)
5. ✅ **Flexibilité** : Les profs peuvent collaborer (voir les tests des collègues)

---

## 🔄 WORKFLOW TYPIQUE

1. **Professeur se connecte** → Voit sa matière et son niveau
2. **Crée un nouveau test** → Le système vérifie qu'il a les droits
3. **Ajoute des questions** → Uniquement pour ses tests
4. **Active le test** → Les élèves peuvent le passer
5. **Voit les résultats** → Uniquement pour ses élèves

---

**Vue créée** : `teacher_tests_access`  
**Statut** : ✅ OPÉRATIONNEL  
**Date** : 10 Octobre 2025

