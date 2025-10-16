# Tests Unitaires et d'Intégration - Assessment Service

## 📋 Vue d'ensemble

Ce document décrit la structure des tests pour le service `assessment-service` de la plateforme TARL, spécifiquement pour les tests de positionnement.

## 🗂️ Structure des Tests

```
src/test/java/com/tarl/assessmentservice/
├── config/
│   └── TestConfig.java                              # Configuration Spring pour les tests
├── controller/
│   └── PlacementTestControllerTest.java             # Tests des endpoints REST
├── service/
│   └── PlacementTestServiceTest.java                # Tests de la logique métier
├── repository/
│   ├── PlacementTestRepositoryTest.java             # Tests des requêtes JPA (tests)
│   └── PlacementTestSessionRepositoryTest.java      # Tests des sessions
├── integration/
│   └── PlacementTestIntegrationTest.java            # Tests d'intégration complets
└── util/
    └── TestDataBuilder.java                         # Utilitaires pour créer des données de test

src/test/resources/
├── application.properties                            # Configuration par défaut
└── application-test.properties                       # Configuration spécifique aux tests
```

## 🧪 Types de Tests

### 1. Tests Unitaires (Unit Tests)

#### **PlacementTestServiceTest**
Teste la logique métier du service de tests de positionnement.

**Couverture :**
- ✅ Récupération des tests par matière
- ✅ Récupération d'un test avec ses questions
- ✅ Démarrage d'une session de test
- ✅ Traitement des résultats et détermination du niveau suivant
- ✅ Gestion des sessions actives
- ✅ Historique des tests d'un étudiant
- ✅ Récupération des objectifs par niveau et matière

**Exemple d'exécution :**
```bash
mvn test -Dtest=PlacementTestServiceTest
```

#### **PlacementTestControllerTest**
Teste les endpoints REST du contrôleur avec MockMvc.

**Couverture :**
- ✅ GET `/api/placement-tests/subject/{subject}` - Liste des tests par matière
- ✅ GET `/api/placement-tests/{testId}` - Détails d'un test
- ✅ POST `/api/placement-tests/start` - Démarrer une session
- ✅ GET `/api/placement-tests/student/{studentId}/subject/{subject}/active-session` - Session active
- ✅ POST `/api/placement-tests/student/{studentId}/subject/{subject}/process-result` - Traiter résultat
- ✅ GET `/api/placement-tests/student/{studentId}/subject/{subject}/level` - Niveau de l'étudiant
- ✅ GET `/api/placement-tests/student/{studentId}/subject/{subject}/history` - Historique
- ✅ GET `/api/placement-tests/{level}/{subject}/objectives` - Objectifs par niveau

**Exemple d'exécution :**
```bash
mvn test -Dtest=PlacementTestControllerTest
```

### 2. Tests d'Intégration (Integration Tests)

#### **PlacementTestRepositoryTest**
Teste les requêtes JPA avec une base H2 en mémoire.

**Couverture :**
- ✅ Recherche par matière et statut actif
- ✅ Recherche par matière et niveau
- ✅ Comptage des tests actifs
- ✅ Opérations CRUD (Create, Read, Update, Delete)

**Exemple d'exécution :**
```bash
mvn test -Dtest=PlacementTestRepositoryTest
```

#### **PlacementTestSessionRepositoryTest**
Teste les requêtes liées aux sessions de tests.

**Couverture :**
- ✅ Recherche de session par étudiant, matière et statut
- ✅ Comptage des sessions par étudiant
- ✅ Gestion du cycle de vie des sessions

#### **PlacementTestIntegrationTest**
Teste le parcours complet d'un étudiant à travers les tests de positionnement.

**Scénarios testés :**
- ✅ Parcours complet du niveau débutant à intermédiaire
- ✅ Échec d'un test et descente de niveau
- ✅ Impossibilité de créer plusieurs sessions actives
- ✅ Récupération d'une session active
- ✅ Tests multi-matières

**Exemple d'exécution :**
```bash
mvn test -Dtest=PlacementTestIntegrationTest
```

## 🛠️ Classe Utilitaire

### **TestDataBuilder**
Fournit des méthodes pour créer facilement des données de test cohérentes.

**Méthodes disponibles :**

```java
// Créer des entités
PlacementTest test = TestDataBuilder.buildPlacementTest("maths", "debutant", true);
PlacementTestSession session = TestDataBuilder.buildPlacementTestSession(1L, "maths", "debutant", "active");
PlacementTestResult result = TestDataBuilder.buildPlacementTestResult(session, test, true);

// Créer des DTOs
PlacementTestDto dto = TestDataBuilder.buildPlacementTestDto("maths", "debutant");
PlacementTestResultDto resultDto = TestDataBuilder.buildPlacementTestResultDto(1L, "debutant", true);

// Constantes utiles
TestDataBuilder.Levels.ALL_LEVELS       // ["pre_bases", "debutant", ...]
TestDataBuilder.Subjects.ALL_SUBJECTS   // ["maths", "francais", "arabe"]
TestDataBuilder.SessionStatus.ACTIVE    // "active"
```

