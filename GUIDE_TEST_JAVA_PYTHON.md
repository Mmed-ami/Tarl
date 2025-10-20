# 🔗 GUIDE DE TEST - INTÉGRATION JAVA ↔ PYTHON

**Objectif :** Vérifier que le service AI Java peut appeler le service Python AI

---

## ✅ PRÉREQUIS

- [x] Service Python fonctionne sur http://localhost:8000  
- [ ] Service Spring Boot AI (port 8083) à démarrer  

---

## 🚀 MÉTHODE 1 : TEST AVEC SPRING BOOT LOCAL

### Étape 1 : Vérifier que Python tourne

```powershell
curl http://localhost:8000/health
```

✅ **Doit répondre :** `{"status": "healthy"}`

---

### Étape 2 : Lancer Spring Boot AI Service

```powershell
cd D:\STIDRAK\Plateforme_Tarl\backend\ai-service
mvn spring-boot:run
```

**Attendre le message :**
```
Started AiServiceApplication in X.XXX seconds
```

---

### Étape 3 : Tester l'appel Java → Python

**Créer données de test (créer fichier `test_grouping_request.json`) :**

```json
{
  "students": [
    {
      "studentId": 1,
      "studentName": "Élève Test 1",
      "scoreGlobal": 80.0,
      "errorRateObjective1": 10.0,
      "errorRateObjective2": 20.0,
      "errorRateObjective3": 15.0,
      "errorRateObjective4": 25.0,
      "errorRateObjective5": 10.0,
      "averageTimeSeconds": 45.0,
      "maxDifficultyMastered": "hard"
    },
    {
      "studentId": 2,
      "studentName": "Élève Test 2",
      "scoreGlobal": 60.0,
      "errorRateObjective1": 30.0,
      "errorRateObjective2": 40.0,
      "errorRateObjective3": 35.0,
      "errorRateObjective4": 50.0,
      "errorRateObjective5": 20.0,
      "averageTimeSeconds": 60.0,
      "maxDifficultyMastered": "medium"
    },
    {
      "studentId": 3,
      "studentName": "Élève Test 3",
      "scoreGlobal": 85.0,
      "errorRateObjective1": 5.0,
      "errorRateObjective2": 10.0,
      "errorRateObjective3": 8.0,
      "errorRateObjective4": 12.0,
      "errorRateObjective5": 7.0,
      "averageTimeSeconds": 35.0,
      "maxDifficultyMastered": "hard"
    }
  ],
  "optimalGroupSize": 10,
  "algorithm": "kmeans",
  "classId": 1,
  "level": "CE6",
  "subject": "maths"
}
```

**Appeler l'endpoint :**

```powershell
curl -X POST http://localhost:8083/api/ai/learning-groups/create `
  -H "Content-Type: application/json" `
  -d (Get-Content test_grouping_request.json -Raw)
```

**Résultat attendu :**
```json
{
  "groups": [
    {
      "groupNumber": 1,
      "groupName": "Parcours 1 - Renforcement",
      "studentCount": X,
      "averageScore": XX.X,
      ...
    },
    ...
  ],
  "silhouetteScore": 0.XXX,
  "algorithmVersion": "KMeans_k3_v1.0"
}
```

---

### Étape 4 : Vérifier les logs

**Logs Python (terminal où tourne Flask) :**
```
📥 Requête K-Means reçue
🔵 K-Means: 3 élèves, 8 features, k=3
✓ Normalisation terminée
✓ Clustering terminé en X itérations
✓ Silhouette Score: 0.XXX
✅ K-Means terminé
127.0.0.1 - - [20/Oct/2025] "POST /api/ml/cluster/kmeans HTTP/1.1" 200 -
```

**Logs Java (console Spring Boot) :**
```
Appel du service Python pour K-Means avec k=3
Clustering terminé. Silhouette score: 0.XXX
Regroupement de 3 élèves de la classe 1 en 3 parcours pour maths
Groupe Parcours 1 - Renforcement sauvegardé avec X élèves
```

✅ **Si tu vois ces logs → INTÉGRATION RÉUSSIE !**

---

## 🐳 MÉTHODE 2 : TEST AVEC DOCKER COMPOSE (COMPLET)

### Étape 1 : Build des images

```powershell
cd D:\STIDRAK\Plateforme_Tarl

# Build Python AI
docker-compose build python-ai-service

# Build AI Service Java
docker-compose build ai-service
```

---

### Étape 2 : Lancer les services nécessaires

```powershell
# Lancer base de données + services AI
docker-compose up -d postgres redis python-ai-service ai-service
```

