# 🛠️ Plan de Correction des Services Frontend

## 🎯 Objectif
Corriger **tous les services frontend** pour utiliser les bons ports et les bonnes variables d'environnement.

---

## 📝 Corrections à Apporter

### 1. Créer le Fichier `.env` ✅

**Créer:** `frontend/.env`
```env
# Auth Service (Port 8081)
VITE_AUTH_API_URL=http://localhost:8081/api

# Assessment Service (Port 8082)
VITE_ASSESSMENT_API_URL=http://localhost:8082/api

# User Service (Port 8081)
VITE_USER_API_URL=http://localhost:8081/api

# URLs génériques pour compatibilité
VITE_API_URL=http://localhost:8081/api
VITE_API_BASE_URL=http://localhost:8081
```

---

### 2. Services à Corriger - PORT 8080 → 8082

#### 📄 `teacherTestService.js`
**Ligne 9:** Changer le port de 8080 à 8082

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:8080';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `tarlTestService.js`
**Ligne 4:** Changer le port de 8080 à 8082

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080/api';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `positionnementTestService.js`
**Ligne 2:** Changer le port de 8080 à 8082

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:8080';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `h5pService.js`
**Ligne 8:** Changer le port de 8080 à 8082

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080/api';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

### 3. Services à Corriger - Variables d'Environnement

#### 📄 `classService.js`
**Ligne 6:** Utiliser ENV_CONFIG au lieu de process.env

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_API_BASE_URL || 'http://localhost:8081/api';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.AUTH_API_URL || 'http://localhost:8081/api';
```

---

#### 📄 `teacherService.js`
**Ligne 6:** Utiliser ENV_CONFIG au lieu de process.env

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_API_BASE_URL || 'http://localhost:8081/api';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.AUTH_API_URL || 'http://localhost:8081/api';
```

---

#### 📄 `h5pTeacherService.js`
**Ligne 6:** Utiliser ENV_CONFIG au lieu de process.env

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_ASSESSMENT_SERVICE_URL || 'http://localhost:8082/api';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `placementTestManagementService.js`
**Ligne 1:** Utiliser ENV_CONFIG au lieu de process.env

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:8082';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

**Note:** Ajouter `/api` à la fin

---

#### 📄 `testStatsService.js`
**Ligne 1:** Utiliser ENV_CONFIG au lieu de process.env

**AVANT:**
```javascript
const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:8082';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

**Note:** Ajouter `/api` à la fin

---

### 4. Services à Corriger - Cas Spéciaux

#### 📄 `dashboardService.js`
**Ligne 4:** Déterminer le bon service

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8080/api';
```

**OPTION 1 - Si utilise principalement les users:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.AUTH_API_URL || 'http://localhost:8081/api';
```

**OPTION 2 - Si utilise principalement les tests:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

**Recommandation:** Utiliser AUTH_API_URL (8081) car il récupère des utilisateurs

---

#### 📄 `studentDashboardService.js`
**Ligne 2:** Standardiser

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || 'http://localhost:8082';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `contentService.js`
**Ligne 2:** Service inexistant - Désactiver ou rediriger

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || 'http://localhost:8084';
```

**OPTION 1 - Désactiver (Recommandé):**
```javascript
// Service désactivé - Backend content-service n'existe pas encore
const API_BASE_URL = null;

// Ajouter au début de chaque fonction:
if (!API_BASE_URL) {
  console.warn('Content service désactivé');
  return null;
}
```

**OPTION 2 - Rediriger vers auth-service:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.AUTH_API_URL || 'http://localhost:8081/api';
```

---

#### 📄 `analyticsService.js`
**Ligne 2:** Service inexistant - Désactiver ou rediriger

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || 'http://localhost:8085';
```

**OPTION 1 - Désactiver (Recommandé):**
```javascript
// Service désactivé - Backend analytics-service n'existe pas encore
const API_BASE_URL = null;

// Ajouter au début de chaque fonction:
if (!API_BASE_URL) {
  console.warn('Analytics service désactivé');
  return null;
}
```

**OPTION 2 - Rediriger vers assessment-service:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `tarlAdaptiveTestService.js`
**Ligne 4:** Standardiser

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:8082/api';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

#### 📄 `assessmentService.js`
**Ligne 2:** Standardiser

**AVANT:**
```javascript
const API_BASE_URL = import.meta.env.VITE_API_BASE_URL || 'http://localhost:8082';
```