## 🚀 Exécution des Tests

### Tous les tests
```bash
cd backend/assessment-service
mvn test
```

### Tests unitaires uniquement
```bash
mvn test -Dtest=*Test
```

### Tests d'intégration uniquement
```bash
mvn test -Dtest=*IntegrationTest
```

### Test spécifique
```bash
mvn test -Dtest=PlacementTestServiceTest#testGetPlacementTestsBySubject_Success
```

### Avec rapport de couverture
```bash
mvn clean test jacoco:report
```

Le rapport sera généré dans `target/site/jacoco/index.html`

## 📊 Couverture de Code

### Objectifs de Couverture
- **Services :** ≥ 80%
- **Controllers :** ≥ 75%
- **Repositories :** ≥ 70%
- **Global :** ≥ 75%

### Vérifier la Couverture
```bash
mvn verify
```

Ajoutez à `pom.xml` pour enforcer la couverture :
```xml
<plugin>
    <groupId>org.jacoco</groupId>
    <artifactId>jacoco-maven-plugin</artifactId>
    <version>0.8.8</version>
    <executions>
        <execution>
            <goals>
                <goal>prepare-agent</goal>
            </goals>
        </execution>
        <execution>
            <id>report</id>
            <phase>test</phase>
            <goals>
                <goal>report</goal>
            </goals>
        </execution>
        <execution>
            <id>check</id>
            <goals>
                <goal>check</goal>
            </goals>
            <configuration>
                <rules>
                    <rule>
                        <element>PACKAGE</element>
                        <limits>
                            <limit>
                                <counter>LINE</counter>
                                <value>COVEREDRATIO</value>
                                <minimum>0.75</minimum>
                            </limit>
                        </limits>
                    </rule>
                </rules>
            </configuration>
        </execution>
    </executions>
</plugin>
```

## 🧩 Configuration de Test

### application-test.properties
- Base de données H2 en mémoire
- Mode PostgreSQL pour compatibilité
- Logs SQL activés
- Découverte de services désactivée

### Base de données H2
Les tests utilisent H2 en mode PostgreSQL pour simuler le comportement de production tout en restant rapides et isolés.

## 📝 Bonnes Pratiques

### 1. Isolation des Tests
Chaque test est indépendant et ne dépend pas de l'état laissé par d'autres tests.

### 2. Nommage des Tests
```java
@Test
void test[Méthode]_[Scénario]_[RésultatAttendu]()
```

Exemple : `testProcessTestResult_PassingTest_MoveUp()`

### 3. Structure AAA (Arrange-Act-Assert)
```java
@Test
void testExample() {
    // Arrange (Given) - Préparer les données
    PlacementTest test = createTest();
    
    // Act (When) - Exécuter l'action
    PlacementTestDto result = service.getTest(test.getId());
    
    // Assert (Then) - Vérifier le résultat
    assertNotNull(result);
    assertEquals("maths", result.getSubject());
}
```

### 4. Utilisation de @BeforeEach
Initialiser les données communes dans `@BeforeEach` pour éviter la duplication.

### 5. Tests Paramétrés
Pour tester plusieurs scénarios similaires :
```java
@ParameterizedTest
@ValueSource(strings = {"maths", "francais", "arabe"})
void testGetPlacementTests(String subject) {
    // Test pour chaque matière
}
```

## 🐛 Débogage des Tests

### Activer les logs détaillés
Dans `application-test.properties` :
```properties
logging.level.com.tarl.assessmentservice=DEBUG
logging.level.org.hibernate.SQL=DEBUG
```

### Exécuter en mode debug
```bash
mvn test -Dmaven.surefire.debug
```

Puis connecter votre IDE sur le port 5005.

## 🔄 Intégration Continue (CI/CD)

### GitHub Actions
Créer `.github/workflows/test.yml` :
```yaml
name: Tests

on: [push, pull_request]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
      - name: Run tests
        run: mvn test
      - name: Generate coverage report
        run: mvn jacoco:report
      - name: Upload coverage
        uses: codecov/codecov-action@v3
```

## 📚 Ressources

- [JUnit 5 Documentation](https://junit.org/junit5/docs/current/user-guide/)
- [Mockito Documentation](https://javadoc.io/doc/org.mockito/mockito-core/latest/org/mockito/Mockito.html)
- [Spring Boot Testing](https://docs.spring.io/spring-boot/docs/current/reference/html/features.html#features.testing)
- [AssertJ Documentation](https://assertj.github.io/doc/)

## 🎯 Prochaines Étapes

- [ ] Ajouter des tests pour les autres contrôleurs (TarlTestController, etc.)
- [ ] Implémenter des tests de performance
- [ ] Ajouter des tests de sécurité
- [ ] Créer des tests end-to-end avec Testcontainers
- [ ] Ajouter la validation des données avec Bean Validation

## 📞 Support

Pour toute question sur les tests, contactez l'équipe de développement ou consultez la documentation du projet.

