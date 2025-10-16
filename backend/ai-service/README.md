# AI Service - Learning Paths API

Service d'intelligence artificielle pour gérer les parcours d'apprentissage personnalisés de la plateforme TARL.

## 🚀 Démarrage rapide

### Prérequis
- Java 17+
- Maven 3.6+
- PostgreSQL 12+
- Base de données `tarl_ai` créée

### Créer la base de données
```sql
CREATE DATABASE tarl_ai;
```

### Démarrer le service

**Windows**:
```bash
cd backend/ai-service
mvn clean install
mvn spring-boot:run
```

**Linux/Mac**:
```bash
cd backend/ai-service
./mvnw clean install
./mvnw spring-boot:run
```

Le service démarre sur le port **8083**.

## 📋 API Endpoints

### Santé du service
```bash
GET http://localhost:8083/api/learning-paths/health
```

### Créer un parcours
```bash
POST http://localhost:8083/api/learning-paths
Content-Type: application/json
Authorization: Bearer {token}

{
  "userId": 1,
  "studentId": 994,
  "subject": "Mathématiques",
  "currentLevel": "CE1",
  "targetLevel": "CE3"
}
```

### Récupérer les parcours d'un étudiant
```bash
GET http://localhost:8083/api/learning-paths/student/{studentId}
Authorization: Bearer {token}
```

### Voir la progression
```bash
GET http://localhost:8083/api/learning-paths/student/{studentId}/progress
Authorization: Bearer {token}
```

### Marquer une étape comme complétée
```bash
POST http://localhost:8083/api/learning-paths/student/{studentId}/step/{stepId}/complete?score=85
Authorization: Bearer {token}
```

## 📚 Documentation complète

Voir le fichier racine du projet: `IMPLEMENTATION_LEARNING_PATHS_API.md`

## 🗄️ Base de données

Les tables sont créées automatiquement au premier démarrage (JPA):
- `learning_paths` - Parcours d'apprentissage
- `path_steps` - Étapes des parcours

## ⚙️ Configuration

Fichier: `src/main/resources/application.properties`

```properties
# Port du service
server.port=8083

# Base de données
spring.datasource.url=jdbc:postgresql://localhost:5432/tarl_ai
spring.datasource.username=postgres
spring.datasource.password=SecureP@ssw0rd2023

# JPA
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
```

## 🔐 Sécurité

Toutes les requêtes (sauf `/health`) nécessitent un token JWT valide dans l'en-tête `Authorization`.

Le Gateway (port 8080) route automatiquement `/api/learning-paths/**` vers ce service.

## 📦 Structure du projet

```
src/main/java/com/tarl/aiservice/
├── controller/
│   └── LearningPathController.java    # REST endpoints
├── service/
│   └── LearningPathService.java       # Logique métier
├── repository/
│   ├── LearningPathRepository.java    # Accès données parcours
│   └── PathStepRepository.java        # Accès données étapes
├── entity/
│   ├── LearningPath.java             # Entité parcours
│   └── PathStep.java                 # Entité étape
└── dto/
    ├── LearningPathDTO.java          # DTO réponse parcours
    ├── PathStepDTO.java              # DTO réponse étape
    ├── CreateLearningPathRequest.java
    ├── UpdateLearningPathRequest.java
    └── ProgressDTO.java              # DTO progression
```

## 🧪 Tests

```bash
mvn test
```

## 🐛 Dépannage

### Le service ne démarre pas
- Vérifiez que PostgreSQL est démarré
- Vérifiez que la base `tarl_ai` existe
- Vérifiez que le port 8083 n'est pas déjà utilisé

### Erreur de connexion à la base
- Vérifiez les credentials dans `application.properties`
- Vérifiez que PostgreSQL écoute sur le port 5432

### Les tables ne se créent pas
- Vérifiez que `spring.jpa.hibernate.ddl-auto=update` est configuré
- Vérifiez les logs au démarrage pour les erreurs JPA

## 📞 Support

Pour toute question sur l'API Learning Paths, consultez:
- Documentation: `IMPLEMENTATION_LEARNING_PATHS_API.md`
- Résumé des corrections: `API_ERRORS_FIXES_SUMMARY.md`

