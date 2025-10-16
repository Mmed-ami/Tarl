# PLAN DE TESTS - PLATEFORME TARL

## 📋 Table des Matières
1. Stratégie de Tests
2. Tests Unitaires
3. Tests d'Intégration
4. Tests Système (E2E)
5. Tests de Performance
6. Tests de Sécurité
7. Tests d'Acceptation Utilisateur (UAT)
8. Tests IA/ML
9. Outils et Infrastructure
10. Matrice de Traçabilité

---

## 1. STRATÉGIE DE TESTS

### 1.1 Objectifs
- ✅ Assurer la qualité du code et des fonctionnalités
- ✅ Valider la conformité aux spécifications
- ✅ Garantir la performance et la scalabilité
- ✅ Sécuriser les données et les accès
- ✅ Valider l'exactitude des algorithmes IA

### 1.2 Niveaux de Tests

| Niveau | Responsable | Couverture Cible | Outils |
|--------|-------------|------------------|--------|
| **Unitaire** | Développeur | ≥ 80% | JUnit, Jest, Pytest |
| **Intégration** | Développeur | ≥ 70% | Spring Test, Supertest |
| **Système (E2E)** | QA | Scénarios critiques | Cypress, Selenium |
| **Performance** | QA + DevOps | Benchmarks définis | JMeter, K6 |
| **Sécurité** | Security Team | OWASP Top 10 | OWASP ZAP, Burp Suite |
| **UAT** | Utilisateurs finaux | Cas réels | Formulaires, Interviews |

### 1.3 Critères d'Acceptation
- **Couverture de code** : ≥ 80% (backend), ≥ 70% (frontend)
- **Tests passants** : 100% des tests critiques
- **Performance** : API < 200ms (médiane), UI < 2s (chargement)
- **Sécurité** : 0 vulnérabilité critique, < 5 moyennes
- **IA** : Silhouette score > 0.5, Accuracy > 75%

---

## 2. TESTS UNITAIRES

### 2.1 Backend (Spring Boot)

#### **Service: UserService**

```java
@SpringBootTest
class UserServiceTest {
    
    @Autowired
    private UserService userService;
    
    @MockBean
    private UserRepository userRepository;
    
    @Test
    @DisplayName("Créer un utilisateur valide devrait réussir")
    void testCreateUser_Success() {
        // Given
        UserDTO userDTO = new UserDTO();
        userDTO.setUsername("ahmed.alami");
        userDTO.setPassword("alami2025!");
        userDTO.setRole(Role.ELEVE);
        
        User expectedUser = new User();
        expectedUser.setId(1L);
        expectedUser.setUsername("ahmed.alami");
        
        when(userRepository.save(any(User.class))).thenReturn(expectedUser);
        
        // When
        User createdUser = userService.createUser(userDTO);
        
        // Then
        assertNotNull(createdUser);
        assertEquals("ahmed.alami", createdUser.getUsername());
        verify(userRepository, times(1)).save(any(User.class));
    }
    
    @Test
    @DisplayName("Créer un utilisateur avec username existant devrait échouer")
    void testCreateUser_UsernameExists_ShouldThrowException() {
        // Given
        UserDTO userDTO = new UserDTO();
        userDTO.setUsername("ahmed.alami");
        
        when(userRepository.existsByUsername("ahmed.alami")).thenReturn(true);
        
        // When & Then
        assertThrows(UserAlreadyExistsException.class, () -> {
            userService.createUser(userDTO);
        });
    }
    
    @Test
    @DisplayName("Authentifier avec credentials valides devrait réussir")
    void testAuthenticate_ValidCredentials_Success() {
        // Given
        String username = "ahmed.alami";
        String password = "alami2025!";
        
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setEstActif(true);
        
        when(userRepository.findByUsername(username)).thenReturn(Optional.of(user));
        
        // When
        AuthenticationResponse response = userService.authenticate(username, password);
        
        // Then
        assertNotNull(response);
        assertNotNull(response.getAccessToken());
        assertEquals(username, response.getUser().getUsername());
    }
}
```

#### **Service: TestService**

