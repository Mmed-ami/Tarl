# CHAPITRE 4 : RÉALISATION ET IMPLÉMENTATION

---

## 4.1 Introduction

Après avoir présenté le contexte et la problématique (Chapitre 1), exploré l'état de l'art (Chapitre 2), et détaillé la conception du système (Chapitre 3), nous abordons maintenant la **phase de réalisation**. Ce quatrième chapitre décrit le processus de développement de la plateforme TARL, de la configuration de l'environnement jusqu'au déploiement en production.

La réalisation d'un projet informatique complexe comme le nôtre nécessite une organisation rigoureuse, l'utilisation d'outils professionnels, et le respect de bonnes pratiques de développement. Nous avons suivi une approche **Agile/Scrum** avec des sprints de 2 semaines, permettant une livraison incrémentale de fonctionnalités et une validation continue.

Ce chapitre est structuré selon les différentes composantes de la plateforme :
- **Environnement de développement** : Outils, IDEs, configuration
- **Implémentation Backend** : Microservices Spring Boot
- **Implémentation Frontend** : Application React/TypeScript
- **Module IA** : Service Python FastAPI
- **Tests et Validation** : Stratégie de test et résultats
- **Déploiement** : Conteneurisation et mise en production
- **Bilan du Projet** : Réalisations, difficultés, compétences acquises

---

## 4.2 Environnement de Développement

### 4.2.1 Outils et IDE Utilisés

#### A. Environnement Matériel et Logiciel

**Poste de Développement** :
- **OS** : Windows 10/11 Professional
- **Processeur** : Intel Core i5/i7 ou équivalent AMD
- **RAM** : 16 Go minimum (recommandé 32 Go pour Docker)
- **Stockage** : SSD 512 Go minimum
- **Écran** : 2 écrans (productivité accrue)

**Logiciels de Base** :
- **JDK** : OpenJDK 17 (Eclipse Temurin)
- **Node.js** : v18.x LTS
- **Python** : 3.11
- **PostgreSQL** : 15.4
- **Redis** : 7.2
- **Docker Desktop** : 24.x (incluant Docker Compose)
- **Git** : 2.42

#### B. IDEs (Integrated Development Environments)

**IntelliJ IDEA Ultimate** (Backend Java) :
- **Version** : 2023.2
- **Plugins** :
  - Spring Boot
  - Lombok (génération automatique getters/setters)
  - JPA Buddy (assistance pour JPA/Hibernate)
  - Database Navigator
  - Rainbow Brackets (lisibilité du code)
  - SonarLint (analyse qualité du code)
- **Configuration** :
  - Format code automatique au save (Google Java Style)
  - Optimisation des imports automatique
  - Live templates pour code récurrent

**Visual Studio Code** (Frontend React) :
- **Version** : 1.83
- **Extensions** :
  - ESLint : Linting JavaScript/TypeScript
  - Prettier : Formatage automatique du code
  - ES7+ React/Redux/React-Native snippets : Snippets pour React
  - Auto Rename Tag : Renommage automatique des balises HTML
  - GitLens : Visualisation Git avancée
  - Thunder Client : Test d'API (alternative à Postman)
  - Material Icon Theme : Icônes pour fichiers
- **Settings** :
  - Format on save activé
  - Auto import

**PyCharm Professional** (Module IA Python) :
- **Version** : 2023.2
- **Plugins** :
  - Data Science Tools
  - Jupyter Notebook Support
  - Database Navigator
- **Configuration** :
  - Virtual environment Python 3.11
  - Black formatter
  - Pylint / Flake8

#### C. Outils de Gestion de Projet

**Git / GitHub** :
- **Repository** : `https://github.com/[username]/plateforme-tarl`
- **Branches** :
  - `main` : Production
  - `develop` : Développement
  - `feature/nom-fonctionnalite` : Nouvelles fonctionnalités
  - `hotfix/bug-description` : Corrections urgentes
- **GitHub Actions** : CI/CD automatisé

**Jira** :
- **Projet** : "TARL Platform"
- **Boards** : Scrum board avec colonnes (Backlog, À Faire, En Cours, En Test, Terminé)
- **Epics** : Regroupement par module (Auth, Tests, IA, Frontend)

**Figma** :
- **Fichier** : "TARL Platform - UI Design"
- **Pages** : Wireframes, Maquettes Haute Fidélité, Composants, Icônes

---

### 4.2.2 Gestion de Versions (Git / GitHub)

#### A. Stratégie de Branching (GitFlow)

```
main (Production)
  │
  ├─── release/v1.0 ──┐
  │                   │
develop               │
  │                   │
  ├─ feature/auth-jwt ┘
  ├─ feature/tests-positionnement
  ├─ feature/clustering-ia
  ├─ feature/frontend-dashboard
  │
hotfix/fix-login-bug ─┘
```

**Workflow** :
1. Créer une branche `feature/` depuis `develop`
2. Développer la fonctionnalité
3. Commits réguliers avec messages clairs
4. Pull Request vers `develop`
5. Revue de code (auto-revue + encadrant si disponible)
6. Merge dans `develop`
7. Périodiquement, créer `release/` depuis `develop`
8. Tests complets sur `release/`
9. Merge `release/` dans `main` (production)

**Convention de Nommage des Commits** :
```
<type>(<scope>): <subject>

Types:
  - feat: Nouvelle fonctionnalité
  - fix: Correction de bug
  - docs: Documentation
  - style: Formatage (pas de changement de logique)
  - refactor: Refactoring (pas de nouvelle feature ni bug fix)
  - test: Ajout de tests
  - chore: Tâches de maintenance (dépendances, config)

Exemples:
  feat(auth): implement JWT authentication
  fix(clustering): correct silhouette score calculation
  docs(api): add swagger documentation for assessment endpoints
```

#### B. GitHub Actions (CI/CD)

**Fichier : `.github/workflows/backend-ci.yml`**
```yaml
name: Backend CI

on:
  push:
    branches: [ develop, main ]
  pull_request:
    branches: [ develop ]

jobs:
  build-and-test:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Set up JDK 17
      uses: actions/setup-java@v3
      with:
        java-version: '17'
        distribution: 'temurin'
    
    - name: Build with Maven
      run: |
        cd backend
        ./mvnw clean install -DskipTests
    
    - name: Run Tests
      run: |
        cd backend
        ./mvnw test
    
    - name: Generate Coverage Report
      run: |
        cd backend
        ./mvnw jacoco:report
    
    - name: Upload Coverage to Codecov
      uses: codecov/codecov-action@v3
```

