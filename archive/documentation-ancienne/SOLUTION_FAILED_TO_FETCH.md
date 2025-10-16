# 🔧 Solution - Erreur "Failed to fetch" lors de la sauvegarde

**Erreur :** `Failed to fetch` lors de la sauvegarde des résultats du test  
**Cause :** Token JWT manquant, invalide ou expiré  
**Gravité :** ⚠️ Moyenne - Les résultats ne s'enregistrent pas

---

## 🔍 Diagnostic Effectué

### Logs du Gateway
```
Authorization failed: Access Denied
No SecurityContext found in WebSession
```

**Interprétation :** Le backend refuse la requête car elle n'est pas authentifiée.

### Cause Probable
1. ❌ **Token JWT expiré** : Le test a duré trop longtemps
2. ❌ **Token non stocké** : Problème avec localStorage/sessionStorage
3. ❌ **Token non envoyé** : Le frontend n'inclut pas le token dans les requêtes

---

## ✅ Solutions Immédiates

### Solution 1 : Se Reconnecter et Repasser le Test (RECOMMANDÉ)

1. **Se déconnecter** (si possible) ou **fermer l'onglet**
2. **Rouvrir** : http://localhost:3001
3. **Se reconnecter** avec :
   - Email : `eljaouhari-jamila.student@tarl.ma`
   - Mot de passe : `eljaouhari2025!`
4. **Passer un test RAPIDEMENT** (en quelques minutes)
5. **Terminer le test**

➡️ **Le token sera frais et valide**

### Solution 2 : Rafraîchir la Page AVANT de Terminer le Test

Si le test est en cours :
1. **Ne PAS terminer le test** tout de suite
2. **Rafraîchir la page** (F5)
3. **Se reconnecter** si demandé
4. **Reprendre et terminer le test**

### Solution 3 : Vérifier le Stockage du Token

**Ouvrir la Console du Navigateur** (F12) :

#### Vérifier localStorage
```javascript
console.log(localStorage.getItem('accessToken'));
console.log(localStorage.getItem('refreshToken'));
```

**Résultat attendu :**
- Si `null` → Le token n'est pas stocké ❌
- Si une chaîne longue (JWT) → Le token est stocké ✅

#### Vérifier sessionStorage
```javascript
console.log(sessionStorage.getItem('accessToken'));
console.log(sessionStorage.getItem('user'));
```

---

## 🔧 Solutions Techniques (Développeurs)

### Vérifier l'Envoi du Token

Le frontend doit envoyer le token dans les requêtes :

```javascript
// Dans TarlTestPage.jsx - saveTestResultsToBackend()
const token = getAccessToken();

fetch(`${API_BASE_URL}/api/test-results`, {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': `Bearer ${token}`,  // ← IMPORTANT !
  },
  body: JSON.stringify(testResultData)
})
```

### Vérifier la Durée de Vie du Token

Le token JWT a une durée de vie limitée (généralement 1 heure). Si le test dure plus longtemps, le token expire.

**Solution :** Implémenter le refresh automatique du token :

```javascript
// Rafraîchir le token avant qu'il n'expire
if (isTokenExpiringSoon()) {
  await refreshAccessToken();
}
```

### Vérifier le Gateway

Le gateway doit autoriser l'accès à `/api/test-results` :

```java
// GatewaySecurityConfig.java
.pathMatchers("/api/test-results/**").authenticated()
.pathMatchers("/api/student-responses/**").authenticated()
```

---

## 🧪 Tests de Validation

### Test 1 : Token Présent ?

**Console navigateur (F12) :**
```javascript
localStorage.getItem('accessToken')
```

**Résultat :**
- ✅ `"eyJhbGciOiJIUzI1NiIs..."` → Token présent
- ❌ `null` → Token manquant

### Test 2 : Token Valide ?

**Test d'authentification :**
```bash
TOKEN="VOTRE_TOKEN_ICI"
curl -H "Authorization: Bearer $TOKEN" http://localhost:8080/api/test-results
```