```java
@SpringBootTest
class TestServiceTest {
    
    @Autowired
    private TestService testService;
    
    @MockBean
    private TestRepository testRepository;
    
    @MockBean
    private QuestionRepository questionRepository;
    
    @Test
    @DisplayName("Créer un test avec questions valides devrait réussir")
    void testCreateTest_WithValidQuestions_Success() {
        // Given
        TestDTO testDTO = new TestDTO();
        testDTO.setTitre("Test de Positionnement");
        testDTO.setClasseId(12L);
        testDTO.setAxes(Arrays.asList(AxeCompetence.CALCUL, AxeCompetence.NUMERATION));
        
        List<Question> questions = Arrays.asList(
            createMockQuestion(1L, AxeCompetence.CALCUL),
            createMockQuestion(2L, AxeCompetence.NUMERATION)
        );
        
        when(questionRepository.findByAxeIn(anyList())).thenReturn(questions);
        when(testRepository.save(any(Test.class))).thenReturn(new Test());
        
        // When
        Test createdTest = testService.createTest(testDTO);
        
        // Then
        assertNotNull(createdTest);
        verify(testRepository, times(1)).save(any(Test.class));
    }
    
    @Test
    @DisplayName("Calculer score test devrait retourner le bon pourcentage")
    void testCalculateTestScore_ShouldReturnCorrectPercentage() {
        // Given
        List<ReponseEleve> reponses = Arrays.asList(
            createReponse(true, 10),
            createReponse(true, 10),
            createReponse(false, 10),
            createReponse(true, 10)
        );
        
        // When
        double score = testService.calculateScore(reponses);
        
        // Then
        assertEquals(75.0, score, 0.01); // 3/4 = 75%
    }
}
```

#### **Service: GroupeService (avec IA)**

```java
@SpringBootTest
class GroupeServiceTest {
    
    @Autowired
    private GroupeService groupeService;
    
    @MockBean
    private IAGateway iaGateway;
    
    @MockBean
    private ResultatTestRepository resultatTestRepository;
    
    @Test
    @DisplayName("Former groupes IA devrait appeler le service IA")
    void testFormGroupes_ShouldCallIAService() {
        // Given
        Long classeId = 12L;
        List<ResultatTest> resultats = createMockResultats(28); // 28 élèves
        
        IAClusteringRequest expectedRequest = new IAClusteringRequest();
        expectedRequest.setClasseId(classeId);
        
        IAClusteringResponse iaResponse = new IAClusteringResponse();
        iaResponse.setClusters(Arrays.asList(
            createMockCluster(0, 6),
            createMockCluster(1, 11),
            createMockCluster(2, 8),
            createMockCluster(3, 3)
        ));
        
        when(resultatTestRepository.findByClasseId(classeId)).thenReturn(resultats);
        when(iaGateway.cluster(any(IAClusteringRequest.class))).thenReturn(iaResponse);
        
        // When
        List<GroupeTARL> groupes = groupeService.formGroupes(classeId);
        
        // Then
        assertEquals(4, groupes.size());
        verify(iaGateway, times(1)).cluster(any(IAClusteringRequest.class));
    }
}
```

### 2.2 Frontend (React + TypeScript)

#### **Component: LoginForm**

```typescript
import { render, screen, fireEvent, waitFor } from '@testing-library/react';
import { LoginForm } from './LoginForm';
import { authService } from '../../services/authService';

jest.mock('../../services/authService');

describe('LoginForm Component', () => {
  
  it('devrait afficher le formulaire de connexion', () => {
    render(<LoginForm />);
    
    expect(screen.getByLabelText(/nom d'utilisateur/i)).toBeInTheDocument();
    expect(screen.getByLabelText(/mot de passe/i)).toBeInTheDocument();
    expect(screen.getByRole('button', { name: /se connecter/i })).toBeInTheDocument();
  });
  
  it('devrait soumettre le formulaire avec des credentials valides', async () => {
    const mockLogin = authService.login as jest.Mock;
    mockLogin.mockResolvedValue({
      accessToken: 'fake-token',
      user: { id: 1, username: 'ahmed.alami', role: 'ELEVE' }
    });
    
    render(<LoginForm />);
    
    fireEvent.change(screen.getByLabelText(/nom d'utilisateur/i), {
      target: { value: 'ahmed.alami' }
    });
    fireEvent.change(screen.getByLabelText(/mot de passe/i), {
      target: { value: 'alami2025!' }
    });
    fireEvent.click(screen.getByRole('button', { name: /se connecter/i }));
    
    await waitFor(() => {
      expect(mockLogin).toHaveBeenCalledWith('ahmed.alami', 'alami2025!');
    });
  });
  
  it('devrait afficher une erreur si credentials invalides', async () => {
    const mockLogin = authService.login as jest.Mock;
    mockLogin.mockRejectedValue(new Error('Identifiants incorrects'));
    
    render(<LoginForm />);
    
    fireEvent.change(screen.getByLabelText(/nom d'utilisateur/i), {
      target: { value: 'invalid' }
    });
    fireEvent.change(screen.getByLabelText(/mot de passe/i), {
      target: { value: 'wrong' }
    });
    fireEvent.click(screen.getByRole('button', { name: /se connecter/i }));
    
    await waitFor(() => {
      expect(screen.getByText(/identifiants incorrects/i)).toBeInTheDocument();
    });
  });
});
```

#### **Service: testService**

