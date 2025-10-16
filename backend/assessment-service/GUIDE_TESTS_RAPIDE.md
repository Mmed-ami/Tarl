# 🚀 Guide Rapide - Tests Assessment Service

## ⚡ Exécution Rapide

### Windows
```powershell
cd backend\assessment-service
.\run-tests.bat
```

### Linux/Mac
```bash
cd backend/assessment-service
chmod +x run-tests.sh
./run-tests.sh
```

### Avec Maven directement
```bash
cd backend/assessment-service
mvn test
```

## 📊 Résumé des Tests Créés

### ✅ Tests Unitaires

#### 1. **PlacementTestServiceTest** (20 tests)
Tests de la logique métier du service de positionnement.

```java
✓ testGetPlacementTestsBySubject_Success
✓ testGetPlacementTestsBySubject_EmptyList
✓ testGetPlacementTestWithQuestions_Success
✓ testGetPlacementTestWithQuestions_NotFound
✓ testStartPlacementTestSession_NewSession
✓ testStartPlacementTestSession_ExistingActiveSession
✓ testGetActiveSession_SessionExists
✓ testGetActiveSession_NoSession
✓ testProcessTestResult_PassingTest_MoveUp
✓ testProcessTestResult_FailingTest_MoveDown
✓ testProcessTestResult_NoActiveSession
✓ testGetStudentPlacementLevel_LevelExists
✓ testGetStudentPlacementLevel_NoLevel
✓ testGetStudentTestHistory_Success
✓ testGetObjectivesByLevelAndSubject_Success
✓ testGetObjectivesByLevelAndSubject_TestNotFound
```

#### 2. **PlacementTestControllerTest** (13 tests)
Tests des endpoints REST avec MockMvc.

```java
✓ testGetPlacementTestsBySubject_Success
✓ testGetPlacementTestsBySubject_EmptyList
✓ testGetPlacementTestsBySubject_ServiceException
✓ testGetPlacementTestWithQuestions_Success
✓ testGetPlacementTestWithQuestions_NotFound
✓ testStartPlacementTestSession_Success
✓ testStartPlacementTestSession_BadRequest
✓ testGetActiveSession_Found
✓ testGetActiveSession_NotFound
✓ testProcessTestResult_Success
✓ testProcessTestResult_RuntimeException
✓ testGetStudentPlacementLevel_Found
✓ testGetStudentPlacementLevel_NotFound
✓ testGetStudentTestHistory_Success
✓ testGetStudentTestHistory_EmptyHistory
✓ testGetObjectivesByLevelAndSubject_Success
✓ testGetAllPlacementTests_Success
```

### ✅ Tests d'Intégration

#### 3. **PlacementTestRepositoryTest** (11 tests)
Tests JPA avec base H2.

```java
✓ testFindBySubjectAndIsActiveTrue_ReturnsActiveTests
✓ testFindBySubjectAndIsActiveTrue_NoActiveTests
✓ testFindBySubjectAndLevel_Found
✓ testFindBySubjectAndLevel_NotFound
✓ testFindByIsActiveTrue_ReturnsAllActiveTests
✓ testFindBySubject_ReturnsAllTestsForSubject
✓ testCountActiveTestsBySubject
✓ testCountActiveTestsBySubject_NoTests
✓ testFindByLevelAndIsActiveTrue
✓ testSaveAndRetrieve
✓ testUpdate
✓ testDelete
```

#### 4. **PlacementTestSessionRepositoryTest** (8 tests)
Tests des sessions de tests.

```java
✓ testFindByStudentIdAndSubjectAndSessionStatus_Found
✓ testFindByStudentIdAndSubjectAndSessionStatus_NotFound
✓ testFindByStudentIdAndSubject_ReturnsAllSessions
✓ testFindByStudentId_ReturnsAllStudentSessions
✓ testFindBySessionStatus
✓ testCountByStudentIdAndSubject
✓ testSaveSession
✓ testUpdateSession
✓ testCompleteSession
```

#### 5. **PlacementTestIntegrationTest** (6 tests)
Tests du parcours complet d'un étudiant.

```java
✓ testCompleteStudentPlacementJourney_FromDebutantToIntermediaire
✓ testStudentFailsAndMovesDown
✓ testCannotStartMultipleActiveSessions
✓ testGetActiveSession
✓ testGetPlacementTestWithAllDetails
✓ testMultipleSubjects
```

## 📈 Statistiques

- **Total des tests:** 58 tests
- **Couverture visée:** ≥75%
- **Temps d'exécution estimé:** ~15-30 secondes
- **Base de données:** H2 en mémoire

## 🎯 Tests par Fonctionnalité

### Gestion des Tests
- ✅ Récupération des tests par matière
- ✅ Récupération d'un test avec détails
- ✅ Récupération des objectifs par niveau

