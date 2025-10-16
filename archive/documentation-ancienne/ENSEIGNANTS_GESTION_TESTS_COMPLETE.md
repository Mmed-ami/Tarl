# 👨‍🏫 Gestion Complète des Tests par les Enseignants - TARL

## 🎯 Vue d'ensemble

Ce système permet à **chaque enseignant** de créer, modifier et gérer ses propres tests de positionnement H5P pour **sa matière et son niveau spécifique**.

### Exemple Concret
**Salima Bougar** - Professeure de Mathématiques CE6
- ✅ Voit uniquement les classes **CE6**
- ✅ Peut créer des tests **Mathématiques pour CE6** seulement
- ✅ Gère ses tests de manière autonome
- ✅ Voit les statistiques de ses élèves CE6

---

## 📊 Architecture du Système

### 1. Structure des Enseignants (18 profs)

```
6 Niveaux × 3 Matières = 18 Enseignants
├── CE1
│   ├── Prof Maths CE1
│   ├── Prof Français CE1
│   └── Prof Arabe CE1
├── CE2
│   ├── Prof Maths CE2
│   ├── Prof Français CE2
│   └── Prof Arabe CE2
...
└── CE6
    ├── Salima Bougar (Maths CE6)
    ├── Prof Français CE6
    └── Prof Arabe CE6
```

### 2. Données Enseignant

```javascript
Teacher {
  id: 1,
  userId: 101,
  firstName: "Salima",
  lastName: "Bougar",
  subject: "Mathématiques",      // ← Matière enseignée
  gradeLevel: "CE6",             // ← Niveau enseigné (NOUVEAU)
  school: "École TARL"
}
```

---

## 🔧 Modifications Techniques

### ✅ 1. Migration Base de Données

**Fichier**: `database/add-grade-level-to-teachers.sql`

```sql
-- Ajouter la colonne grade_level à la table teachers
ALTER TABLE teachers 
ADD COLUMN IF NOT EXISTS grade_level VARCHAR(10) 
CHECK (grade_level IN ('CE1', 'CE2', 'CE3', 'CE4', 'CE5', 'CE6'));

-- Créer des index pour optimiser les recherches
CREATE INDEX IF NOT EXISTS idx_teachers_grade_level ON teachers(grade_level);
CREATE INDEX IF NOT EXISTS idx_teachers_subject_level ON teachers(subject, grade_level);
```

**Exécution**:
```powershell
cd database
psql -h localhost -p 5432 -U tarl_user -d tarl_users -f add-grade-level-to-teachers.sql
```

### ✅ 2. Backend - Entity Teacher (Modifiée)

**Fichier**: `backend/auth-service/src/main/java/com/tarl/authservice/entity/Teacher.java`

```java
@Entity
@Table(name = "teachers")
public class Teacher {
    // ... autres champs
    
    @Column(nullable = false)
    private String subject;  // maths, français, arabe

    @Column(name = "grade_level")
    private String gradeLevel;  // CE1, CE2, CE3, CE4, CE5, CE6  ← NOUVEAU
    
    // Getters & Setters...
    public String getGradeLevel() { return gradeLevel; }
    public void setGradeLevel(String gradeLevel) { this.gradeLevel = gradeLevel; }
}
```

### ✅ 3. Backend - Repository (Nouveau)

**Fichier**: `backend/auth-service/src/main/java/com/tarl/authservice/repository/TeacherRepository.java`

```java
@Repository
public interface TeacherRepository extends JpaRepository<Teacher, Long> {
    
    List<Teacher> findBySubject(String subject);
    
    List<Teacher> findByGradeLevel(String gradeLevel);
    
    // Trouver un enseignant par matière ET niveau
    List<Teacher> findBySubjectAndGradeLevel(String subject, String gradeLevel);
    
    Optional<Teacher> findByUserIdAndSubjectAndGradeLevel(
        Long userId, String subject, String gradeLevel
    );
}
```