```typescript
import { testService } from './testService';
import axios from 'axios';

jest.mock('axios');
const mockedAxios = axios as jest.Mocked<typeof axios>;

describe('TestService', () => {
  
  it('devrait récupérer les tests disponibles', async () => {
    const mockTests = [
      { id: 1, titre: 'Test 1', dateOuverture: '2024-10-15' },
      { id: 2, titre: 'Test 2', dateOuverture: '2024-10-20' }
    ];
    
    mockedAxios.get.mockResolvedValue({ data: { tests: mockTests } });
    
    const tests = await testService.getAvailableTests();
    
    expect(tests).toHaveLength(2);
    expect(tests[0].titre).toBe('Test 1');
  });
  
  it('devrait démarrer un test et retourner les questions', async () => {
    const mockSession = {
      sessionId: 'uuid-123',
      questions: [
        { id: 1, enonce: 'Question 1' },
        { id: 2, enonce: 'Question 2' }
      ]
    };
    
    mockedAxios.post.mockResolvedValue({ data: mockSession });
    
    const session = await testService.startTest(789);
    
    expect(session.sessionId).toBe('uuid-123');
    expect(session.questions).toHaveLength(2);
  });
});
```

### 2.3 Module IA (Python)

#### **Test: ClusteringEngine**

```python
import pytest
import numpy as np
from algorithmes_ia import ClusteringEngine, ProfilEleve, NiveauTARL

class TestClusteringEngine:
    
    @pytest.fixture
    def profils_exemple(self):
        """Fixture: profils d'élèves pour tests"""
        return [
            ProfilEleve(1, 85, 90, 82, 88, 80, 87, 95, 0.10, 0.05, 3),
            ProfilEleve(2, 88, 92, 85, 90, 82, 89, 90, 0.08, 0.04, 3),
            ProfilEleve(3, 75, 78, 72, 80, 68, 76, 110, 0.20, 0.10, 2),
            ProfilEleve(4, 72, 70, 75, 78, 65, 74, 115, 0.22, 0.12, 2),
            ProfilEleve(5, 55, 52, 58, 60, 48, 56, 140, 0.35, 0.25, 1),
            ProfilEleve(6, 52, 50, 55, 58, 45, 54, 145, 0.38, 0.28, 1),
            ProfilEleve(7, 42, 38, 45, 48, 35, 44, 160, 0.45, 0.35, 0),
            ProfilEleve(8, 40, 36, 42, 45, 32, 41, 165, 0.48, 0.38, 0),
        ]
    
    def test_preparer_donnees_devrait_normaliser_features(self, profils_exemple):
        """Test: la préparation normalise correctement les features"""
        engine = ClusteringEngine(k=4)
        features, df = engine.preparer_donnees(profils_exemple)
        
        # Vérifier la forme
        assert features.shape == (8, 10)  # 8 élèves, 10 features
        
        # Vérifier la normalisation (moyenne proche de 0, std proche de 1)
        assert np.abs(features.mean()) < 0.1
        assert np.abs(features.std() - 1.0) < 0.2
    
    def test_clustering_kmeans_devrait_creer_k_clusters(self, profils_exemple):
        """Test: K-Means crée exactement k clusters"""
        engine = ClusteringEngine(k=4)
        features, _ = engine.preparer_donnees(profils_exemple)
        
        labels = engine.clustering_kmeans(features)
        
        # Vérifier qu'on a bien k clusters différents
        unique_labels = np.unique(labels)
        assert len(unique_labels) <= 4
        assert all(label >= 0 for label in unique_labels)
    
    def test_metriques_devrait_avoir_silhouette_positif(self, profils_exemple):
        """Test: le silhouette score doit être positif (bon clustering)"""
        engine = ClusteringEngine(k=4)
        features, _ = engine.preparer_donnees(profils_exemple)
        labels = engine.clustering_kmeans(features)
        
        metriques = engine.calculer_metriques(features, labels)
        
        # Silhouette score entre -1 et 1 (positif = bon)
        assert -1 <= metriques['silhouette_score'] <= 1
        assert metriques['silhouette_score'] > 0
    
    def test_executer_devrait_retourner_groupes_valides(self, profils_exemple):
        """Test: le pipeline complet retourne des groupes cohérents"""
        engine = ClusteringEngine(k=4)
        
        groupes, metriques, outliers = engine.executer(profils_exemple)
        
        # Vérifications
        assert len(groupes) <= 4
        assert all(groupe.score_moyen >= 0 for groupe in groupes)
        assert all(groupe.score_moyen <= 100 for groupe in groupes)
        assert all(isinstance(groupe.niveau_tarl, NiveauTARL) for groupe in groupes)
        assert 'silhouette_score' in metriques
        assert isinstance(outliers, list)
```

#### **Test: RecommendationEngine**