---

### Étape 3 : Vérifier que tout est up

```powershell
docker ps

# Tu dois voir :
# tarl_postgres
# tarl_redis
# tarl_python_ai
# tarl_ai_service
```

---

### Étape 4 : Tester communication interne Docker

```powershell
# Test 1 : Python AI accessible
docker exec tarl_ai_service curl http://python-ai-service:8000/health

# Résultat attendu : {"status": "healthy"}
```

✅ **Si ça fonctionne → Les services peuvent communiquer !**

---

### Étape 5 : Test complet avec données

**Créer test dans le conteneur :**

```powershell
# Copier fichier JSON dans conteneur
docker cp test_grouping_request.json tarl_ai_service:/app/test.json

# Appeler endpoint depuis le conteneur
docker exec tarl_ai_service curl -X POST http://localhost:8083/api/ai/learning-groups/create \
  -H "Content-Type: application/json" \
  -d @/app/test.json
```

---

## 📊 CHECKLIST DE VALIDATION

### Communication réseau
- [ ] Python AI accessible depuis localhost:8000
- [ ] AI Service accessible depuis localhost:8083
- [ ] Python AI accessible depuis conteneur Java (docker exec)

### Endpoints fonctionnels
- [x] `/health` répond (Python)
- [ ] `/api/ml/cluster/kmeans` fonctionne (Python)
- [ ] `/api/ai/learning-groups/create` fonctionne (Java)

### Logs corrects
- [x] Logs Python structurés
- [ ] Logs Java montrent appel Python
- [ ] Pas d'erreurs HTTP (404, 500)

---

## 🐛 DÉPANNAGE

### Erreur : "Connection refused" (Java → Python)

**Cause :** Service Python pas accessible

**Solutions :**
```powershell
# Vérifier que Python tourne
curl http://localhost:8000/health

# Si non, relancer
cd backend\python-ai-service
.\LANCER_SERVICE.bat
```

---

### Erreur : "Read timed out"

**Cause :** Timeout trop court

**Solution :** Augmenter timeout dans `application.properties` :
```properties
python.ai.service.timeout=60000
```

---

### Erreur : "404 Not Found"

**Cause :** URL incorrecte

**Vérifier dans logs Java :**
```
Appel du service Python pour K-Means avec k=3
URL appelée : http://localhost:8000/api/ml/cluster/kmeans
```

---

### Erreur : "500 Internal Server Error" (Python)

**Voir logs Python :**
```powershell
# Si local
# Regarder terminal où tourne Flask

# Si Docker
docker logs tarl_python_ai
```

**Causes courantes :**
- Données invalides (NaN dans features)
- Matrice mal formée (pas 2D)
- Nombre élèves < n_clusters

---

## ✅ CRITÈRES DE SUCCÈS

### Test réussi si :

1. ✅ Java peut appeler Python (pas d'erreur connexion)
2. ✅ Python reçoit bien les features (logs montrent matrice N×12)
3. ✅ Python retourne labels + centroids
4. ✅ Java reçoit et parse la réponse
5. ✅ Groupes sauvegardés en base PostgreSQL

### Vérification finale

```sql
-- Connecte-toi à PostgreSQL
docker exec -it tarl_postgres psql -U postgres -d tarl_ai

-- Vérifier groupes créés
SELECT * FROM learning_groups ORDER BY created_date DESC LIMIT 3;

-- Vérifier assignations élèves
SELECT * FROM learning_group_students ORDER BY created_at DESC LIMIT 10;
```

---

## 📈 APRÈS VALIDATION

Une fois l'intégration validée, tu auras :

✅ **Système complet end-to-end fonctionnel**
- Frontend → Gateway → AI Service Java → Python AI → Base de données

✅ **Architecture microservices hybride**
- Java (Spring Boot) pour orchestration
- Python (Flask) pour Machine Learning

✅ **Prêt pour démo soutenance**
- Tests passés
- Logs propres
- Métriques calculées

---

## 🎯 PROCHAINE ACTION

**Choisis une méthode de test :**

**A) Local (plus simple)**
- Garde Python qui tourne
- Lance Spring Boot
- Teste avec curl/Postman

**B) Docker (plus complet)**
- `docker-compose up -d python-ai-service ai-service`
- Teste communication interne
- Valide en production

---

**📖 Guide complet : Ce fichier (GUIDE_TEST_JAVA_PYTHON.md)**

**🚀 DERNIÈRE ÉTAPE - TU PEUX LE FAIRE !**

