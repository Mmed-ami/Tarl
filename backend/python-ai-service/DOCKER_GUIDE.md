# 🐳 GUIDE DOCKER - SERVICE PYTHON AI

## ✅ Configuration Docker ajoutée !

Le service Python AI a été **intégré à docker-compose.yml** avec succès.

---

## 🏗️ CE QUI A ÉTÉ CONFIGURÉ

### 1. Service Python AI ajouté à docker-compose.yml

```yaml
python-ai-service:
  build:
    context: ./backend/python-ai-service
    dockerfile: Dockerfile
  container_name: tarl_python_ai
  ports:
    - "8000:8000"
  environment:
    - FLASK_ENV=production
    - LOG_LEVEL=INFO
    - DEFAULT_N_CLUSTERS=3
  volumes:
    - ./backend/python-ai-service/models:/app/models
  networks:
    - tarl_network
  healthcheck:
    test: ["CMD", "curl", "-f", "http://localhost:8000/health"]
    interval: 30s
    timeout: 10s
    retries: 3
  restart: unless-stopped
```

### 2. AI Service Java mis à jour

**Ajout dans ai-service :**
- Variable d'environnement : `PYTHON_AI_SERVICE_URL=http://python-ai-service:8000`
- Dépendance : `depends_on: python-ai-service`

### 3. Configuration application.properties

**Ajouté dans** `backend/ai-service/src/main/resources/application.properties` :
```properties
python.ai.service.url=${PYTHON_AI_SERVICE_URL:http://localhost:8000}
python.ai.service.timeout=30000
```

---

## 🚀 COMMANDES DOCKER

### Build du service Python uniquement

```bash
docker-compose build python-ai-service
```

### Lancer le service Python uniquement

```bash
docker-compose up python-ai-service
```

### Lancer tous les services

```bash
docker-compose up -d
```

### Vérifier les logs du service Python

```bash
docker logs tarl_python_ai
```

### Tester le health check

```bash
curl http://localhost:8000/health
```

### Tester l'endpoint K-Means

```bash
curl -X POST http://localhost:8000/api/ml/cluster/kmeans \
  -H "Content-Type: application/json" \
  -d '{
    "features": [[80, 10, 20, 15, 25, 10, 45, 2, 0, 0, 0.5, 1]],
    "n_clusters": 1
  }'
```

---

## 🔄 WORKFLOW COMPLET

### Architecture Docker

```
┌─────────────────────────────────────────────────────┐
│  Docker Network : tarl_network                       │
│                                                      │
│  ┌──────────────┐     ┌──────────────┐             │
│  │  Gateway     │────▶│  AI Service  │             │
│  │  :8080       │     │  :8083       │             │
│  └──────────────┘     └──────┬───────┘             │
│                              │ HTTP REST            │
│                              ↓                      │
│                       ┌──────────────┐             │
│                       │ Python AI    │  🆕         │
│                       │ :8000        │             │
│                       └──────────────┘             │
│                                                     │
│  ┌──────────────┐     ┌──────────────┐            │
│  │  PostgreSQL  │     │  Redis       │            │
│  │  :5433       │     │  :6379       │            │
│  └──────────────┘     └──────────────┘            │
└─────────────────────────────────────────────────────┘
```

### Flux de communication

```
1. Frontend appelle Gateway
2. Gateway route vers AI Service (Java)
3. AI Service appelle Python AI Service
4. Python AI fait le clustering
5. Python AI retourne résultats
6. AI Service sauvegarde en PostgreSQL
7. Frontend affiche les parcours
```

---

## 🧪 TESTS DOCKER

### Test 1 : Build de l'image

```bash
cd D:\STIDRAK\Plateforme_Tarl
docker-compose build python-ai-service
```

**Résultat attendu :**
```
Building python-ai-service
[+] Building 45.2s (12/12) FINISHED
 => [internal] load build context
 => [1/6] FROM python:3.10-slim
 => [2/6] RUN apt-get update && apt-get install -y build-essential curl
 => [3/6] COPY requirements.txt .
 => [4/6] RUN pip install --no-cache-dir -r requirements.txt
 => [5/6] COPY . .
 => [6/6] RUN mkdir -p models/saved_models logs
 => exporting to image
 => => naming to docker.io/library/plateforme_tarl-python-ai-service
Successfully tagged plateforme_tarl-python-ai-service:latest
```