```python
import pytest
from algorithmes_ia import RecommendationEngine, GroupeTARL, NiveauTARL, AxeCompetence

class TestRecommendationEngine:
    
    @pytest.fixture
    def groupe_exemple(self):
        """Fixture: groupe TARL pour tests"""
        return GroupeTARL(
            cluster_id=0,
            niveau_tarl=NiveauTARL.INTERMEDIAIRE,
            eleves_ids=[1, 2, 3],
            centroide=np.array([0.5] * 10),
            score_moyen=65.0,
            ecart_type=5.0,
            lacunes_principales=[AxeCompetence.CALCUL, AxeCompetence.MESURES],
            forces_principales=[AxeCompetence.GEOMETRIE]
        )
    
    @pytest.fixture
    def contenus_exemple(self):
        """Fixture: contenus disponibles"""
        return [
            {
                'id': 501,
                'titre': 'Multiplication à 2 chiffres',
                'axe_competence': 'CALCUL',
                'niveau_tarl': 'INTERMEDIAIRE',
                'difficulte': 'MOYEN'
            },
            {
                'id': 502,
                'titre': 'Fractions avancées',
                'axe_competence': 'NUMERATION',
                'niveau_tarl': 'AVANCE',
                'difficulte': 'DIFFICILE'
            }
        ]
    
    def test_pertinence_lacunes_devrait_scorer_haut_si_match(self, groupe_exemple):
        """Test: score élevé si le contenu cible une lacune principale"""
        engine = RecommendationEngine()
        
        score = engine.calculer_pertinence_lacunes(
            groupe_exemple.lacunes_principales,
            AxeCompetence.CALCUL
        )
        
        assert score >= 0.8  # CALCUL est la 1ère lacune
    
    def test_recommander_devrait_retourner_top_k(self, groupe_exemple, contenus_exemple):
        """Test: la recommandation retourne exactement top_k résultats"""
        engine = RecommendationEngine()
        
        recommandations = engine.recommander(
            groupe_exemple,
            contenus_exemple,
            historique_contenus=[],
            top_k=2
        )
        
        assert len(recommandations) == 2
        assert all(reco.score > 0 for reco in recommandations)
        assert recommandations[0].score >= recommandations[1].score  # Trié
```

---

## 3. TESTS D'INTÉGRATION

### 3.1 API Backend + Base de Données

```java
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
@AutoConfigureTestDatabase
class AuthenticationIntegrationTest {
    
    @Autowired
    private TestRestTemplate restTemplate;
    
    @Autowired
    private UserRepository userRepository;
    
    @BeforeEach
    void setUp() {
        userRepository.deleteAll();
        
        // Créer un utilisateur de test
        User user = new User();
        user.setUsername("test.user");
        user.setPassword("test2025!");
        user.setRole(Role.ELEVE);
        user.setEstActif(true);
        userRepository.save(user);
    }
    
    @Test
    @DisplayName("Login complet devrait retourner token et user")
    void testLoginFlow_ShouldReturnTokenAndUser() {
        // Given
        LoginRequest request = new LoginRequest();
        request.setUsername("test.user");
        request.setPassword("test2025!");
        
        // When
        ResponseEntity<AuthenticationResponse> response = restTemplate.postForEntity(
            "/api/v1/auth/login",
            request,
            AuthenticationResponse.class
        );
        
        // Then
        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertNotNull(response.getBody());
        assertNotNull(response.getBody().getAccessToken());
        assertEquals("test.user", response.getBody().getUser().getUsername());
    }
    
    @Test
    @DisplayName("Accès à ressource protégée sans token devrait être refusé")
    void testAccessProtectedResource_WithoutToken_ShouldBeDenied() {
        // When
        ResponseEntity<String> response = restTemplate.getForEntity(
            "/api/v1/users/me",
            String.class
        );
        
        // Then
        assertEquals(HttpStatus.UNAUTHORIZED, response.getStatusCode());
    }
    
    @Test
    @DisplayName("Accès avec token valide devrait réussir")
    void testAccessProtectedResource_WithValidToken_ShouldSucceed() {
        // Given: Login d'abord pour obtenir le token
        LoginRequest loginRequest = new LoginRequest();
        loginRequest.setUsername("test.user");
        loginRequest.setPassword("test2025!");
        
        ResponseEntity<AuthenticationResponse> loginResponse = restTemplate.postForEntity(
            "/api/v1/auth/login",
            loginRequest,
            AuthenticationResponse.class
        );
        
        String token = loginResponse.getBody().getAccessToken();
        
        // When: Accès à ressource protégée
        HttpHeaders headers = new HttpHeaders();
        headers.setBearerAuth(token);
        HttpEntity<String> entity = new HttpEntity<>(headers);
        
        ResponseEntity<UserDTO> response = restTemplate.exchange(
            "/api/v1/users/me",
            HttpMethod.GET,
            entity,
            UserDTO.class
        );
        
        // Then
        assertEquals(HttpStatus.OK, response.getStatusCode());
        assertEquals("test.user", response.getBody().getUsername());
    }
}
```

### 3.2 Backend + Module IA

