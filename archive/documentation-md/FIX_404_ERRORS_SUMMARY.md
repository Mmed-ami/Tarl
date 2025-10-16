# Résumé des corrections des erreurs 404

## Date
12 Octobre 2025

## Problèmes identifiés

Plusieurs erreurs 404 ont été détectées dans la console du navigateur :

1. `:8080/auth/verify` - Endpoint de vérification du token
2. `:3001/api/learning-paths/user/994` - Endpoint des parcours d'apprentissage
3. `:3001/api/teams` (multiple fois) - Endpoint des équipes pédagogiques
4. `:8080/system/alerts` - Endpoint des alertes système

## Causes racines

### 1. Préfixe `/api` manquant
Les services frontend appelaient certains endpoints sans le préfixe `/api` requis :
- `/auth/verify` au lieu de `/api/auth/verify`
- `/teams` au lieu de `/api/teams`
- `/system/alerts` au lieu de `/api/system/alerts`

### 2. Endpoint système manquant
Le backend n'avait pas de contrôleur pour les endpoints `/api/system/*`

### 3. Configuration du gateway incomplète
Le gateway n'avait pas de routes configurées pour :
- `/api/teams/**`
- `/api/system/**`
- `/api/learning-paths/**`

## Corrections appliquées

### 1. Frontend - Services JavaScript

#### `frontend/src/services/authService.js`
```javascript
// AVANT
const response = await fetch(`${API_BASE_URL}/auth/verify`, {...});

// APRÈS
const response = await fetch(`${API_BASE_URL}/api/auth/verify`, {...});
```

#### `frontend/src/services/teamService.js`
Correction de 5 endpoints :
- `getAllTeams()` : `/teams` → `/api/teams`
- `getTeamByLevel()` : `/teams/level/${level}` → `/api/teams/level/${level}`
- `getTeacherTeam()` : `/teams/teacher/${teacherId}` → `/api/teams/teacher/${teacherId}`
- `getStudentTeachers()` : `/teams/student/${studentId}/teachers` → `/api/teams/student/${studentId}/teachers`
- `updateTeam()` : `/teams/level/${level}` → `/api/teams/level/${level}`

#### `frontend/src/services/systemService.js`
```javascript
// AVANT
const response = await authenticatedFetch(`${API_BASE_URL}/system/alerts`);

// APRÈS
const response = await authenticatedFetch(`${API_BASE_URL}/api/system/alerts`);
```

### 2. Backend - Nouveau contrôleur système

Création de `backend/auth-service/src/main/java/com/tarl/authservice/controller/SystemController.java`

**Endpoints implémentés :**
- `GET /api/system/alerts` - Récupération des alertes système
- `GET /api/system/health` - État de santé du système
- `GET /api/system/stats` - Statistiques système

### 3. Backend - Configuration Gateway

Mise à jour de `backend/gateway-service/src/main/java/com/tarl/gatewayservice/config/GatewayConfig.java`

**Nouvelles routes ajoutées :**
```java
// Route vers le User Service pour les équipes
.route("teams-service", r -> r
    .path("/api/teams/**")
    .uri("http://user-service:8081"))

// Route vers le User Service pour le système
.route("system-service", r -> r
    .path("/api/system/**")
    .uri("http://user-service:8081"))

// Route vers le AI Service pour les parcours d'apprentissage
.route("learning-paths-service", r -> r
    .path("/api/learning-paths/**")
    .uri("http://ai-service:8083"))
```

## Architecture de routage

### Configuration Vite (Développement)
```javascript
// frontend/vite.config.js
server: {
  proxy: {
    '/api': {
      target: 'http://localhost:8080',  // Gateway
      changeOrigin: true
    }
  }
}
```

### Configuration Docker (Production)
```yaml
# docker-compose.yml
frontend:
  environment:
    - VITE_API_BASE_URL=http://localhost:8080
```

### Flux de requêtes

```
┌─────────────┐
│  Frontend   │  Port 3001 (dev) / 3000 (Docker)
│  (React)    │
└──────┬──────┘
       │ /api/*
       ▼
┌─────────────┐
│   Gateway   │  Port 8080
│  (Spring)   │
└──────┬──────┘
       │
       ├─► /api/auth/**     ──► User Service (8081)
       ├─► /api/teams/**    ──► User Service (8081)
       ├─► /api/system/**   ──► User Service (8081)
       ├─► /api/learning-paths/** ──► AI Service (8083)
       ├─► /api/assessments/** ──► Assessment Service (8082)
       ├─► /api/content/**  ──► Content Service (8084)
       └─► /api/analytics/** ──► Analytics Service (8085)
```