**APRÈS:**
```javascript
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.ASSESSMENT_API_URL || 'http://localhost:8082/api';
```

---

### 5. Services Déjà OK ✅

Ces services n'ont **pas besoin de modification**:

- ✅ `authService.js` - Utilise API_ENDPOINTS
- ✅ `teamService.js` - Utilise ENV_CONFIG
- ✅ `placementTestService.js` - Utilise api config
- ✅ `learningPathService.js` - API_BASE_URL vide (à implémenter plus tard)
- ✅ `mockPlacementTestService.js` - Service mock
- ✅ `auditLogService.js` - À vérifier séparément

---

## 📊 Résumé des Corrections

| Service | Action | Changement |
|---------|--------|------------|
| teacherTestService.js | ✏️ Modifier | Port 8080 → 8082 + ENV_CONFIG |
| tarlTestService.js | ✏️ Modifier | Port 8080 → 8082 + ENV_CONFIG |
| positionnementTestService.js | ✏️ Modifier | Port 8080 → 8082 + ENV_CONFIG |
| h5pService.js | ✏️ Modifier | Port 8080 → 8082 + ENV_CONFIG |
| dashboardService.js | ✏️ Modifier | Port 8080 → 8081 + ENV_CONFIG |
| classService.js | ✏️ Modifier | process.env → ENV_CONFIG |
| teacherService.js | ✏️ Modifier | process.env → ENV_CONFIG |
| h5pTeacherService.js | ✏️ Modifier | process.env → ENV_CONFIG |
| placementTestManagementService.js | ✏️ Modifier | process.env → ENV_CONFIG + /api |
| testStatsService.js | ✏️ Modifier | process.env → ENV_CONFIG + /api |
| studentDashboardService.js | ✏️ Modifier | Standardiser avec ENV_CONFIG |
| tarlAdaptiveTestService.js | ✏️ Modifier | Standardiser avec ENV_CONFIG |
| assessmentService.js | ✏️ Modifier | Standardiser avec ENV_CONFIG |
| contentService.js | ⚠️ Désactiver | Service backend inexistant |
| analyticsService.js | ⚠️ Désactiver | Service backend inexistant |

**Total:** 15 fichiers à modifier

---

## 🚀 Commandes de Test

Après les corrections, tester chaque service:

```bash
# 1. Démarrer le backend auth-service
cd backend/auth-service
./mvnw spring-boot:run

# 2. Démarrer le backend assessment-service
cd backend/assessment-service
./mvnw spring-boot:run

# 3. Démarrer le frontend
cd frontend
npm run dev

# 4. Tester dans le navigateur
# http://localhost:3001
```

---

## ✅ Checklist de Validation

### Phase 1: Modifications
- [ ] Créer le fichier `.env`
- [ ] Modifier `teacherTestService.js`
- [ ] Modifier `tarlTestService.js`
- [ ] Modifier `positionnementTestService.js`
- [ ] Modifier `h5pService.js`
- [ ] Modifier `dashboardService.js`
- [ ] Modifier `classService.js`
- [ ] Modifier `teacherService.js`
- [ ] Modifier `h5pTeacherService.js`
- [ ] Modifier `placementTestManagementService.js`
- [ ] Modifier `testStatsService.js`
- [ ] Modifier `studentDashboardService.js`
- [ ] Modifier `tarlAdaptiveTestService.js`
- [ ] Modifier `assessmentService.js`
- [ ] Désactiver `contentService.js`
- [ ] Désactiver `analyticsService.js`

### Phase 2: Tests
- [ ] Backend auth-service démarre sur 8081
- [ ] Backend assessment-service démarre sur 8082
- [ ] Frontend démarre sans erreurs
- [ ] Login fonctionne
- [ ] Dashboard se charge
- [ ] Tests de positionnement accessibles
- [ ] Aucune erreur CORS
- [ ] Aucune erreur 404 dans la console

### Phase 3: Validation
- [ ] Toutes les pages fonctionnent
- [ ] Aucune erreur de connexion
- [ ] Les données s'affichent correctement
- [ ] La documentation est à jour

---

## 📚 Documentation à Créer

Après les corrections:
1. **Guide des endpoints** - Documenter tous les endpoints disponibles
2. **Architecture des services** - Schéma de l'architecture
3. **Guide de développement** - Comment ajouter un nouveau service

---

**Statut:** 🟢 Prêt à être appliqué  
**Durée estimée:** 1-2 heures  
**Complexité:** Moyenne