**Fichier : `.github/workflows/frontend-ci.yml`**
```yaml
name: Frontend CI

on:
  push:
    branches: [ develop, main ]

jobs:
  build-and-test:
    runs-on: ubuntu-latest
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Node.js
      uses: actions/setup-node@v3
      with:
        node-version: '18'
    
    - name: Install Dependencies
      run: |
        cd frontend
        npm ci
    
    - name: Run Linter
      run: |
        cd frontend
        npm run lint
    
    - name: Run Tests
      run: |
        cd frontend
        npm test -- --coverage
    
    - name: Build
      run: |
        cd frontend
        npm run build
```

---

### 4.2.3 Environnements (Dev / Test / Prod)

Nous avons configuré **trois environnements distincts** pour garantir la stabilité et la qualité :

#### A. Environnement de Développement (Dev)

**Objectif** : Développement et débogage rapide

**Configuration** :
- Services lancés localement avec Docker Compose
- Bases de données avec données de test (seed data)
- Logs en mode DEBUG
- Hot reload activé (modifications de code visibles immédiatement)

**Docker Compose - dev** :
```yaml
version: '3.8'

services:
  postgres-users:
    image: postgres:15
    environment:
      POSTGRES_DB: tarl_users_dev
      POSTGRES_USER: tarl_dev
      POSTGRES_PASSWORD: dev_password
    ports:
      - "5433:5432"
    volumes:
      - ./data/dev/users:/var/lib/postgresql/data

  gateway-service:
    build: ./backend/gateway-service
    ports:
      - "8080:8080"
    environment:
      SPRING_PROFILES_ACTIVE: dev
      EUREKA_CLIENT_ENABLED: false
    depends_on:
      - user-service
      - assessment-service
```

**Accès** :
- Frontend : `http://localhost:3000`
- Gateway : `http://localhost:8080`
- Swagger : `http://localhost:8080/swagger-ui.html`
- AI Service : `http://localhost:8000/docs`

#### B. Environnement de Test (Test)

**Objectif** : Tests d'intégration et validation

**Configuration** :
- Services déployés sur serveur de test (VM ou cloud)
- Bases de données avec jeux de données réalistes (copies anonymisées de prod)
- Logs en mode INFO
- Monitoring basique

**Différences avec Dev** :
- Données plus volumineuses (500+ élèves vs 50 en dev)
- Performance proche de la production
- Tests de charge (JMeter)

#### C. Environnement de Production (Prod)

**Objectif** : Utilisation réelle par les utilisateurs finaux