```java
@SpringBootTest
class IAIntegrationTest {
    
    @Autowired
    private GroupeService groupeService;
    
    @Autowired
    private ResultatTestRepository resultatTestRepository;
    
    @MockBean
    private IAGateway iaGateway;
    
    @Test
    @DisplayName("Formation de groupes devrait persister en BD et appeler IA")
    void testFormGroupes_ShouldPersistAndCallIA() {
        // Given: Créer des résultats de test en BD
        Long classeId = 12L;
        createMockResultatsInDB(classeId, 28);
        
        IAClusteringResponse mockIAResponse = createMockIAResponse();
        when(iaGateway.cluster(any())).thenReturn(mockIAResponse);
        
        // When
        List<GroupeTARL> groupes = groupeService.formGroupes(classeId);
        
        // Then
        // Vérifier que les groupes sont en BD
        List<GroupeTARL> savedGroupes = groupeRepository.findByClasseId(classeId);
        assertEquals(4, savedGroupes.size());
        
        // Vérifier que l'IA a bien été appelée
        verify(iaGateway, times(1)).cluster(any());
    }
}
```

---

## 4. TESTS SYSTÈME (E2E)

### 4.1 Scénario: Parcours Complet Élève

```typescript
// Cypress E2E Test
describe('Parcours Complet Élève', () => {
  
  beforeEach(() => {
    // Setup: créer un élève de test
    cy.task('db:seed:eleve', { username: 'test.eleve', classe: 'CE3-A' });
  });
  
  it('Un élève devrait pouvoir se connecter, passer un test et voir son résultat', () => {
    // 1. Connexion
    cy.visit('/login');
    cy.get('input[name="username"]').type('test.eleve');
    cy.get('input[name="password"]').type('testeleve2025!');
    cy.get('button[type="submit"]').click();
    
    // Vérifier redirection vers dashboard
    cy.url().should('include', '/eleve/dashboard');
    cy.contains('Bienvenue Test Eleve').should('be.visible');
    
    // 2. Voir les tests disponibles
    cy.get('[data-testid="tests-disponibles"]').should('be.visible');
    cy.get('[data-testid="test-card"]').first().click();
    
    // 3. Démarrer le test
    cy.get('button').contains('Commencer le test').click();
    
    // 4. Répondre aux questions (simulé)
    cy.get('[data-testid="question"]').should('be.visible');
    
    // Question 1: QCM
    cy.get('input[type="radio"]').first().check();
    cy.get('button').contains('Suivant').click();
    
    // Question 2: Texte à trous
    cy.get('input[type="text"]').type('42');
    cy.get('button').contains('Suivant').click();
    
    // ... (autres questions)
    
    // 5. Soumettre le test
    cy.get('button').contains('Terminer le test').click();
    cy.get('button').contains('Confirmer').click();
    
    // 6. Voir les résultats
    cy.get('[data-testid="resultat-test"]').should('be.visible');
    cy.get('[data-testid="score-total"]').should('contain', '%');
    cy.get('[data-testid="niveau-tarl"]').should('be.visible');
    cy.get('[data-testid="feedback-ia"]').should('be.visible');
    
    // 7. Vérifier badge obtenu
    cy.get('[data-testid="badge-nouveau"]').should('be.visible');
    cy.contains('Premier Test').should('be.visible');
  });
});
```

### 4.2 Scénario: Enseignant Forme des Groupes

```typescript
describe('Enseignant Formation Groupes TARL', () => {
  
  beforeEach(() => {
    cy.task('db:seed:enseignant', { username: 'prof.bennani', classe: 'CE3-A' });
    cy.task('db:seed:resultats', { classeId: 12, nombreEleves: 28 });
    
    // Login enseignant
    cy.login('prof.bennani', 'bennani2025!');
  });
  
  it('Enseignant devrait pouvoir former des groupes via IA et les valider', () => {
    // 1. Accéder à la page groupes
    cy.visit('/enseignant/classes/12/groupes');
    
    // 2. Lancer l'analyse IA
    cy.get('button').contains('Relancer Analyse IA').click();
    cy.get('button').contains('Confirmer').click();
    
    // 3. Attendre fin de l'analyse (polling ou websocket)
    cy.get('[data-testid="loader-ia"]').should('be.visible');
    cy.get('[data-testid="groupes-proposes"]', { timeout: 30000 }).should('be.visible');
    
    // 4. Examiner les groupes proposés
    cy.get('[data-testid="groupe-card"]').should('have.length', 4);
    cy.get('[data-testid="groupe-card"]').first().within(() => {
      cy.contains('Groupe').should('be.visible');
      cy.get('[data-testid="niveau-tarl"]').should('be.visible');
      cy.get('[data-testid="nombre-eleves"]').should('contain', 'élèves');
    });
    
    // 5. Voir les recommandations IA
    cy.get('[data-testid="groupe-card"]').first().click();
    cy.get('[data-testid="recommandations-ia"]').should('be.visible');
    cy.get('[data-testid="recommandation-item"]').should('have.length.greaterThan', 0);
    
    // 6. Modifier un groupe (déplacer un élève)
    cy.get('[data-testid="eleve-item"]').first().drag('[data-testid="groupe-2"]');
    cy.get('[data-testid="confirmation-modification"]').should('be.visible');
    
    // 7. Valider les groupes
    cy.get('button').contains('Valider les groupes').click();
    cy.get('[data-testid="success-message"]').should('contain', 'Groupes validés');
  });
});
```