### Gestion des Sessions
- ✅ Démarrage d'une session
- ✅ Récupération de session active
- ✅ Prévention de sessions multiples
- ✅ Complétion d'une session

### Traitement des Résultats
- ✅ Traitement de résultat réussi (montée de niveau)
- ✅ Traitement de résultat échoué (descente de niveau)
- ✅ Détermination du niveau final
- ✅ Sauvegarde du niveau de l'étudiant

### Historique et Statistiques
- ✅ Historique des tests d'un étudiant
- ✅ Niveau actuel d'un étudiant
- ✅ Comptage des sessions

## 🔍 Exemples d'Utilisation

### Exécuter un test spécifique
```bash
mvn test -Dtest=PlacementTestServiceTest#testGetPlacementTestsBySubject_Success
```

### Exécuter tous les tests d'une classe
```bash
mvn test -Dtest=PlacementTestServiceTest
```

### Exécuter avec logs détaillés
```bash
mvn test -X
```

### Générer le rapport de couverture
```bash
mvn clean test jacoco:report
```

Le rapport sera dans `target/site/jacoco/index.html`

## 🛠️ Outils et Frameworks Utilisés

- **JUnit 5** - Framework de tests
- **Mockito** - Mocking et stubbing
- **MockMvc** - Tests de contrôleurs REST
- **Spring Boot Test** - Tests d'intégration
- **H2 Database** - Base en mémoire pour tests
- **AssertJ** - Assertions fluides (optionnel)

## 📝 Structure des Fichiers de Test

```
src/test/
├── java/com/tarl/assessmentservice/
│   ├── config/
│   │   └── TestConfig.java                    # Configuration de test
│   ├── controller/
│   │   └── PlacementTestControllerTest.java   # Tests REST
│   ├── service/
│   │   └── PlacementTestServiceTest.java      # Tests logique métier
│   ├── repository/
│   │   ├── PlacementTestRepositoryTest.java   # Tests JPA
│   │   └── PlacementTestSessionRepositoryTest.java
│   ├── integration/
│   │   └── PlacementTestIntegrationTest.java  # Tests E2E
│   └── util/
│       └── TestDataBuilder.java               # Helpers de test
└── resources/
    ├── application.properties                  # Config par défaut
    └── application-test.properties             # Config test
```

## 🎓 Bonnes Pratiques Appliquées

1. ✅ **Tests isolés** - Chaque test est indépendant
2. ✅ **Nommage clair** - Format `test[Méthode]_[Scénario]_[Résultat]`
3. ✅ **AAA Pattern** - Arrange, Act, Assert
4. ✅ **Mock des dépendances** - Isolation des tests unitaires
5. ✅ **Données de test réutilisables** - TestDataBuilder
6. ✅ **Tests positifs et négatifs** - Couverture complète
7. ✅ **Documentation** - Commentaires explicatifs

## 🐛 Débogage

### Test qui échoue ?

1. **Lire le message d'erreur**
   ```bash
   mvn test | grep FAILED
   ```

2. **Exécuter le test en isolation**
   ```bash
   mvn test -Dtest=ClassNameTest#methodName
   ```

3. **Activer les logs**
   Dans `application-test.properties` :
   ```properties
   logging.level.com.tarl.assessmentservice=DEBUG
   ```

4. **Déboguer dans l'IDE**
   - IntelliJ: Clic droit sur le test → Debug
   - Eclipse: Clic droit sur le test → Debug As → JUnit Test

## 📚 Pour Aller Plus Loin

### Ajouter un nouveau test

1. Créer la classe de test dans le bon package
2. Annoter avec `@ExtendWith(MockitoExtension.class)` ou `@SpringBootTest`
3. Utiliser `TestDataBuilder` pour créer des données
4. Suivre le pattern AAA (Arrange-Act-Assert)

Exemple :
```java
@Test
void testMyNewFeature_Success() {
    // Arrange
    PlacementTest test = TestDataBuilder.buildPlacementTest("maths", "debutant", true);
    when(repository.findById(1L)).thenReturn(Optional.of(test));
    
    // Act
    PlacementTestDto result = service.getTest(1L);
    
    // Assert
    assertNotNull(result);
    assertEquals("maths", result.getSubject());
}
```

## ✅ Checklist avant Commit

- [ ] Tous les tests passent (`mvn test`)
- [ ] Pas d'erreurs de linting
- [ ] Couverture ≥ 75% (`mvn jacoco:report`)
- [ ] Tests documentés
- [ ] Données de test via TestDataBuilder

## 🎉 C'est Tout !

Vous êtes maintenant prêt à utiliser et étendre la suite de tests !

Pour plus de détails, consultez [README_TESTS.md](./README_TESTS.md)

