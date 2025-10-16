# Résumé des Corrections - Erreurs API

## Problèmes Identifiés et Corrigés

### 1. ✅ Endpoint `/auth/verify` - 404 Not Found
**Problème:** L'endpoint de vérification n'était pas configuré correctement dans le frontend.

**Solution:**
- Ajouté `VERIFY: '${API_CONFIG.AUTH_BASE_URL}/auth/verify'` dans `frontend/src/config/api.js`
- Modifié `verifyToken()` dans `authService.js` pour utiliser `API_ENDPOINTS.AUTH.VERIFY`

### 2. ✅ Configuration Gateway - Microservices URLs
**Problème:** Le gateway utilisait des noms Docker (`user-service:8081`) qui ne fonctionnent pas en développement local.

**Solution:**
- Modifié `GatewayConfig.java` pour utiliser des variables d'environnement configurables
- Ajouté des valeurs par défaut pour développement local (`http://localhost:8081`, etc.)
- Mis à jour `application.properties` avec les nouvelles propriétés
- Mis à jour `docker-compose.yml` pour les noms Docker en production

### 3. ✅ Endpoints Teacher Dashboard - Multiples 404
**Problème:** Les endpoints du frontend ne correspondaient pas à ceux du backend.

**Corrections dans `dashboardService.js`:**
- ❌ **Ancien:** `/teachers/dashboard` 
- ✅ **Nouveau:** `/teachers/{teacherId}/dashboard`

- ❌ **Ancien:** `/teachers/classes?teacherId={id}`
- ✅ **Nouveau:** `/teachers/{teacherId}/tarl-groups`

- ❌ **Ancien:** `/teachers/students?teacherId={id}`
- ✅ **Nouveau:** Récupéré depuis le dashboard principal

- ❌ **Ancien:** `/teachers/groups?teacherId={id}`
- ✅ **Nouveau:** `/teachers/{teacherId}/tarl-groups`

- ❌ **Ancien:** `/teachers/recent-activities?teacherId={id}`
- ✅ **Nouveau:** Récupéré depuis le dashboard principal

- ❌ **Ancien:** `/teachers/adaptive-insights`, `/teachers/intervention-recommendations`, etc.
- ✅ **Nouveau:** Récupérés depuis le dashboard principal (endpoints non encore implémentés)

### 4. ⚠️ Login 400 Bad Request
**Problème Potentiel:** Vous accédez au frontend sur le port 3001 au lieu du port du serveur de développement.

**Ports Corrects:**
- **Frontend Dev:** http://localhost:5173 (Vite dev server)
- **Backend Gateway:** http://localhost:8080
- **Auth Service:** http://localhost:8081

**Actions à vérifier:**
1. Assurez-vous d'accéder à `http://localhost:5173` pour le développement
2. Vérifiez que le backend est démarré sur le port 8080
3. Vérifiez que l'auth-service est démarré sur le port 8081

## Architecture des Services

### Ports
```
┌─────────────────────────────────────┐
│  Frontend (Vite)                     │
│  Port: 5173                          │
│  Proxy /api/* → localhost:8080       │
└──────────────┬──────────────────────┘
               │
               ↓
┌─────────────────────────────────────┐
│  API Gateway                         │
│  Port: 8080                          │
│  Routes:                             │
│  - /api/auth/** → auth-service:8081  │
│  - /api/teachers/** → auth-service   │
│  - /api/teams/** → auth-service      │
│  - /api/classes/** → auth-service    │
└──────────────┬──────────────────────┘
               │
               ↓
┌─────────────────────────────────────┐
│  Auth Service                        │
│  Port: 8081                          │
│  Base de données: tarl_users         │
└─────────────────────────────────────┘
```

### Endpoints du Backend (Auth Service)

#### Authentification
- `POST /api/auth/login` - Connexion
- `POST /api/auth/register` - Inscription
- `GET /api/auth/verify` - Vérification du token
- `POST /api/auth/refresh` - Rafraîchir le token
- `POST /api/auth/logout` - Déconnexion

#### Teacher Dashboard
- `GET /api/teachers/{teacherId}/dashboard` - Dashboard complet
- `GET /api/teachers/dashboard/me?userId={userId}` - Mon dashboard
- `GET /api/teachers/{teacherId}/tarl-groups` - Groupes TARL
- `GET /api/teachers/tarl-groups/{groupId}` - Détails d'un groupe
- `POST /api/teachers/{teacherId}/tarl-groups` - Créer un groupe
- `POST /api/teachers/tarl-groups/{groupId}/students/{studentId}` - Assigner un élève
- `DELETE /api/teachers/tarl-groups/{groupId}/students/{studentId}` - Retirer un élève

## Commandes pour Démarrer

### Option 1: Développement Local (Recommandé)

```bash
# Terminal 1 - Backend Gateway
cd backend/gateway-service
mvn spring-boot:run

# Terminal 2 - Auth Service
cd backend/auth-service
mvn spring-boot:run

# Terminal 3 - Frontend
cd frontend
npm run dev
```

Ensuite, accédez à: **http://localhost:5173**

### Option 2: Docker Compose

```bash
docker-compose up --build
```

Ensuite, accédez à: **http://localhost:3001**

## Tests de Connexion

### 1. Vérifier que les services sont actifs

```bash
# Gateway
curl http://localhost:8080/api/health

# Auth Service (direct)
curl http://localhost:8081/api/auth/health
```

### 2. Tester la connexion
Utilisez un compte test ou créez-en un nouveau.

**Format de la requête:**
```json
{
  "email": "test@example.com",
  "password": "votremotdepasse"
}
```

### 3. Vérifier les logs
Si l'erreur 400 persiste:
1. Vérifiez les logs du backend gateway
2. Vérifiez les logs de l'auth-service
3. Vérifiez que la base de données est accessible

## Fichiers Modifiés

### Frontend
- ✅ `frontend/src/config/api.js` - Ajout de VERIFY endpoint
- ✅ `frontend/src/services/authService.js` - Utilisation de API_ENDPOINTS
- ✅ `frontend/src/services/dashboardService.js` - Correction de tous les endpoints teacher

### Backend
- ✅ `backend/gateway-service/src/main/java/.../GatewayConfig.java` - URLs configurables
- ✅ `backend/gateway-service/src/main/resources/application.properties` - Nouvelles propriétés
- ✅ `docker-compose.yml` - Variables d'environnement pour le gateway

## Prochaines Étapes

1. **Redémarrer les services** avec les nouvelles configurations
2. **Accéder au frontend** sur le bon port (5173 pour dev, 3001 pour Docker)
3. **Tester la connexion** avec un compte existant
4. **Vérifier le dashboard enseignant** pour confirmer que les endpoints fonctionnent

## Notes Importantes

- ⚠️ **Port 3001**: Utilisé uniquement pour Docker Compose
- ✅ **Port 5173**: Serveur de développement Vite (recommandé pour développement)
- 🔒 **Sécurité**: Les mots de passe utilisent `PlainTextPasswordEncoder` selon la configuration du projet
- 📝 **Format des mots de passe**: `nom2025!` (ex: `alami2025!`)

## Support

Si les erreurs persistent après ces corrections:
1. Vérifiez que tous les services backend sont démarrés
2. Vérifiez la connexion à la base de données PostgreSQL
3. Consultez les logs des services pour plus de détails
4. Vérifiez que vous utilisez le bon port frontend (5173 ou 3001)