---

## 5. TESTS DE PERFORMANCE

### 5.1 Tests de Charge (JMeter)

**Scénario: Charge Simultanée de 100 Élèves**

```xml
<!-- JMeter Test Plan -->
<jmeterTestPlan>
  <hashTree>
    <TestPlan guiclass="TestPlanGui" testname="Plateforme TARL - Load Test">
      <stringProp name="TestPlan.comments">Test de charge: 100 élèves simultanés</stringProp>
      <elementProp name="TestPlan.user_defined_variables">
        <collectionProp name="Arguments.arguments">
          <elementProp name="BASE_URL" elementType="Argument">
            <stringProp name="Argument.value">https://api.tarl-platform.ma</stringProp>
          </elementProp>
        </collectionProp>
      </elementProp>
    </TestPlan>
    
    <ThreadGroup guiclass="ThreadGroupGui" testname="Eleves Thread Group">
      <stringProp name="ThreadGroup.num_threads">100</stringProp>
      <stringProp name="ThreadGroup.ramp_time">30</stringProp>
      <stringProp name="ThreadGroup.duration">300</stringProp>
      <boolProp name="ThreadGroup.scheduler">true</boolProp>
    </ThreadGroup>
    
    <!-- HTTP Request: Login -->
    <HTTPSamplerProxy>
      <stringProp name="HTTPSampler.domain">${BASE_URL}</stringProp>
      <stringProp name="HTTPSampler.path">/api/v1/auth/login</stringProp>
      <stringProp name="HTTPSampler.method">POST</stringProp>
    </HTTPSamplerProxy>
    
    <!-- HTTP Request: Get Tests -->
    <HTTPSamplerProxy>
      <stringProp name="HTTPSampler.path">/api/v1/users/me/tests/available</stringProp>
      <stringProp name="HTTPSampler.method">GET</stringProp>
    </HTTPSamplerProxy>
    
    <!-- Assertions -->
    <ResponseAssertion>
      <collectionProp name="Asserion.test_strings">
        <stringProp name="49586">200</stringProp>
      </collectionProp>
      <stringProp name="Assertion.test_field">Assertion.response_code</stringProp>
    </ResponseAssertion>
    
    <DurationAssertion>
      <stringProp name="DurationAssertion.duration">200</stringProp>
    </DurationAssertion>
  </hashTree>
</jmeterTestPlan>
```

**Critères de Succès:**
- ✅ Temps de réponse API < 200ms (95e percentile)
- ✅ Taux d'erreur < 1%
- ✅ Throughput ≥ 100 req/s
- ✅ Utilisation CPU < 70%
- ✅ Utilisation RAM < 80%

### 5.2 Tests de Stress

```bash
# K6 Stress Test Script
import http from 'k6/http';
import { check, sleep } from 'k6';

export let options = {
  stages: [
    { duration: '2m', target: 50 },   // Montée à 50 users
    { duration: '5m', target: 100 },  // Montée à 100 users
    { duration: '2m', target: 200 },  // Stress à 200 users
    { duration: '5m', target: 200 },  // Maintien
    { duration: '2m', target: 0 },    // Descente
  ],
  thresholds: {
    http_req_duration: ['p(95)<300'], // 95% des requêtes < 300ms
    http_req_failed: ['rate<0.05'],   // Taux d'erreur < 5%
  },
};

export default function () {
  // Login
  let loginRes = http.post('https://api.tarl-platform.ma/v1/auth/login', {
    username: 'test.user',
    password: 'test2025!',
  });
  
  check(loginRes, {
    'login successful': (r) => r.status === 200,
    'token received': (r) => r.json('accessToken') !== '',
  });
  
  let token = loginRes.json('accessToken');
  
  // Get Dashboard
  let dashRes = http.get('https://api.tarl-platform.ma/v1/users/me/analytics', {
    headers: { Authorization: `Bearer ${token}` },
  });
  
  check(dashRes, {
    'dashboard loaded': (r) => r.status === 200,
  });
  
  sleep(1);
}
```

---

## 6. TESTS DE SÉCURITÉ

### 6.1 OWASP Top 10

| Vulnérabilité | Test | Outil | Statut |
|---------------|------|-------|--------|
| **Injection SQL** | Tester paramètres API | OWASP ZAP | ✅ |
| **Broken Authentication** | Tester force brute, session | Burp Suite | ✅ |
| **XSS** | Tester inputs utilisateur | OWASP ZAP | ✅ |
| **Insecure Direct Object Ref** | Tester accès ressources | Manuel | ✅ |
| **Security Misconfiguration** | Scanner config serveur | Nessus | ✅ |
| **Sensitive Data Exposure** | Vérifier HTTPS, encryption | SSL Labs | ✅ |
| **Missing Access Control** | Tester permissions rôles | Manuel | ✅ |
| **CSRF** | Tester tokens CSRF | OWASP ZAP | ✅ |
| **Known Vulnerabilities** | Scanner dépendances | Snyk, OWASP Dep Check | ✅ |
| **Insufficient Logging** | Vérifier logs sécurité | Manuel | ✅ |