**Résultat :**
- ✅ Status 200 ou 405 (Method Not Allowed) → Token valide
- ❌ Status 401 (Unauthorized) → Token invalide/expiré

### Test 3 : Connexion via API

**PowerShell :**
```powershell
$body = @{
    email = "eljaouhari-jamila.student@tarl.ma"
    password = "eljaouhari2025!"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/login" `
    -Method POST `
    -ContentType "application/json" `
    -Body $body

Write-Host "Token: $($response.accessToken)"
```

**Résultat attendu :**
```
Token: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

---

## 🔄 Workaround Temporaire

Si le problème persiste, voici une solution de contournement pour tester :

### Désactiver temporairement l'authentification pour /api/test-results

**⚠️ À utiliser UNIQUEMENT pour le développement !**

Dans `gateway-service/src/main/java/.../GatewaySecurityConfig.java` :

```java
@Bean
public SecurityWebFilterChain securityWebFilterChain(ServerHttpSecurity http) {
    http
        .csrf().disable()
        .authorizeExchange()
            .pathMatchers("/api/auth/**").permitAll()
            .pathMatchers("/api/health").permitAll()
            .pathMatchers("/api/test-results/**").permitAll()  // ← Temporaire !
            .pathMatchers("/api/student-responses/**").permitAll()  // ← Temporaire !
            .anyExchange().authenticated();
    
    return http.build();
}
```

**Puis recompiler et redéployer :**
```bash
cd backend/gateway-service
mvn clean install -DskipTests
docker-compose restart gateway-service
```

---

## 📊 Logs à Consulter

### 1. Logs Frontend (Console Navigateur)

**Ouvrir F12 → Console** et chercher :
- Erreurs `Failed to fetch`
- Erreurs `401 Unauthorized`
- Messages de débogage du token

### 2. Logs Gateway

```bash
docker logs tarl_gateway_service -f
```

Chercher :
- `Authorization failed: Access Denied`
- `No SecurityContext found`
- `JWT token is expired`

### 3. Logs Auth Service

```bash
docker logs tarl_user_service -f
```

Chercher :
- Erreurs de validation du token
- Erreurs de connexion

---

## ✅ Checklist de Résolution

- [ ] Se reconnecter à la plateforme
- [ ] Vérifier que le token est présent dans localStorage
- [ ] Passer un test rapidement (< 15 minutes)
- [ ] Vérifier que les résultats s'enregistrent
- [ ] Consulter les logs du gateway si le problème persiste
- [ ] Vérifier la durée de vie du token JWT

---

## 🎯 Solution Définitive (Pour Production)

1. **Implémenter le refresh automatique du token**
   - Détecter quand le token va expirer
   - Appeler `/api/auth/refresh` automatiquement
   - Mettre à jour le token dans localStorage

2. **Augmenter la durée de vie du token** (si approprié)
   - Modifier `JwtTokenUtil.java`
   - Augmenter `JWT_TOKEN_VALIDITY` (ex: de 1h à 2h)

3. **Sauvegarder les réponses en temps réel**
   - Enregistrer chaque réponse immédiatement
   - Ne pas attendre la fin du test
   - Utiliser un mécanisme de retry en cas d'échec

4. **Implémenter un système de cache local**
   - Sauvegarder temporairement dans localStorage
   - Synchroniser avec le backend quand possible
   - Gérer les cas de perte de connexion

---

## 📞 Actions Immédiates

### Pour Jamila

1. ✅ **Se reconnecter** : http://localhost:3001
2. ✅ **Repasser le test** (rapidement)
3. ✅ **Vérifier l'enregistrement** des résultats

### Pour l'Administrateur

1. ✅ **Surveiller les logs** du gateway
2. ✅ **Vérifier la durée de vie** du token JWT
3. ✅ **Planifier l'implémentation** du refresh automatique

---

**La solution la plus simple : Se reconnecter et repasser le test !** 🚀

**URL :** http://localhost:3001