### Test 2 : Lancer le service

```bash
docker-compose up python-ai-service
```

**Résultat attendu :**
```
tarl_python_ai | [2024-10-20 02:30:00] INFO - ================================================================================
tarl_python_ai | [2024-10-20 02:30:00] INFO - 🚀 DÉMARRAGE DU SERVICE TARL AI CLUSTERING
tarl_python_ai | [2024-10-20 02:30:00] INFO - ================================================================================
tarl_python_ai | [2024-10-20 02:30:00] INFO - Starting gunicorn 21.2.0
tarl_python_ai | [2024-10-20 02:30:00] INFO - Listening at: http://0.0.0.0:8000 (1)
tarl_python_ai | [2024-10-20 02:30:00] INFO - Using worker: sync
tarl_python_ai | [2024-10-20 02:30:00] INFO - Booting worker with pid: 7
```

### Test 3 : Health check

```bash
docker exec tarl_python_ai curl http://localhost:8000/health
```

**OU**

```bash
curl http://localhost:8000/health
```

**Résultat attendu :**
```json
{
  "status": "healthy",
  "service": "TARL AI Clustering Service",
  "version": "1.0.0"
}
```

### Test 4 : Tester depuis AI Service Java

```bash
# Lancer tous les services
docker-compose up -d

# Vérifier que ai-service peut appeler python-ai-service
docker exec tarl_ai_service curl http://python-ai-service:8000/health
```

---

## 🔧 CONFIGURATION AVANCÉE

### Variables d'environnement disponibles

| Variable | Défaut | Description |
|----------|--------|-------------|
| `FLASK_ENV` | production | Mode Flask |
| `LOG_LEVEL` | INFO | Niveau de logs |
| `DEFAULT_N_CLUSTERS` | 3 | Nombre de parcours TARL |

### Modifier le nombre de workers gunicorn

Dans `Dockerfile`, ligne finale :
```dockerfile
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "--workers", "4", "--timeout", "120", "app:app"]
```

Changer `--workers 4` selon tes besoins (recommandé : 2-4)

---

## 🐛 DÉPANNAGE DOCKER

### Erreur : "Cannot connect to the Docker daemon"

**Solution :**
```bash
# Windows : Démarrer Docker Desktop
```

### Erreur : Build échoue sur "pip install"

**Solution :**
```bash
# Nettoyer le cache Docker
docker-compose build python-ai-service --no-cache
```

### Erreur : Port 8000 déjà utilisé

**Solution :**
```bash
# Modifier dans docker-compose.yml
ports:
  - "8001:8000"  # Utiliser 8001 externe → 8000 interne
```

### Service ne démarre pas

**Voir les logs :**
```bash
docker logs tarl_python_ai --tail 100
```

---

## 📊 TESTS DE VALIDATION

### Checklist Docker

- [ ] Build réussit sans erreur
- [ ] Service démarre (voir logs)
- [ ] Health check répond
- [ ] Endpoint /kmeans fonctionne
- [ ] AI Service Java peut appeler Python

---

## ⏭️ PROCHAINES ÉTAPES

### Après validation Docker :

1. **Tester l'intégration complète**
   ```bash
   docker-compose up -d
   # Vérifier tous les services
   docker ps
   ```

2. **Tester depuis Spring Boot**
   - Créer un test avec données élèves
   - Vérifier que Java appelle Python
   - Valider les résultats de clustering

3. **Implémenter DBSCAN** (optionnel)
   - Créer `services/dbscan_service.py`
   - Ajouter endpoint `/api/ml/cluster/dbscan`
   - Validation croisée K-Means vs DBSCAN

---

## 🎯 RÉSUMÉ

**Configuration Docker :**
- ✅ Service Python AI ajouté à docker-compose.yml
- ✅ AI Service Java configuré pour appeler Python
- ✅ Health check configuré
- ✅ Volumes pour modèles sauvegardés
- ✅ Réseau partagé (tarl_network)

**Prochaine action :**
```bash
docker-compose build python-ai-service
docker-compose up python-ai-service
```

---

**Questions ?** Consulte ce guide ou `README.md`