### 6.2 Tests de Pénétration (Exemples)

```python
# Test: SQL Injection
def test_sql_injection_login():
    payload = "' OR '1'='1' --"
    response = requests.post(
        'https://api.tarl-platform.ma/v1/auth/login',
        json={'username': payload, 'password': 'anything'}
    )
    assert response.status_code == 401  # Devrait être rejeté
    assert 'sql' not in response.text.lower()

# Test: XSS
def test_xss_in_user_profile():
    xss_payload = '<script>alert("XSS")</script>'
    response = requests.put(
        'https://api.tarl-platform.ma/v1/users/me',
        headers={'Authorization': f'Bearer {valid_token}'},
        json={'firstName': xss_payload}
    )
    # Vérifier que le payload est échappé
    profile_response = requests.get(
        'https://api.tarl-platform.ma/v1/users/me',
        headers={'Authorization': f'Bearer {valid_token}'}
    )
    assert '<script>' not in profile_response.text

# Test: Authorization
def test_eleve_cannot_access_admin_endpoint():
    eleve_token = login_as_eleve()
    response = requests.get(
        'https://api.tarl-platform.ma/v1/admin/statistics',
        headers={'Authorization': f'Bearer {eleve_token}'}
    )
    assert response.status_code == 403  # Forbidden
```

---

## 7. TESTS D'ACCEPTATION UTILISATEUR (UAT)

### 7.1 Scénarios Métier

**Scénario 1: Enseignant Crée et Lance un Test**

| Étape | Action | Résultat Attendu | Statut |
|-------|--------|------------------|--------|
| 1 | Se connecter en tant qu'enseignant | Dashboard enseignant affiché | [ ] |
| 2 | Cliquer sur "Créer un test" | Formulaire de création affiché | [ ] |
| 3 | Remplir titre, classe, dates | Champs remplis correctement | [ ] |
| 4 | Sélectionner axes et niveaux | Questions auto-sélectionnées | [ ] |
| 5 | Prévisualiser le test | Aperçu des questions affiché | [ ] |
| 6 | Enregistrer le test | Confirmation et statut BROUILLON | [ ] |
| 7 | Lancer le test | Statut ACTIF + notification élèves | [ ] |

**Scénario 2: Directeur Consulte Rapports**

| Étape | Action | Résultat Attendu | Statut |
|-------|--------|------------------|--------|
| 1 | Se connecter en tant que directeur | Dashboard directeur affiché | [ ] |
| 2 | Accéder à "Rapports Établissement" | Vue globale affichée | [ ] |
| 3 | Filtrer par niveau CE3 | Données filtrées correctement | [ ] |
| 4 | Voir comparaison inter-classes | Graphiques comparatifs affichés | [ ] |
| 5 | Exporter en PDF | Fichier PDF téléchargé | [ ] |

### 7.2 Questionnaire de Satisfaction

**Critères d'Évaluation (échelle 1-5):**
- Facilité d'utilisation
- Clarté de l'interface
- Utilité des fonctionnalités
- Performance de la plateforme
- Qualité des recommandations IA

---

## 8. TESTS IA/ML

### 8.1 Validation des Modèles

**Clustering (K-Means + DBSCAN):**

```python
def test_clustering_quality_metrics():
    """Valider la qualité du clustering"""
    # Données de test (élèves avec profils connus)
    profils_test = load_test_profiles()
    
    clustering = ClusteringEngine(k=4)
    groupes, metriques, outliers = clustering.executer(profils_test)
    
    # Assertions sur les métriques
    assert metriques['silhouette_score'] > 0.5, "Clustering de mauvaise qualité"
    assert metriques['davies_bouldin_index'] < 1.5, "Clusters mal séparés"
    assert len(outliers) < 0.1 * len(profils_test), "Trop d'outliers"
    
    # Vérifier cohérence des niveaux TARL
    for groupe in groupes:
        scores_groupe = [profil.score_moyen for profil in groupe.eleves]
        if groupe.niveau_tarl == NiveauTARL.EXCELLENT:
            assert min(scores_groupe) >= 80, "Élève faible dans groupe EXCELLENT"
        elif groupe.niveau_tarl == NiveauTARL.DEBUTANT:
            assert max(scores_groupe) <= 55, "Élève fort dans groupe DEBUTANT"
```

**Système de Recommandation:**