### ✅ 4. Backend - Controller Tests H5P (Nouveau)

**Fichier**: `backend/assessment-service/src/main/java/com/tarl/assessmentservice/controller/TeacherH5PTestController.java`

**Endpoints créés**:

| Méthode | Endpoint | Description |
|---------|----------|-------------|
| `GET` | `/api/teacher/h5p-tests/teacher/{teacherId}` | Tous les tests d'un enseignant |
| `GET` | `/api/teacher/h5p-tests/teacher/{teacherId}/subject/{subject}/level/{level}` | Tests filtrés |
| `GET` | `/api/teacher/h5p-tests/{testId}` | Détails d'un test |
| `POST` | `/api/teacher/h5p-tests` | Créer un test |
| `PUT` | `/api/teacher/h5p-tests/{testId}` | Modifier un test |
| `DELETE` | `/api/teacher/h5p-tests/{testId}` | Supprimer un test |
| `PATCH` | `/api/teacher/h5p-tests/{testId}/publish` | Publier/Dépublier |
| `PATCH` | `/api/teacher/h5p-tests/{testId}/active` | Activer/Désactiver |
| `POST` | `/api/teacher/h5p-tests/{testId}/duplicate` | Dupliquer un test |
| `GET` | `/api/teacher/h5p-tests/{testId}/statistics` | Statistiques |

### ✅ 5. Backend - Service (Nouveau)

**Fichier**: `backend/assessment-service/src/main/java/com/tarl/assessmentservice/service/TeacherH5PTestService.java`

**Fonctionnalités**:
- ✅ Validation des tests (nom, matière, niveau requis)
- ✅ Vérification de l'existence de l'enseignant
- ✅ CRUD complet (Create, Read, Update, Delete)
- ✅ Publication/Activation des tests
- ✅ Duplication de tests
- ✅ Statistiques (nombre de passages, moyenne des scores)
- ✅ Conversion DTO ↔ Entity

### ✅ 6. Frontend - Interface Création Tests (Nouveau)

**Fichier**: `frontend/src/pages/TeacherTestCreationPage.jsx`

**Fonctionnalités**:
- ✅ **Création de tests** avec formulaire complet
- ✅ **Modification de tests** existants
- ✅ **Suppression** avec confirmation
- ✅ **Duplication** de tests
- ✅ **Activation/Désactivation** rapide
- ✅ **Filtres** : Tous / Actifs / Brouillons / Publiés
- ✅ **Recherche** par nom ou description
- ✅ **Statistiques** : nombre de passages, moyenne
- ✅ **Auto-remplissage** matière et niveau (depuis profil enseignant)

**Aperçu de l'interface**:
```
┌─────────────────────────────────────────────────────────┐
│  ← Retour     Gestion des Tests      [+ Créer un test]  │
├─────────────────────────────────────────────────────────┤
│  🔍 Rechercher...     [Tous] [Actifs] [Brouillons]      │
├─────────────────────────────────────────────────────────┤
│  ┌───────────────┐  ┌───────────────┐  ┌─────────────┐ │
│  │ Test Fractions│  │ Test Géométrie│  │ Nouveau test│ │
│  │ CE6 • Maths   │  │ CE6 • Maths   │  │             │ │
│  │ ⏱ 30 min     │  │ ⏱ 45 min     │  │             │ │
│  │ 📊 45 passages│  │ 📊 0 passage  │  │             │ │
│  │ ✅ Publié     │  │ ❌ Brouillon  │  │             │ │
│  │ [Modifier] 📋 🗑│  │ [Modifier] 📋 🗑│  │             │ │
│  └───────────────┘  └───────────────┘  └─────────────┘ │
└─────────────────────────────────────────────────────────┘
```

---

## 🔐 Sécurité et Permissions

### Filtrage Automatique

Quand un enseignant se connecte:

```javascript
// 1. Récupérer le profil enseignant
const teacher = await getTeacherProfile(userId);
// → { subject: "Mathématiques", gradeLevel: "CE6" }

// 2. Charger SEULEMENT ses tests
const tests = await fetch(
  `/api/teacher/h5p-tests/teacher/${teacherId}/subject/Mathématiques/level/CE6`
);

// 3. Afficher SEULEMENT ses classes CE6
const classes = await fetch(
  `/api/classes/teacher/${teacherId}/level/CE6`
);
```

### Validation Backend

```java
@Service
public class TeacherH5PTestService {
    
    public TeacherH5PTestDto createTest(TeacherH5PTestDto testDto) {
        // 1. Vérifier que l'enseignant existe
        Teacher teacher = teacherRepository.findById(testDto.getTeacherId())
            .orElseThrow(() -> new IllegalArgumentException("Enseignant non trouvé"));
        
        // 2. Vérifier cohérence matière/niveau
        if (!teacher.getSubject().equals(testDto.getMatiere())) {
            throw new IllegalArgumentException(
                "Vous ne pouvez créer que des tests pour votre matière"
            );
        }
        
        if (!teacher.getGradeLevel().equals(testDto.getNiveau())) {
            throw new IllegalArgumentException(
                "Vous ne pouvez créer que des tests pour votre niveau"
            );
        }
        
        // 3. Créer le test
        // ...
    }
}
```

---

## 📋 Workflow Complet - Exemple Salima Bougar

### 1. Connexion
```
Salima se connecte → Système charge profil Teacher:
{
  id: 15,
  firstName: "Salima",
  lastName: "Bougar",
  subject: "Mathématiques",
  gradeLevel: "CE6"
}
```

### 2. Accède à "Mes Tests"
```
Interface affiche automatiquement:
- Matière: Mathématiques (lecture seule)
- Niveau: CE6 (lecture seule)
- Liste de ses tests CE6 Maths uniquement
```

### 3. Crée un nouveau test
```javascript
{
  testName: "Test de Fractions Avancées",
  description: "Fractions avec dénominateurs différents",
  matiere: "Mathématiques",  // auto-rempli
  niveau: "CE6",              // auto-rempli
  difficulte: "difficile",
  dureeEstimee: 45,
  h5pContentId: "https://h5p.org/node/12345",
  isActive: true,
  isPublished: true
}
```

### 4. Publie le test
```
Test → État: Publié + Actif
→ Les élèves CE6 peuvent maintenant passer le test
→ Salima voit les statistiques en temps réel
```

### 5. Consulte les résultats
```javascript
Statistiques affichées:
{
  totalAttempts: 24,      // 24 élèves ont passé le test
  averageScore: 78.5,     // Moyenne: 78.5%
  maxScore: 95,
  minScore: 45,
  completionRate: 92%
}
```

---

## 🚀 Installation et Démarrage

### Étape 1: Migration Base de Données
```powershell
# Se connecter à la base de données
cd database

# Exécuter la migration
psql -h localhost -p 5432 -U tarl_user -d tarl_users -f add-grade-level-to-teachers.sql

# Vérifier
psql -h localhost -p 5432 -U tarl_user -d tarl_users -c "
  SELECT id, first_name, last_name, subject, grade_level 
  FROM teachers 
  ORDER BY grade_level, subject;
"
```

### Étape 2: Assigner les Niveaux aux Enseignants Existants
```sql
-- Exemple: Assigner Salima Bougar à CE6 Maths
UPDATE teachers 
SET grade_level = 'CE6' 
WHERE first_name = 'Salima' AND last_name = 'Bougar';

-- Répéter pour les 18 enseignants...
```

### Étape 3: Redémarrer le Backend
```powershell
cd backend/auth-service
mvn clean install
mvn spring-boot:run

cd backend/assessment-service
mvn clean install
mvn spring-boot:run
```

### Étape 4: Lancer le Frontend
```powershell
cd frontend
npm install
npm start
```

