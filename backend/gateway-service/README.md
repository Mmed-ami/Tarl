# API Gateway Service

Service Gateway pour la plateforme TARL (Teaching At Right Level). 
Ce service agit comme point d'entrée unique pour tous les microservices de la plateforme.

## Fonctionnalités

- **Routage intelligent** vers les différents microservices
- **Authentification JWT** pour tous les services
- **Contrôle d'accès basé sur les rôles**
- **Gestion CORS** pour le frontend React
- **Monitoring et santé** du service

## Architecture

### Routes configurées

| Route | Service Cible | Description |
|-------|---------------|-------------|
| `/api/users/**` | User Service | Gestion des utilisateurs et authentification |
| `/api/assessments/**` | Assessment Service | Tests et évaluations |
| `/api/ai/**` | AI Service | Moteur d'intelligence artificielle |
| `/api/content/**` | Content Service | Gestion des contenus pédagogiques |
| `/api/analytics/**` | Analytics Service | Rapports et statistiques |

## Configuration

### Variables d'environnement

- `server.port`: Port d'écoute (par défaut: 8080)
- `jwt.secret`: Clé secrète pour les tokens JWT
- `jwt.expiration`: Durée de validité des tokens (en millisecondes)

## Démarrage

### Avec Docker

```bash
docker-compose up -d
```

### En mode développement

```bash
cd backend/gateway-service
mvn spring-boot:run
```

## Tests

### Vérification de l'état du service

```bash
curl http://localhost:8080/api/health
```

### Test de routage vers User Service

```bash
curl -H "Authorization: Bearer <token>" http://localhost:8080/api/users/profile
```

### Test de routage vers Assessment Service

```bash
curl -H "Authorization: Bearer <token>" http://localhost:8080/api/assessments/test
```

## Sécurité

- Toutes les routes sont protégées par JWT
- Contrôle d'accès basé sur les rôles
- CORS configuré pour le frontend sur http://localhost:3000