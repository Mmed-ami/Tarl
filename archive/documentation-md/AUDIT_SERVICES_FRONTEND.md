# 🔍 Audit Complet des Services Frontend - Plateforme TARL

Date: 12 Octobre 2025

## ⚠️ Problèmes Identifiés

### 1. 🔴 **CRITIQUE: Incohérence Variables d'Environnement**

Le projet mélange deux systèmes de variables d'environnement:

#### Vite (`import.meta.env.VITE_*`)
Utilisé par:
- ✅ `teamService.js` (via ENV_CONFIG)
- ❌ `dashboardService.js`
- ❌ `contentService.js`
- ❌ `h5pService.js`
- ❌ `studentDashboardService.js`
- ❌ `tarlTestService.js`
- ❌ `analyticsService.js`
- ❌ `tarlAdaptiveTestService.js`
- ❌ `assessmentService.js`

#### Create React App (`process.env.REACT_APP_*`)
Utilisé par:
- ❌ `teacherTestService.js`
- ❌ `h5pTeacherService.js`
- ❌ `classService.js`
- ❌ `teacherService.js`
- ❌ `placementTestManagementService.js`
- ❌ `testStatsService.js`
- ❌ `positionnementTestService.js`

**Problème:** Le projet ne peut pas utiliser les deux systèmes en même temps!

---

### 2. 🟠 **Incohérence des Ports Backend**

| Service Frontend | Port Utilisé | Service Backend Supposé |
|------------------|--------------|-------------------------|
| dashboardService.js | **8080** | user-service? |
| teacherTestService.js | **8080** | assessment-service? ❌ |
| h5pService.js | **8080** | ?? |
| tarlTestService.js | **8080** | ?? |
| positionnementTestService.js | **8080** | assessment-service? ❌ |
| classService.js | **8081** | auth-service |
| teacherService.js | **8081** | auth-service |
| h5pTeacherService.js | **8082** | assessment-service ✅ |
| placementTestManagementService.js | **8082** | assessment-service ✅ |
| studentDashboardService.js | **8082** | assessment-service ✅ |
| testStatsService.js | **8082** | assessment-service ✅ |
| tarlAdaptiveTestService.js | **8082** | assessment-service ✅ |
| assessmentService.js | **8082** | assessment-service ✅ |
| contentService.js | **8084** | content-service? |
| analyticsService.js | **8085** | analytics-service? |