### Étape 5: Tester
1. Se connecter en tant qu'enseignant (ex: Salima Bougar)
2. Aller dans "Gestion des Tests"
3. Créer un nouveau test
4. Vérifier qu'il apparaît dans la liste
5. Activer et publier le test

---

## 📝 Checklist Complète

### Backend
- ✅ Table `teachers` : colonne `grade_level` ajoutée
- ✅ Entity `Teacher` : champ `gradeLevel` ajouté
- ✅ Repository `TeacherRepository` : méthodes de recherche ajoutées
- ✅ Controller `TeacherH5PTestController` : tous les endpoints créés
- ✅ Service `TeacherH5PTestService` : logique métier complète
- ✅ DTO `TeacherH5PTestDto` : transfert de données
- ✅ Repository `TeacherH5PTestRepository` : méthodes de filtrage

### Frontend
- ✅ Page `TeacherTestCreationPage` : interface complète
- ✅ Composant `TestCard` : affichage des tests
- ✅ Composant `TestFormModal` : création/modification
- ✅ Filtres : Tous / Actifs / Brouillons / Publiés
- ✅ Recherche en temps réel
- ✅ Actions : Créer / Modifier / Supprimer / Dupliquer / Activer

### Sécurité
- ✅ Filtrage par `teacherId`, `subject`, `gradeLevel`
- ✅ Validation backend (enseignant existe, cohérence matière/niveau)
- ✅ Authorization `@PreAuthorize("hasRole('ENSEIGNANT')")`

---

## 🎓 Exemples de Requêtes API

### Créer un test (Salima - CE6 Maths)
```bash
POST /api/teacher/h5p-tests
Authorization: Bearer <token_salima>
Content-Type: application/json

{
  "teacherId": 15,
  "testName": "Test de Fractions CE6",
  "description": "Fractions simples et complexes",
  "matiere": "Mathématiques",
  "niveau": "CE6",
  "difficulte": "moyen",
  "dureeEstimee": 30,
  "h5pContentId": "https://h5p.org/node/12345",
  "isActive": true,
  "isPublished": true
}
```

### Récupérer les tests de Salima
```bash
GET /api/teacher/h5p-tests/teacher/15/subject/Mathématiques/level/CE6
Authorization: Bearer <token_salima>

Response:
[
  {
    "id": 101,
    "teacherId": 15,
    "teacherName": "Salima Bougar",
    "testName": "Test de Fractions CE6",
    "matiere": "Mathématiques",
    "niveau": "CE6",
    "isActive": true,
    "isPublished": true,
    "totalAttempts": 24,
    "averageScore": 78.5
  }
]
```

### Statistiques d'un test
```bash
GET /api/teacher/h5p-tests/101/statistics
Authorization: Bearer <token_salima>

Response:
{
  "testId": 101,
  "testName": "Test de Fractions CE6",
  "totalAttempts": 24,
  "averageScore": 78.5,
  "maxScore": 95,
  "minScore": 45,
  "completedCount": 22,
  "completionRate": 91.67
}
```

---

## 🎯 Résultat Final

**Chaque enseignant**:
- ✅ Voit **uniquement** ses classes (son niveau)
- ✅ Crée des tests **uniquement** pour sa matière et son niveau
- ✅ Gère ses tests de manière **autonome**
- ✅ Consulte les **statistiques** de ses élèves
- ✅ Publie/active les tests **quand il le souhaite**

**Les élèves**:
- ✅ Voient uniquement les tests **publiés et actifs**
- ✅ Passent les tests adaptés à **leur niveau**

**Le système**:
- ✅ Garantit la **cohérence** (matière + niveau)
- ✅ Sécurise l'accès aux données
- ✅ Facilite la gestion pour les 18 enseignants

---

**VERSION**: 1.0  
**DATE**: 9 Octobre 2024  
**STATUS**: ✅ Système Complet et Fonctionnel