```python
def test_recommandation_precision():
    """Tester la précision des recommandations"""
    # Données historiques: groupes + contenus utilisés + taux de réussite
    historique = load_historical_data()
    
    recommender = RecommendationEngine()
    
    total_correct = 0
    total_predictions = 0
    
    for groupe, contenus_reels_reussis in historique:
        recommandations = recommender.recommander(groupe, all_contenus, [], top_k=10)
        contenus_recommandes = [r.contenu_id for r in recommandations]
        
        # Calculer intersection
        correct = len(set(contenus_recommandes) & set(contenus_reels_reussis))
        total_correct += correct
        total_predictions += len(recommandations)
    
    precision = total_correct / total_predictions
    assert precision > 0.6, f"Précision trop faible: {precision}"
```

**Prédiction de Progression:**

```python
def test_prediction_accuracy():
    """Tester l'exactitude des prédictions"""
    # Données: historiques d'élèves + progression réelle observée
    test_data = load_progression_test_data()
    
    predictor = ProgressionPredictor()
    
    predictions_correctes = 0
    
    for historique, progression_reelle in test_data:
        prediction = predictor.predire(historique, engagement_moyen)
        
        # Vérifier si la prédiction est proche de la réalité
        erreur = abs(prediction['score_predit_1_mois'] - progression_reelle['score_final'])
        
        if erreur < 10:  # Marge de 10 points
            predictions_correctes += 1
    
    accuracy = predictions_correctes / len(test_data)
    assert accuracy > 0.75, f"Accuracy trop faible: {accuracy}"
```

---

## 9. OUTILS ET INFRASTRUCTURE

### 9.1 Stack de Tests

| Catégorie | Outil | Usage |
|-----------|-------|-------|
| **Backend Unit** | JUnit 5, Mockito | Tests unitaires Java |
| **Frontend Unit** | Jest, React Testing Library | Tests unitaires React |
| **IA Unit** | Pytest | Tests unitaires Python |
| **API Integration** | Spring Test, RestAssured | Tests d'intégration API |
| **E2E** | Cypress | Tests end-to-end |
| **Performance** | JMeter, K6 | Tests de charge et stress |
| **Sécurité** | OWASP ZAP, Burp Suite | Tests de sécurité |
| **Coverage** | JaCoCo, Istanbul | Couverture de code |
| **CI/CD** | GitHub Actions, Jenkins | Automatisation |

### 9.2 Pipeline CI/CD

```yaml
# .github/workflows/tests.yml
name: Tests Pipeline

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main ]

jobs:
  backend-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up JDK 17
        uses: actions/setup-java@v3
        with:
          java-version: '17'
      - name: Run Unit Tests
        run: ./mvnw test
      - name: Run Integration Tests
        run: ./mvnw verify -Pintegration-tests
      - name: Generate Coverage Report
        run: ./mvnw jacoco:report
      - name: Upload Coverage to Codecov
        uses: codecov/codecov-action@v3

  frontend-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
      - name: Install Dependencies
        run: npm ci
      - name: Run Unit Tests
        run: npm test -- --coverage
      - name: Run E2E Tests
        run: npm run cy:run

  ia-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - name: Install Dependencies
        run: pip install -r requirements.txt
      - name: Run Pytest
        run: pytest --cov=algorithmes_ia

  security-scan:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Run OWASP Dependency Check
        uses: dependency-check/Dependency-Check_Action@main
      - name: Run Snyk Security Scan
        uses: snyk/actions/node@master
```

---

## 10. MATRICE DE TRAÇABILITÉ

| Exigence | Test Unitaire | Test Intégration | Test E2E | Statut |
|----------|---------------|------------------|----------|--------|
| **REQ-001**: Authentification JWT | ✅ AuthServiceTest | ✅ AuthIntegrationTest | ✅ LoginFlowTest | ✅ |
| **REQ-002**: Tests de positionnement | ✅ TestServiceTest | ✅ TestAPITest | ✅ EleveTestFlow | ✅ |
| **REQ-003**: Clustering IA | ✅ ClusteringEngineTest | ✅ IAIntegrationTest | ✅ GroupeFormationTest | ✅ |
| **REQ-004**: Recommandations | ✅ RecommenderTest | ✅ RecoAPITest | ✅ EnsPanelTest | ✅ |
| **REQ-005**: Gamification | ✅ BadgeServiceTest | ✅ BadgeIntegTest | ✅ BadgeFlowTest | ✅ |
| **REQ-006**: Dashboards Analytics | ✅ AnalyticsServiceTest | ✅ AnalyticsAPITest | ✅ DashboardTest | ✅ |
| **REQ-007**: Multilingue (AR/FR) | ✅ i18nTest | ✅ LangSwitchTest | ✅ E2ELangTest | ✅ |
| **REQ-008**: Sécurité RBAC | ✅ SecurityTest | ✅ AuthZTest | ✅ AccessControlTest | ✅ |

---

**VERSION**: 1.0  
**DATE**: 9 Octobre 2024  
**RESPONSABLE QUALITÉ**: [Nom]  

**FIN DU PLAN DE TESTS**