## Services backend requis

Pour que la plateforme fonctionne correctement, les services suivants doivent être démarrés :

1. **PostgreSQL** (Port 5433 → 5432) - Base de données
2. **Gateway Service** (Port 8080) - Point d'entrée API
3. **User Service** (Port 8081) - Auth, Users, Teams, System
4. **Assessment Service** (Port 8082) - Tests et évaluations
5. **AI Service** (Port 8083) - Parcours d'apprentissage
6. **Content Service** (Port 8084) - Contenu pédagogique
7. **Analytics Service** (Port 8085) - Statistiques
8. **Frontend** (Port 3001) - Interface utilisateur

## Comment démarrer la plateforme

### Avec Docker (Recommandé)
```bash
# Démarrer tous les services
.\demarrer-plateforme.bat

# Ou avec PowerShell
.\demarrer-plateforme.ps1

# Ou directement avec docker-compose
docker-compose up -d
```

### En mode développement (sans Docker)
```bash
# Terminal 1 - Base de données
# Assurez-vous que PostgreSQL est installé et démarré

# Terminal 2 - Gateway Service
cd backend/gateway-service
mvn spring-boot:run

# Terminal 3 - User Service (auth-service)
cd backend/auth-service
mvn spring-boot:run

# Terminal 4 - Assessment Service
cd backend/assessment-service
mvn spring-boot:run

# Terminal 5 - AI Service
cd backend/ai-service
mvn spring-boot:run

# Terminal 6 - Frontend
cd frontend
npm run dev
```

## Tests de validation

Après démarrage, vérifiez que les endpoints fonctionnent :

### 1. Vérification du Gateway
```bash
curl http://localhost:8080/api/health
```

### 2. Vérification des services
```bash
# Auth service
curl http://localhost:8080/api/auth/health

# Teams service
curl -H "Authorization: Bearer <token>" http://localhost:8080/api/teams

# System alerts
curl -H "Authorization: Bearer <token>" http://localhost:8080/api/system/alerts

# Learning paths (nécessite un userId valide)
curl -H "Authorization: Bearer <token>" http://localhost:8080/api/learning-paths/user/994
```

### 3. Vérification depuis le navigateur
1. Ouvrir http://localhost:3001
2. Se connecter avec un compte test
3. Ouvrir la console du navigateur (F12)
4. Vérifier qu'il n'y a plus d'erreurs 404

## Identifiants de test

**Format des mots de passe étudiants :** `nomdefamille2025!`

Exemples :
- `hakimi.othmane1-eleve@tarl.ma` / `hakimi2025!`
- `alami.fatima1-eleve@tarl.ma` / `alami2025!`
- `bennani.ahmed1-eleve@tarl.ma` / `bennani2025!`

## Fichiers modifiés

### Frontend
1. `frontend/src/services/authService.js`
2. `frontend/src/services/teamService.js`
3. `frontend/src/services/systemService.js`

### Backend
1. `backend/auth-service/src/main/java/com/tarl/authservice/controller/SystemController.java` (NOUVEAU)
2. `backend/gateway-service/src/main/java/com/tarl/gatewayservice/config/GatewayConfig.java`

## Prochaines étapes recommandées

1. **Recompiler les services backend modifiés**
   ```bash
   # Gateway Service
   cd backend/gateway-service
   mvn clean package -DskipTests
   
   # Auth Service
   cd backend/auth-service
   mvn clean package -DskipTests
   ```

2. **Redémarrer la plateforme**
   ```bash
   docker-compose down
   docker-compose up -d --build
   ```

3. **Tester tous les endpoints** depuis le frontend

4. **Monitorer les logs** pour détecter d'autres erreurs potentielles
   ```bash
   # Voir tous les logs
   docker-compose logs -f
   
   # Logs d'un service spécifique
   docker logs tarl_gateway_service -f
   docker logs tarl_user_service -f
   docker logs tarl_frontend -f
   ```

## Notes importantes

- Le AI Service doit être démarré pour que les parcours d'apprentissage fonctionnent
- Tous les services utilisent la même clé JWT pour la sécurité
- Les services communiquent via le réseau Docker `tarl_network`
- Le frontend utilise un proxy Vite en développement pour éviter les problèmes CORS

## Support

En cas de problème :
1. Vérifier que tous les services Docker sont démarrés : `docker ps`
2. Consulter les logs : `docker-compose logs -f`
3. Vider le cache du navigateur : Ctrl + Shift + Delete
4. Recharger la page : Ctrl + Shift + R
5. Consulter les fichiers de documentation dans le dossier `docs/`