**Configuration** :
- Services déployés sur cloud (AWS/GCP/Azure)
- Bases de données avec backups automatiques quotidiens
- Logs en mode WARN/ERROR uniquement
- Monitoring complet (Prometheus, Grafana)
- Alertes configurées (email, Slack)
- HTTPS avec certificat SSL (Let's Encrypt)

**Sécurité Renforcée** :
- Secrets stockés dans AWS Secrets Manager / Azure Key Vault
- Pas de logs de données sensibles
- Rate limiting strict
- WAF (Web Application Firewall)

---

## 4.3 Implémentation Backend (Spring Boot)

### 4.3.1 Architecture en Couches

Chaque microservice suit une **architecture en couches** (layered architecture) :

```
┌─────────────────────────────────────┐
│      CONTROLLER LAYER               │  ← API REST (endpoints)
│  @RestController                    │
│  - Validation des entrées           │
│  - Gestion des erreurs HTTP         │
│  - Documentation Swagger            │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       SERVICE LAYER                 │  ← Logique métier
│  @Service                           │
│  - Business logic                   │
│  - Orchestration                    │
│  - Transactions (@Transactional)    │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│     REPOSITORY LAYER                │  ← Accès aux données
│  @Repository (Spring Data JPA)      │
│  - CRUD operations                  │
│  - Requêtes personnalisées (JPQL)   │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│        DATABASE                     │  ← PostgreSQL
│  Tables, Indexes, Constraints       │
└─────────────────────────────────────┘
```

#### A. Exemple : Assessment Service

**Controller** :
```java
@RestController
@RequestMapping("/api/tests")
@RequiredArgsConstructor
@Tag(name = "Tests de Positionnement", description = "Gestion des tests TARL")
public class PlacementTestController {
    
    private final PlacementTestService testService;
    
    @PostMapping
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    @Operation(summary = "Créer un test de positionnement")
    public ResponseEntity<PlacementTestDTO> createTest(
        @Valid @RequestBody CreateTestRequest request,
        @AuthenticationPrincipal User currentUser
    ) {
        PlacementTest test = testService.createTest(request, currentUser);
        return ResponseEntity.status(HttpStatus.CREATED)
            .body(PlacementTestMapper.toDTO(test));
    }
    
    @PostMapping("/{id}/launch")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    @Operation(summary = "Lancer un test (DRAFT → ACTIVE)")
    public ResponseEntity<PlacementTestDTO> launchTest(
        @PathVariable Long id,
        @AuthenticationPrincipal User currentUser
    ) {
        PlacementTest test = testService.launchTest(id, currentUser);
        return ResponseEntity.ok(PlacementTestMapper.toDTO(test));
    }
    
    @GetMapping("/{id}/results")
    @PreAuthorize("hasAnyRole('TEACHER', 'ADMIN')")
    @Operation(summary = "Récupérer les résultats d'un test")
    public ResponseEntity<TestResultsDTO> getTestResults(
        @PathVariable Long id,
        @AuthenticationPrincipal User currentUser
    ) {
        TestResultsDTO results = testService.getTestResults(id, currentUser);
        return ResponseEntity.ok(results);
    }
    
    @ExceptionHandler(TestNotFoundException.class)
    public ResponseEntity<ErrorResponse> handleTestNotFound(TestNotFoundException ex) {
        return ResponseEntity.status(HttpStatus.NOT_FOUND)
            .body(new ErrorResponse("TEST_NOT_FOUND", ex.getMessage()));
    }
}
```

**Service** :
```java
@Service
@RequiredArgsConstructor
@Transactional
@Slf4j
public class PlacementTestService {
    
    private final PlacementTestRepository testRepository;
    private final PlacementQuestionRepository questionRepository;
    private final PlacementTestSessionRepository sessionRepository;
    private final AIServiceClient aiServiceClient;
    
    public PlacementTest createTest(CreateTestRequest request, User creator) {
        log.info("Creating placement test: {} by user: {}", request.getTitle(), creator.getId());
        
        // Validation
        validateTestDates(request.getOpeningDate(), request.getClosingDate());
        
        // Création de l'entité
        PlacementTest test = PlacementTest.builder()
            .title(request.getTitle())
            .level(request.getLevel())
            .subject(request.getSubject())
            .classId(request.getClassId())
            .creator(creator)
            .openingDate(request.getOpeningDate())
            .closingDate(request.getClosingDate())
            .durationMinutes(request.getDurationMinutes())
            .status(TestStatus.DRAFT)
            .build();
        
        test = testRepository.save(test);
        
        log.info("Test created with ID: {}", test.getId());
        
        return test;
    }
    
    public PlacementTest launchTest(Long testId, User currentUser) {
        PlacementTest test = testRepository.findById(testId)
            .orElseThrow(() -> new TestNotFoundException(testId));
        
        // Vérifier que l'utilisateur a le droit de lancer ce test
        if (!canManageTest(currentUser, test)) {
            throw new UnauthorizedException("Vous n'avez pas le droit de lancer ce test");
        }
        
        // Vérifier que le test a des questions
        long questionCount = questionRepository.countByTestId(testId);
        if (questionCount < 15) {
            throw new BusinessException("Le test doit contenir au moins 15 questions");
        }
        
        // Lancer le test
        test.setStatus(TestStatus.ACTIVE);
        test = testRepository.save(test);
        
        log.info("Test {} launched by user {}", testId, currentUser.getId());
        
        return test;
    }
    
    public TestResultsDTO getTestResults(Long testId, User currentUser) {
        // Récupérer tous les résultats du test
        List<PlacementTestResult> results = testResultRepository.findByTestId(testId);
        
        // Calculer les statistiques
        DoubleSummaryStatistics stats = results.stream()
            .mapToDouble(PlacementTestResult::getTotalScore)
            .summaryStatistics();
        
        // Distribution par niveau TARL
        Map<TarlLevel, Long> distribution = results.stream()
            .collect(Collectors.groupingBy(
                PlacementTestResult::getTarlLevelObtained,
                Collectors.counting()
            ));
        
        return TestResultsDTO.builder()
            .testId(testId)
            .totalStudents(results.size())
            .avgScore(stats.getAverage())
            .minScore(stats.getMin())
            .maxScore(stats.getMax())
            .tarlDistribution(distribution)
            .individualResults(results.stream()
                .map(PlacementTestResultMapper::toDTO)
                .collect(Collectors.toList()))
            .build();
    }
}
```

**Repository** :
```java
@Repository
public interface PlacementTestRepository extends JpaRepository<PlacementTest, Long> {
    
    // Méthodes dérivées (Spring Data génère l'implémentation)
    List<PlacementTest> findByClassIdAndStatus(Long classId, TestStatus status);
    
    @Query("SELECT t FROM PlacementTest t WHERE t.closingDate > :now AND t.status = 'ACTIVE'")
    List<PlacementTest> findActiveTests(@Param("now") LocalDateTime now);
    
    // Requête native SQL (pour performance)
    @Query(value = "SELECT * FROM placement_tests WHERE class_id = :classId ORDER BY created_at DESC LIMIT 10", nativeQuery = true)
    List<PlacementTest> findRecentTestsByClass(@Param("classId") Long classId);
}
```

---

### 4.3.2 Sécurité et Authentification JWT

#### A. Configuration Spring Security

**Classe : SecurityConfig**
```java
@Configuration
@EnableWebSecurity
@EnableMethodSecurity
public class SecurityConfig {
    
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .csrf(csrf -> csrf.disable()) // Désactivé car API stateless avec JWT
            .cors(cors -> cors.configurationSource(corsConfigurationSource()))
            .sessionManagement(session -> 
                session.sessionCreationPolicy(SessionCreationPolicy.STATELESS))
            .authorizeHttpRequests(auth -> auth
                .requestMatchers("/api/auth/**").permitAll()
                .requestMatchers("/swagger-ui/**", "/v3/api-docs/**").permitAll()
                .requestMatchers("/api/admin/**").hasRole("ADMIN")
                .requestMatchers("/api/teacher/**").hasAnyRole("TEACHER", "ADMIN")
                .requestMatchers("/api/student/**").hasRole("STUDENT")
                .anyRequest().authenticated()
            )
            .addFilterBefore(jwtAuthenticationFilter(), UsernamePasswordAuthenticationFilter.class);
        
        return http.build();
    }
    
    @Bean
    public JwtAuthenticationFilter jwtAuthenticationFilter() {
        return new JwtAuthenticationFilter(jwtTokenProvider(), userDetailsService());
    }
    
    @Bean
    public PasswordEncoder passwordEncoder() {
        // Note: Selon les mémoires, les mots de passe sont en texte clair (nom2025!)
        return PlainTextPasswordEncoder.getInstance();
    }
}
```

**Classe : JwtTokenProvider**
```java
@Component
@Slf4j
public class JwtTokenProvider {
    
    @Value("${jwt.secret}")
    private String jwtSecret;
    
    @Value("${jwt.expiration}")
    private Long jwtExpirationMs; // 15 minutes = 900000 ms
    
    public String generateToken(User user) {
        Date now = new Date();
        Date expiryDate = new Date(now.getTime() + jwtExpirationMs);
        
        return Jwts.builder()
            .setSubject(user.getUsername())
            .claim("user_id", user.getId())
            .claim("role", user.getRole().name())
            .claim("school_id", user.getSchoolId())
            .claim("class_id", user instanceof Student ? ((Student) user).getClassId() : null)
            .setIssuedAt(now)
            .setExpiration(expiryDate)
            .signWith(SignatureAlgorithm.HS512, jwtSecret)
            .compact();
    }
    
    public boolean validateToken(String token) {
        try {
            Jwts.parser().setSigningKey(jwtSecret).parseClaimsJws(token);
            return true;
        } catch (JwtException | IllegalArgumentException ex) {
            log.error("JWT validation error: {}", ex.getMessage());
            return false;
        }
    }
    
    public String getUsernameFromToken(String token) {
        Claims claims = Jwts.parser()
            .setSigningKey(jwtSecret)
            .parseClaimsJws(token)
            .getBody();
        
        return claims.getSubject();
    }
}
```

---

### 4.3.3 API RESTful et Documentation Swagger

#### A. Conception de l'API

**Principes REST** :
- **Resources** : Noms au pluriel (`/api/tests`, `/api/students`)
- **HTTP Methods** : GET (lecture), POST (création), PUT (mise à jour complète), PATCH (mise à jour partielle), DELETE (suppression)
- **Status Codes** :
  - 200 OK : Succès
  - 201 Created : Ressource créée
  - 400 Bad Request : Erreur validation
  - 401 Unauthorized : Non authentifié
  - 403 Forbidden : Pas les permissions
  - 404 Not Found : Ressource introuvable
  - 500 Internal Server Error : Erreur serveur

**Endpoints Principaux** :

**Tests de Positionnement** :
```
POST   /api/tests                      - Créer un test
GET    /api/tests/{id}                 - Détails d'un test
PUT    /api/tests/{id}                 - Modifier un test
DELETE /api/tests/{id}                 - Supprimer un test
POST   /api/tests/{id}/launch          - Lancer un test
GET    /api/tests/{id}/results         - Résultats du test
POST   /api/tests/{id}/start           - Élève commence un test
POST   /api/tests/sessions/{id}/answers - Soumettre une réponse
POST   /api/tests/sessions/{id}/complete - Terminer un test
```

**Groupes TARL** :
```
POST   /api/groups/analyze              - Déclencher analyse IA (clustering)
GET    /api/groups/class/{classId}      - Groupes d'une classe
PUT    /api/groups/{id}/members         - Modifier membres d'un groupe
POST   /api/groups/{id}/validate        - Valider un groupe
```

**Recommandations** :
```
POST   /api/recommendations/generate    - Générer recommandations IA
GET    /api/recommendations/group/{id}  - Recommandations d'un groupe
PUT    /api/recommendations/{id}/accept - Accepter une recommandation
PUT    /api/recommendations/{id}/reject - Rejeter une recommandation
```

#### B. Documentation Swagger

**Configuration** :
```java
@Configuration
@OpenAPIDefinition(
    info = @Info(
        title = "TARL Platform API",
        version = "1.0.0",
        description = "API de la Plateforme TARL d'Enseignement Adaptatif",
        contact = @Contact(
            name = "TARL Team",
            email = "support@tarl-platform.ma"
        )
    ),
    servers = {
        @Server(url = "http://localhost:8080", description = "Dev"),
        @Server(url = "https://api.tarl-platform.ma", description = "Production")
    }
)
public class OpenApiConfig {
    
    @Bean
    public GroupedOpenApi publicApi() {
        return GroupedOpenApi.builder()
            .group("public")
            .pathsToMatch("/api/**")
            .build();
    }
}
```

**Annotations dans le Controller** :
```java
@Tag(name = "Tests", description = "Gestion des tests de positionnement")
@RestController
public class PlacementTestController {
    
    @Operation(
        summary = "Créer un nouveau test",
        description = "Permet à un enseignant de créer un test de positionnement pour sa classe"
    )
    @ApiResponses(value = {
        @ApiResponse(responseCode = "201", description = "Test créé avec succès"),
        @ApiResponse(responseCode = "400", description = "Données invalides"),
        @ApiResponse(responseCode = "403", description = "Permission refusée")
    })
    @PostMapping
    public ResponseEntity<PlacementTestDTO> createTest(
        @Parameter(description = "Données du test à créer") 
        @Valid @RequestBody CreateTestRequest request
    ) {
        // ...
    }
}
```

**Résultat** : Documentation interactive accessible à `http://localhost:8080/swagger-ui.html`

---

### 4.3.4 Accès aux Données et ORM (JPA / Hibernate)

#### A. Configuration JPA

**Fichier : application.yml**
```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/tarl_assessments
    username: tarl_user
    password: ${DB_PASSWORD} # Variable d'environnement
    driver-class-name: org.postgresql.Driver
    
  jpa:
    hibernate:
      ddl-auto: validate # Production: validate, Dev: update
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect
        format_sql: true
        use_sql_comments: true
    show-sql: false # true en dev pour voir les requêtes SQL
```

#### B. Entités JPA

**Exemple : PlacementTest**
```java
@Entity
@Table(name = "placement_tests")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class PlacementTest {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false)
    private String title;
    
    @Column(nullable = false, length = 10)
    private String level; // CE1, CE2, ..., CE6
    
    @Column(nullable = false, length = 50)
    private String subject; // MATH, FRENCH
    
    @Column(name = "class_id", nullable = false)
    private Long classId;
    
    @Column(name = "creator_id", nullable = false)
    private Long creatorId;
    
    @Column(name = "opening_date", nullable = false)
    private LocalDateTime openingDate;
    
    @Column(name = "closing_date", nullable = false)
    private LocalDateTime closingDate;
    
    @Column(name = "duration_minutes", nullable = false)
    private Integer durationMinutes;
    
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private TestStatus status;
    
    @OneToMany(mappedBy = "test", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("orderIndex ASC")
    private List<PlacementQuestion> questions = new ArrayList<>();
    
    @Column(name = "created_at", nullable = false, updatable = false)
    @CreationTimestamp
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    @UpdateTimestamp
    private LocalDateTime updatedAt;
    
    // Méthodes métier
    public void launch() {
        if (this.status != TestStatus.DRAFT) {
            throw new IllegalStateException("Seul un test en brouillon peut être lancé");
        }
        if (this.questions.size() < 15) {
            throw new IllegalStateException("Le test doit contenir au moins 15 questions");
        }
        this.status = TestStatus.ACTIVE;
    }
    
    public boolean isActive() {
        return this.status == TestStatus.ACTIVE &&
               LocalDateTime.now().isAfter(openingDate) &&
               LocalDateTime.now().isBefore(closingDate);
    }
}
```

---

## 4.4 Implémentation Frontend (React + TypeScript)

### 4.4.1 Organisation du Projet et Composants

#### A. Structure du Projet Frontend

```
frontend/
├── public/
│   ├── index.html
│   ├── favicon.ico
│   └── locales/           # Traductions
│       ├── ar.json        # Arabe
│       └── fr.json        # Français
│
├── src/
│   ├── App.tsx            # Composant racine
│   ├── index.tsx          # Point d'entrée
│   │
│   ├── components/        # Composants réutilisables
│   │   ├── common/        # Boutons, Cards, etc.
│   │   ├── layout/        # Header, Sidebar, Footer
│   │   ├── charts/        # Graphiques (Radar, Line, Bar)
│   │   └── forms/         # Formulaires réutilisables
│   │
│   ├── pages/             # Pages principales
│   │   ├── auth/
│   │   │   └── LoginPage.tsx
│   │   ├── student/
│   │   │   ├── StudentDashboard.tsx
│   │   │   ├── TakeTestPage.tsx
│   │   │   └── ProfilePage.tsx
│   │   ├── teacher/
│   │   │   ├── TeacherDashboard.tsx
│   │   │   ├── TestManagement.tsx
│   │   │   ├── TarlGroupsPage.tsx
│   │   │   └── StudentProfilePage.tsx
│   │   └── admin/
│   │       └── AdminDashboard.tsx
│   │
│   ├── services/          # Appels API
│   │   ├── api.ts         # Axios configuration
│   │   ├── authService.ts
│   │   ├── testService.ts
│   │   └── groupService.ts
│   │
│   ├── store/             # Redux Toolkit
│   │   ├── store.ts
│   │   ├── slices/
│   │   │   ├── authSlice.ts
│   │   │   ├── testSlice.ts
│   │   │   └── groupSlice.ts
│   │
│   ├── hooks/             # Custom React hooks
│   │   ├── useAuth.ts
│   │   └── useApi.ts
│   │
│   ├── types/             # TypeScript types/interfaces
│   │   ├── User.ts
│   │   ├── Test.ts
│   │   └── Group.ts
│   │
│   ├── utils/             # Utilitaires
│   │   ├── dateUtils.ts
│   │   └── scoreUtils.ts
│   │
│   └── i18n/              # Internationalisation
│       └── config.ts
│
├── package.json
├── tsconfig.json
└── vite.config.ts
```

#### B. Composants Clés

**Composant : StudentDashboard**
```typescript
import React, { useEffect } from 'react';
import { useSelector, useDispatch } from 'react-redux';
import { Box, Grid, Card, CardContent, Typography, Button } from '@mui/material';
import { useTranslation } from 'react-i18next';
import { fetchStudentProfile, fetchAvailableTests } from '../store/slices/studentSlice';
import { RootState } from '../store/store';
import CompetencyRadarChart from '../components/charts/CompetencyRadarChart';
import ProgressBar from '../components/common/ProgressBar';

const StudentDashboard: React.FC = () => {
    const { t } = useTranslation();
    const dispatch = useDispatch();
    
    const { profile, availableTests, loading } = useSelector(
        (state: RootState) => state.student
    );
    
    useEffect(() => {
        dispatch(fetchStudentProfile());
        dispatch(fetchAvailableTests());
    }, [dispatch]);
    
    if (loading) {
        return <CircularProgress />;
    }
    
    return (
        <Box sx={{ p: 3 }}>
            <Typography variant="h4" gutterBottom>
                {t('student.welcome', { name: profile?.firstName })}
            </Typography>
            
            {/* Niveau TARL Actuel */}
            <Card sx={{ mb: 3 }}>
                <CardContent>
                    <Typography variant="h6">{t('student.yourLevel')}</Typography>
                    <Typography variant="h3" color="primary">
                        {t(`tarl.level.${profile?.tarlLevel}`)}
                    </Typography>
                    <ProgressBar 
                        value={profile?.progressToNextLevel} 
                        label={t('student.progressToNext')}
                    />
                </CardContent>
            </Card>
            
            {/* Graphique de Compétences */}
            <Card sx={{ mb: 3 }}>
                <CardContent>
                    <Typography variant="h6" gutterBottom>
                        {t('student.competencies')}
                    </Typography>
                    <CompetencyRadarChart data={profile?.competencyScores} />
                </CardContent>
            </Card>
            
            {/* Tests Disponibles */}
            {availableTests && availableTests.length > 0 && (
                <Card sx={{ mb: 3 }}>
                    <CardContent>
                        <Typography variant="h6" gutterBottom>
                            {t('student.availableTests')}
                        </Typography>
                        {availableTests.map(test => (
                            <Box key={test.id} sx={{ mb: 2 }}>
                                <Typography variant="subtitle1">{test.title}</Typography>
                                <Typography variant="body2" color="text.secondary">
                                    {t('student.availableUntil')}: {formatDate(test.closingDate)}
                                </Typography>
                                <Button 
                                    variant="contained" 
                                    onClick={() => startTest(test.id)}
                                    sx={{ mt: 1 }}
                                >
                                    {t('student.startTest')}
                                </Button>
                            </Box>
                        ))}
                    </CardContent>
                </Card>
            )}
            
            {/* Badges et Gamification */}
            <Card>
                <CardContent>
                    <Typography variant="h6" gutterBottom>
                        {t('student.rewards')}
                    </Typography>
                    <Grid container spacing={2}>
                        <Grid item xs={6}>
                            <Typography>XP: {profile?.xpPoints}</Typography>
                        </Grid>
                        <Grid item xs={6}>
                            <Typography>{t('student.badges')}: {profile?.badges?.length}</Typography>
                        </Grid>
                    </Grid>
                </CardContent>
            </Card>
        </Box>
    );
};

export default StudentDashboard;
```

---

### 4.4.2 Gestion d'État Global (Redux Toolkit)

**Store Configuration** :
```typescript
// store/store.ts
import { configureStore } from '@reduxjs/toolkit';
import authReducer from './slices/authSlice';
import studentReducer from './slices/studentSlice';
import teacherReducer from './slices/teacherSlice';
import testReducer from './slices/testSlice';

export const store = configureStore({
    reducer: {
        auth: authReducer,
        student: studentReducer,
        teacher: teacherReducer,
        test: testReducer
    }
});

export type RootState = ReturnType<typeof store.getState>;
export type AppDispatch = typeof store.dispatch;
```

**Auth Slice** :
```typescript
// store/slices/authSlice.ts
import { createSlice, createAsyncThunk, PayloadAction } from '@reduxjs/toolkit';
import { authService } from '../../services/authService';
import { User, LoginCredentials } from '../../types/User';

interface AuthState {
    user: User | null;
    token: string | null;
    isAuthenticated: boolean;
    loading: boolean;
    error: string | null;
}

const initialState: AuthState = {
    user: null,
    token: localStorage.getItem('token'),
    isAuthenticated: !!localStorage.getItem('token'),
    loading: false,
    error: null
};

export const login = createAsyncThunk(
    'auth/login',
    async (credentials: LoginCredentials) => {
        const response = await authService.login(credentials);
        localStorage.setItem('token', response.token);
        return response;
    }
);

export const logout = createAsyncThunk('auth/logout', async () => {
    localStorage.removeItem('token');
    return null;
});

const authSlice = createSlice({
    name: 'auth',
    initialState,
    reducers: {},
    extraReducers: (builder) => {
        builder
            .addCase(login.pending, (state) => {
                state.loading = true;
                state.error = null;
            })
            .addCase(login.fulfilled, (state, action) => {
                state.loading = false;
                state.isAuthenticated = true;
                state.user = action.payload.user;
                state.token = action.payload.token;
            })
            .addCase(login.rejected, (state, action) => {
                state.loading = false;
                state.error = action.error.message || 'Login failed';
            })
            .addCase(logout.fulfilled, (state) => {
                state.user = null;
                state.token = null;
                state.isAuthenticated = false;
            });
    }
});

export default authSlice.reducer;
```

---

### 4.4.3 UI/UX : Material UI et Design Responsive

#### A. Thématisation Material UI

```typescript
// theme/theme.ts
import { createTheme } from '@mui/material/styles';
import { frFR, arEG } from '@mui/material/locale';

export const getTheme = (language: 'ar' | 'fr') => {
    return createTheme({
        palette: {
            primary: {
                main: '#2196F3', // Bleu
                light: '#64B5F6',
                dark: '#1976D2'
            },
            secondary: {
                main: '#4CAF50', // Vert
                light: '#81C784',
                dark: '#388E3C'
            },
            error: {
                main: '#F44336' // Rouge
            },
            warning: {
                main: '#FF9800' // Orange
            },
            success: {
                main: '#4CAF50'
            }
        },
        typography: {
            fontFamily: language === 'ar' 
                ? "'Noto Naskh Arabic', Arial, sans-serif" 
                : "'Roboto', 'Helvetica', sans-serif',
            h1: { fontSize: '2.5rem', fontWeight: 600 },
            h2: { fontSize: '2rem', fontWeight: 500 },
            h3: { fontSize: '1.75rem', fontWeight: 500 },
            body1: { fontSize: '1rem' }
        },
        direction: language === 'ar' ? 'rtl' : 'ltr',
        components: {
            MuiButton: {
                styleOverrides: {
                    root: {
                        textTransform: 'none', // Pas de majuscules automatiques
                        borderRadius: 8
                    }
                }
            }
        }
    }, language === 'ar' ? arEG : frFR);
};
```

#### B. Support RTL (Right-To-Left) pour l'Arabe

```typescript
// App.tsx
import { ThemeProvider } from '@mui/material/styles';
import { CacheProvider } from '@emotion/react';
import createCache from '@emotion/cache';
import rtlPlugin from 'stylis-plugin-rtl';
import { prefixer } from 'stylis';

function App() {
    const { i18n } = useTranslation();
    const isRTL = i18n.language === 'ar';
    
    const theme = getTheme(i18n.language as 'ar' | 'fr');
    
    const cacheRtl = createCache({
        key: 'muirtl',
        stylisPlugins: isRTL ? [prefixer, rtlPlugin] : []
    });
    
    return (
        <CacheProvider value={cacheRtl}>
            <ThemeProvider theme={theme}>
                <div dir={isRTL ? 'rtl' : 'ltr'}>
                    {/* Application */}
                    <Router>
                        <Routes />
                    </Router>
                </div>
            </ThemeProvider>
        </CacheProvider>
    );
}
```

---

### 4.4.4 Internationalisation (Français / Arabe)

**Configuration i18next** :
```typescript
// i18n/config.ts
import i18n from 'i18next';
import { initReactI18next } from 'react-i18next';
import Backend from 'i18next-http-backend';
import LanguageDetector from 'i18next-browser-languagedetector';

i18n
    .use(Backend) // Charge les traductions depuis /public/locales
    .use(LanguageDetector) // Détecte la langue du navigateur
    .use(initReactI18next)
    .init({
        fallbackLng: 'fr',
        supportedLngs: ['fr', 'ar'],
        debug: false,
        
        interpolation: {
            escapeValue: false // React échappe déjà
        },
        
        backend: {
            loadPath: '/locales/{{lng}}.json'
        }
    });

export default i18n;
```

**Fichier de Traduction : public/locales/fr.json**
```json
{
    "student": {
        "welcome": "Bienvenue {{name}} !",
        "yourLevel": "Ton Niveau",
        "progressToNext": "Progression vers le niveau supérieur",
        "competencies": "Tes Compétences",
        "availableTests": "Tests Disponibles",
        "startTest": "Commencer le test",
        "rewards": "Tes Récompenses",
        "badges": "Badges"
    },
    "tarl": {
        "level": {
            "DEBUTANT": "Débutant ⭐",
            "INTERMEDIAIRE": "Intermédiaire ⭐⭐",
            "AVANCE": "Avancé ⭐⭐⭐",
            "EXCELLENT": "Excellent ⭐⭐⭐⭐"
        }
    },
    "axis": {
        "NUMERATION": "Numération",
        "CALCUL": "Calcul",
        "MESURES": "Mesures",
        "GEOMETRIE": "Géométrie",
        "DONNEES": "Données",
        "PROBLEMES": "Problèmes"
    }
}
```

**Fichier de Traduction : public/locales/ar.json**
```json
{
    "student": {
        "welcome": "مرحبا {{name}} !",
        "yourLevel": "مستواك",
        "progressToNext": "التقدم نحو المستوى التالي",
        "competencies": "كفاءاتك",
        "availableTests": "الاختبارات المتاحة",
        "startTest": "ابدأ الاختبار",
        "rewards": "مكافآتك",
        "badges": "الأوسمة"
    },
    "tarl": {
        "level": {
            "DEBUTANT": "مبتدئ ⭐",
            "INTERMEDIAIRE": "متوسط ⭐⭐",
            "AVANCE": "متقدم ⭐⭐⭐",
            "EXCELLENT": "ممتاز ⭐⭐⭐⭐"
        }
    },
    "axis": {
        "NUMERATION": "الأعداد",
        "CALCUL": "الحساب",
        "MESURES": "القياسات",
        "GEOMETRIE": "الهندسة",
        "DONNEES": "البيانات",
        "PROBLEMES": "حل المشاكل"
    }
}
```

**Utilisation dans un Composant** :
```typescript
import { useTranslation } from 'react-i18next';

function MyComponent() {
    const { t, i18n } = useTranslation();
    
    const changeLanguage = (lng: string) => {
        i18n.changeLanguage(lng);
        document.dir = lng === 'ar' ? 'rtl' : 'ltr';
    };
    
    return (
        <div>
            <h1>{t('student.welcome', { name: 'Ahmed' })}</h1>
            <Button onClick={() => changeLanguage('ar')}>العربية</Button>
            <Button onClick={() => changeLanguage('fr')}>Français</Button>
        </div>
    );
}
```

---

## 4.5 Module IA (Python / FastAPI)

### 4.5.1 Structure et Pipeline de Traitement

**Structure du Projet Python** :
```
ai-service/
├── app/
│   ├── main.py                # Point d'entrée FastAPI
│   ├── config.py              # Configuration
│   │
│   ├── api/                   # Endpoints API
│   │   ├── clustering.py
│   │   ├── recommendation.py
│   │   └── prediction.py
│   │
│   ├── services/              # Business logic
│   │   ├── clustering_service.py
│   │   ├── recommendation_service.py
│   │   └── prediction_service.py
│   │
│   ├── models/                # Modèles ML (code)
│   │   ├── kmeans_model.py
│   │   ├── random_forest_model.py
│   │   └── recommender_model.py
│   │
│   ├── utils/                 # Utilitaires
│   │   ├── feature_engineering.py
│   │   ├── validation.py
│   │   └── metrics.py
│   │
│   └── schemas/               # Pydantic schemas
│       ├── clustering_schema.py
│       └── prediction_schema.py
│
├── models/                    # Modèles sérialisés (.pkl)
│   ├── progression_classifier.pkl
│   └── score_regressor.pkl
│
├── notebooks/                 # Jupyter pour expérimentations
│   ├── clustering_experiments.ipynb
│   └── recommendation_tuning.ipynb
│
├── tests/                     # Tests
│   ├── test_clustering.py
│   └── test_prediction.py
│
├── requirements.txt
└── Dockerfile
```

---

### 4.5.2 Implémentation du Clustering

**Fichier : app/services/clustering_service.py**
```python
import numpy as np
from sklearn.cluster import KMeans
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score, davies_bouldin_score
import logging

logger = logging.getLogger(__name__)

class ClusteringService:
    
    def __init__(self):
        self.scaler = StandardScaler()
    
    def cluster_students(self, students_data, k=4):
        """
        Effectue le clustering K-Means des élèves.
        """
        logger.info(f"Starting K-Means clustering for {len(students_data)} students")
        
        # 1. Construction de la matrice X
        X, student_ids = self._build_feature_matrix(students_data)
        logger.info(f"Feature matrix shape: {X.shape}")
        
        # 2. Normalisation
        X_scaled = self.scaler.fit_transform(X)
        
        # 3. K-Means
        kmeans = KMeans(
            n_clusters=k,
            init='k-means++',
            n_init=10,
            max_iter=300,
            random_state=42
        )
        kmeans.fit(X_scaled)
        
        # 4. Résultats
        labels = kmeans.labels_
        centroids_scaled = kmeans.cluster_centers_
        centroids = self.scaler.inverse_transform(centroids_scaled)
        
        # 5. Métriques
        silhouette = silhouette_score(X_scaled, labels)
        dbi = davies_bouldin_score(X_scaled, labels)
        
        logger.info(f"Silhouette Score: {silhouette:.3f}")
        logger.info(f"Davies-Bouldin Index: {dbi:.3f}")
        
        # 6. Interprétation
        interpretations = self._interpret_clusters(centroids, k)
        
        # 7. Formation des groupes
        groups = self._form_groups(labels, student_ids, interpretations, centroids)
        
        return {
            'groups': groups,
            'metrics': {
                'silhouette_score': float(silhouette),
                'davies_bouldin_index': float(dbi),
                'n_students': len(student_ids)
            }
        }
    
    def _build_feature_matrix(self, students_data):
        """Construit la matrice de features X."""
        X = []
        student_ids = []
        
        for student in students_data:
            features = [
                student['scores']['numeration'] / 100.0,
                student['scores']['calcul'] / 100.0,
                student['scores']['mesures'] / 100.0,
                student['scores']['geometrie'] / 100.0,
                student['scores']['donnees'] / 100.0,
                student['scores']['problemes'] / 100.0,
                student['avg_time_per_question'] / 120.0,
                student.get('error_rate_calculation', 0.0),
                student.get('error_rate_comprehension', 0.0),
                student.get('current_tarl_level_numeric', 2) / 4.0
            ]
            X.append(features)
            student_ids.append(student['student_id'])
        
        return np.array(X), student_ids
    
    def _interpret_clusters(self, centroids, k):
        """Attribue un niveau TARL à chaque cluster."""
        interpretations = []
        axis_names = ['Numération', 'Calcul', 'Mesures', 'Géométrie', 'Données', 'Problèmes']
        
        for i in range(k):
            centroid = centroids[i]
            avg_score = np.mean(centroid[0:6]) * 100
            
            # Forces et faiblesses
            strengths = [axis_names[j] for j in range(6) if centroid[j] > 0.75]
            weaknesses = [axis_names[j] for j in range(6) if centroid[j] < 0.50]
            
            # Attribution niveau TARL
            if avg_score >= 85:
                tarl_level = "EXCELLENT"
            elif avg_score >= 70:
                tarl_level = "AVANCE"
            elif avg_score >= 50:
                tarl_level = "INTERMEDIAIRE"
            else:
                tarl_level = "DEBUTANT"
            
            interpretations.append({
                'cluster_id': i,
                'tarl_level': tarl_level,
                'avg_score': round(avg_score, 1),
                'strengths': strengths,
                'weaknesses': weaknesses
            })
        
        return interpretations
    
    def _form_groups(self, labels, student_ids, interpretations, centroids):
        """Forme les groupes à partir des labels."""
        groups = []
        
        for cluster_id in range(len(interpretations)):
            cluster_students = [
                student_ids[i] for i in range(len(labels)) 
                if labels[i] == cluster_id
            ]
            
            groups.append({
                'cluster_id': cluster_id,
                'tarl_level': interpretations[cluster_id]['tarl_level'],
                'student_ids': cluster_students,
                'size': len(cluster_students),
                'profile': {
                    'avg_score': interpretations[cluster_id]['avg_score'],
                    'strengths': interpretations[cluster_id]['strengths'],
                    'weaknesses': interpretations[cluster_id]['weaknesses']
                },
                'centroid': centroids[cluster_id].tolist()
            })
        
        return groups
```

---

### 4.5.3 Système de Recommandation

**Fichier : app/services/recommendation_service.py**
```python
import numpy as np
from typing import List, Dict
import logging

logger = logging.getLogger(__name__)

class RecommendationService:
    
    def generate_recommendations(
        self, 
        group_profile: Dict,
        catalog: List[Dict],
        historical_data: Dict,
        top_n: int = 10
    ) -> List[Dict]:
        """
        Génère des recommandations de contenus pour un groupe.
        """
        logger.info(f"Generating recommendations for group {group_profile['id']}")
        
        # 1. Filtrage initial
        candidates = self._filter_candidates(group_profile, catalog)
        logger.info(f"{len(candidates)} candidates after initial filtering")
        
        # 2. Scoring
        scored_contents = []
        for content in candidates:
            score = self._calculate_hybrid_score(group_profile, content, historical_data)
            explanation = self._generate_explanation(group_profile, content, score)
            
            scored_contents.append({
                'content_id': content['id'],
                'title': content['title'],
                'type': content['type'],
                'score': score['final'],
                'explanation': explanation,
                'breakdown': score['breakdown']
            })
        
        # 3. Tri et sélection Top N
        scored_contents.sort(key=lambda x: x['score'], reverse=True)
        recommendations = scored_contents[:top_n]
        
        logger.info(f"Top {top_n} recommendations generated")
        
        return recommendations
    
    def _filter_candidates(self, group_profile, catalog):
        """Filtre les contenus pertinents."""
        tarl_level = group_profile['tarl_level']
        allowed_levels = self._get_allowed_levels(tarl_level)
        
        return [
            content for content in catalog
            if content['target_level'] in allowed_levels
            and content['status'] == 'VALIDATED'
        ]
    
    def _get_allowed_levels(self, tarl_level):
        """Niveaux de contenu acceptables pour un groupe."""
        mappings = {
            'DEBUTANT': ['DEBUTANT', 'INTERMEDIAIRE'],
            'INTERMEDIAIRE': ['DEBUTANT', 'INTERMEDIAIRE', 'AVANCE'],
            'AVANCE': ['INTERMEDIAIRE', 'AVANCE', 'EXCELLENT'],
            'EXCELLENT': ['AVANCE', 'EXCELLENT']
        }
        return mappings.get(tarl_level, ['INTERMEDIAIRE'])
    
    def _calculate_hybrid_score(self, group_profile, content, historical_data):
        """Calcule le score hybride."""
        # 1. Gap Relevance (40%)
        gap_score = self._gap_relevance_score(
            group_profile['weaknesses'],
            [content['target_axis']]
        )
        
        # 2. Difficulty Match (30%)
        difficulty_score = self._difficulty_match_score(
            group_profile['tarl_level'],
            content['target_level']
        )
        
        # 3. Collaborative (20%)
        collab_score = self._collaborative_score(
            group_profile['id'],
            content['id'],
            historical_data
        )
        
        # 4. Novelty (10%)
        novelty_score = 1.0 if content['id'] not in group_profile.get('used_contents', []) else 0.3
        
        # Score final
        final_score = (
            0.4 * gap_score +
            0.3 * difficulty_score +
            0.2 * collab_score +
            0.1 * novelty_score
        )
        
        return {
            'final': final_score,
            'breakdown': {
                'gap_relevance': gap_score,
                'difficulty_match': difficulty_score,
                'collaborative': collab_score,
                'novelty': novelty_score
            }
        }
    
    def _gap_relevance_score(self, weaknesses, content_axes):
        """Score de pertinence par rapport aux lacunes."""
        if not weaknesses:
            return 0.5
        
        coverage = sum(1 for w in weaknesses if w in content_axes)
        return coverage / len(weaknesses)
    
    def _difficulty_match_score(self, group_level, content_level):
        """Score d'adéquation de difficulté."""
        if group_level == content_level:
            return 1.0
        
        # Mapping des niveaux adjacents acceptables
        adjacencies = {
            ('DEBUTANT', 'INTERMEDIAIRE'): 0.7,
            ('INTERMEDIAIRE', 'AVANCE'): 0.7,
            ('AVANCE', 'EXCELLENT'): 0.7
        }
        
        return adjacencies.get((group_level, content_level), 0.3)
    
    def _collaborative_score(self, group_id, content_id, historical_data):
        """Score collaboratif (succès de groupes similaires)."""
        # Simplification: retourne un score moyen si données disponibles
        if not historical_data or group_id not in historical_data:
            return 0.5
        
        return historical_data.get(group_id, {}).get(content_id, {}).get('success_rate', 0.5)
    
    def _generate_explanation(self, group_profile, content, scores):
        """Génère une explication textuelle."""
        reasons = []
        
        breakdown = scores['breakdown']
        
        if breakdown['gap_relevance'] > 0.7:
            weaknesses_str = ', '.join(group_profile['weaknesses'])
            reasons.append(f"Cible les lacunes du groupe ({weaknesses_str})")
        
        if breakdown['difficulty_match'] > 0.8:
            reasons.append(f"Niveau adapté ({group_profile['tarl_level']})")
        
        if breakdown['collaborative'] > 0.7:
            success_pct = int(breakdown['collaborative'] * 100)
            reasons.append(f"Taux de réussite élevé ({success_pct}%) pour des groupes similaires")
        
        if not reasons:
            reasons.append("Contenu pertinent pour ce groupe")
        
        return "Recommandé car: " + ", ".join(reasons)
```

---

### 4.5.4 API FastAPI et Intégration Spring Boot

**Fichier : app/main.py**
```python
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import List, Dict
import logging

from app.services.clustering_service import ClusteringService
from app.services.recommendation_service import RecommendationService
from app.services.prediction_service import PredictionService

# Configuration logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

# Initialisation FastAPI
app = FastAPI(
    title="TARL AI Service",
    description="Module d'Intelligence Artificielle pour la Plateforme TARL",
    version="1.0.0"
)

# CORS (pour permettre les appels depuis le frontend et le backend)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:8080"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"]
)

# Services
clustering_service = ClusteringService()
recommendation_service = RecommendationService()
prediction_service = PredictionService()

# Schemas Pydantic
class StudentData(BaseModel):
    student_id: int
    scores: Dict[str, float]
    avg_time_per_question: float
    error_rate_calculation: float = 0.0
    error_rate_comprehension: float = 0.0
    current_tarl_level_numeric: int = 2

class ClusteringRequest(BaseModel):
    students_data: List[StudentData]
    k: int = 4
    class_id: int
    test_id: int

class ClusteringResponse(BaseModel):
    groups: List[Dict]
    metrics: Dict

# Endpoints
@app.post("/ml/clustering/kmeans", response_model=ClusteringResponse)
async def perform_clustering(request: ClusteringRequest):
    """
    Effectue le clustering K-Means pour former des groupes TARL.
    """
    try:
        result = clustering_service.cluster_students(
            [s.dict() for s in request.students_data],
            k=request.k
        )
        return result
    except Exception as e:
        logger.error(f"Clustering error: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/ml/recommendation/generate")
async def generate_recommendations(
    group_profile: Dict,
    catalog: List[Dict],
    historical_data: Dict = {},
    top_n: int = 10
):
    """
    Génère des recommandations de contenus pour un groupe.
    """
    try:
        recommendations = recommendation_service.generate_recommendations(
            group_profile, catalog, historical_data, top_n
        )
        return {'recommendations': recommendations}
    except Exception as e:
        logger.error(f"Recommendation error: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

@app.post("/ml/prediction/progression")
async def predict_progression(
    student_id: int,
    features: List[float]
):
    """
    Prédit la progression d'un élève.
    """
    try:
        prediction = prediction_service.predict(student_id, features)
        return prediction
    except Exception as e:
        logger.error(f"Prediction error: {str(e)}")
        raise HTTPException(status_code=500, detail=str(e))

@app.get("/health")
async def health_check():
    """Health check endpoint."""
    return {"status": "healthy", "service": "ai-service"}
```

---

*[Suite du Chapitre 4 dans le fichier suivant...]*