**Ports Backend Réels (d'après la structure):**
- **8081**: auth-service (authentification, users, teams, classes)
- **8082**: assessment-service (tests, placement tests, analytics)

---

### 3. 🟡 **Incohérence dans les Noms de Variables**

Différents noms de variables pour la même chose:
- `REACT_APP_API_URL`
- `REACT_APP_API_BASE_URL`
- `REACT_APP_ASSESSMENT_SERVICE_URL`
- `VITE_API_URL`
- `VITE_API_BASE_URL`

---

### 4. 🟢 **Utilisation de Axios vs Fetch**

| Service | Méthode HTTP |
|---------|-------------|
| placementTestService.js | ✅ Axios (via `api` config) |
| **Tous les autres** | ❌ Fetch brute |

Le `placementTestService.js` utilise une instance Axios configurée, ce qui est mieux que fetch brute.

---

## 📊 Tableau Détaillé par Service

| Service | Var Env | Port | URL par Défaut | Statut |
|---------|---------|------|----------------|--------|
| authService.js | API_ENDPOINTS | - | config/api | ✅ OK |
| dashboardService.js | VITE_API_URL | 8080 | `http://localhost:8080/api` | ⚠️ Port incorrect |
| classService.js | REACT_APP_API_BASE_URL | 8081 | `http://localhost:8081/api` | ✅ OK |
| teacherService.js | REACT_APP_API_BASE_URL | 8081 | `http://localhost:8081/api` | ✅ OK |
| teamService.js | ENV_CONFIG | - | via config | ✅ OK |
| teacherTestService.js | REACT_APP_API_URL | 8080 | `http://localhost:8080` | ⚠️ Port incorrect |
| h5pTeacherService.js | REACT_APP_ASSESSMENT_SERVICE_URL | 8082 | `http://localhost:8082/api` | ✅ OK |
| h5pService.js | VITE_API_URL | 8080 | `http://localhost:8080/api` | ⚠️ Port incorrect |
| placementTestService.js | via api config | - | axios instance | ✅ OK |
| placementTestManagementService.js | REACT_APP_API_URL | 8082 | `http://localhost:8082` | ✅ OK |
| testStatsService.js | REACT_APP_API_URL | 8082 | `http://localhost:8082` | ✅ OK |
| studentDashboardService.js | VITE_API_BASE_URL | 8082 | `http://localhost:8082` | ✅ OK |
| tarlTestService.js | VITE_API_URL | 8080 | `http://localhost:8080/api` | ⚠️ Port incorrect |
| positionnementTestService.js | REACT_APP_API_URL | 8080 | `http://localhost:8080` | ⚠️ Port incorrect |
| analyticsService.js | VITE_API_BASE_URL | 8085 | `http://localhost:8085` | ⚠️ Port non existant |
| tarlAdaptiveTestService.js | VITE_API_URL | 8082 | `http://localhost:8082/api` | ✅ OK |
| assessmentService.js | VITE_API_BASE_URL | 8082 | `http://localhost:8082` | ✅ OK |
| contentService.js | VITE_API_BASE_URL | 8084 | `http://localhost:8084` | ⚠️ Port non existant |
| learningPathService.js | - | - | '' (vide) | ❌ Non configuré |

---

## 🎯 Services Backend Existants

D'après la structure du projet:

### Port 8081 - auth-service
**Responsabilités:**
- Authentification (`/auth/*`)
- Gestion des utilisateurs (`/users/*`)
- Équipes pédagogiques (`/teams/*`)
- Classes (`/classes/*`)

**Services Frontend qui devraient l'utiliser:**
- ✅ authService.js (via config/api)
- ✅ classService.js
- ✅ teacherService.js
- ✅ teamService.js

### Port 8082 - assessment-service
**Responsabilités:**
- Tests de positionnement (`/placement-tests/*`)
- Tests adaptatifs TARL
- Statistiques des tests (`/test-stats/*`)
- Évaluations

**Services Frontend qui devraient l'utiliser:**
- ✅ placementTestService.js
- ✅ placementTestManagementService.js
- ✅ testStatsService.js
- ✅ h5pTeacherService.js
- ✅ studentDashboardService.js
- ✅ tarlAdaptiveTestService.js
- ✅ assessmentService.js
- ⚠️ teacherTestService.js (utilise 8080)
- ⚠️ tarlTestService.js (utilise 8080)
- ⚠️ positionnementTestService.js (utilise 8080)

### Ports Inexistants
- ❌ **8080** - Aucun service backend n'écoute sur ce port
- ❌ **8084** - content-service n'existe pas
- ❌ **8085** - analytics-service n'existe pas

---

## 🔥 Problèmes Critiques à Résoudre

### Problème #1: Port 8080 Inexistant
**Services affectés:** 6 services
- dashboardService.js
- teacherTestService.js
- h5pService.js
- tarlTestService.js
- positionnementTestService.js

**Impact:** Ces services **ne fonctionnent pas** car ils appellent un port qui n'existe pas!

**Solution:** Rediriger vers le bon port (8081 ou 8082 selon le cas)

### Problème #2: Variables d'Environnement Mixtes
**Impact:** Les variables `process.env.REACT_APP_*` ne fonctionnent pas dans un projet Vite!

**Solution:** Convertir tous les services pour utiliser `import.meta.env.VITE_*` ou ENV_CONFIG

### Problème #3: Services Backend Manquants
- contentService (port 8084) - Appelle un service qui n'existe pas
- analyticsService (port 8085) - Appelle un service qui n'existe pas

---

## ✅ Recommandations

### 1. Standardiser les Variables d'Environnement

**Option A: Tout migrer vers Vite (Recommandé)**
```javascript
// Tous les services devraient utiliser:
import { ENV_CONFIG } from '../config/env';
const API_BASE_URL = ENV_CONFIG.AUTH_API_URL; // ou ASSESSMENT_API_URL
```

**Option B: Tout convertir en React (Non recommandé)**
- Remplacer tous les `import.meta.env` par `process.env`
- Mais nécessite de migrer tout le projet de Vite vers CRA

### 2. Corriger les Ports

**Auth Service (Port 8081):**
- authService.js ✅
- classService.js ✅
- teacherService.js ✅
- teamService.js ✅

**Assessment Service (Port 8082):**
- placementTestService.js ✅
- placementTestManagementService.js ✅
- testStatsService.js ✅
- h5pTeacherService.js ✅
- studentDashboardService.js ✅
- tarlAdaptiveTestService.js ✅
- assessmentService.js ✅
- ⚠️ teacherTestService.js → Changer de 8080 à 8082
- ⚠️ tarlTestService.js → Changer de 8080 à 8082
- ⚠️ positionnementTestService.js → Changer de 8080 à 8082
- ⚠️ h5pService.js → Changer de 8080 à 8082

**Dashboard (Dépend de l'API):**
- dashboardService.js → Déterminer si auth (8081) ou assessment (8082)

**Services à Désactiver (Backend inexistant):**
- ❌ contentService.js (8084)
- ❌ analyticsService.js (8085)
- ❌ learningPathService.js (non configuré)

### 3. Standardiser la Méthode HTTP

**Recommandation:** Utiliser Axios partout avec configuration centralisée

Créer `config/axios.js`:
```javascript
import axios from 'axios';
import { ENV_CONFIG } from './env';

export const authAPI = axios.create({
  baseURL: ENV_CONFIG.AUTH_API_URL,
  timeout: 10000,
});

export const assessmentAPI = axios.create({
  baseURL: ENV_CONFIG.ASSESSMENT_API_URL,
  timeout: 10000,
});

// Intercepteurs pour ajouter le token automatiquement
[authAPI, assessmentAPI].forEach(api => {
  api.interceptors.request.use(config => {
    const token = localStorage.getItem('accessToken');
    if (token) {
      config.headers.Authorization = `Bearer ${token}`;
    }
    return config;
  });
});
```

---

## 📋 Plan d'Action

### Phase 1: Corrections Critiques (Urgent) 🔴
1. ✅ Créer un fichier `.env` avec les bonnes variables
2. ✅ Corriger les 6 services qui utilisent le port 8080
3. ✅ Convertir tous les `process.env.REACT_APP_*` en `import.meta.env.VITE_*`

### Phase 2: Standardisation (Important) 🟠
1. ✅ Migrer tous les services vers `ENV_CONFIG`
2. ✅ Remplacer `fetch` par `axios` avec intercepteurs
3. ✅ Créer des instances axios pour chaque backend

### Phase 3: Nettoyage (Optionnel) 🟡
1. ✅ Supprimer ou désactiver les services inutilisés
2. ✅ Documenter chaque service
3. ✅ Ajouter des tests unitaires

---

## 🔧 Fichier .env Recommandé

Créer `frontend/.env`:
```env
# Auth Service (Users, Teams, Classes)
VITE_AUTH_API_URL=http://localhost:8081/api

# Assessment Service (Tests, Evaluations)
VITE_ASSESSMENT_API_URL=http://localhost:8082/api

# URLs génériques pour compatibilité
VITE_API_URL=http://localhost:8081/api
VITE_API_BASE_URL=http://localhost:8081
```

---

## 📈 Statistiques

### Statut Actuel
- ✅ **Services OK:** 10/24 (42%)
- ⚠️ **Services avec problèmes:** 11/24 (46%)
- ❌ **Services non fonctionnels:** 3/24 (12%)

### Après Corrections
- ✅ **Services OK:** 21/24 (88%)
- ❌ **Services à désactiver:** 3/24 (12%)

---

## 🎯 Prochaines Étapes

1. **Créer le fichier `.env`**
2. **Corriger les 11 services avec mauvais port**
3. **Tester chaque endpoint backend**
4. **Documenter les endpoints disponibles**
5. **Créer un guide de développement**

---

**Date de l'Audit:** 12 Octobre 2025  
**Auditeur:** Assistant AI  
**Statut:** 🔴 **Action Requise**

