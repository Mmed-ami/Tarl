# 🐳 Configuration Docker pour Assessment Service

## 📋 Vue d'ensemble

L'application **assessment-service** est configurée pour utiliser **exclusivement** les bases de données qui tournent dans Docker.

### Infrastructure Docker

```
┌─────────────────────────────────────────────────────────┐
│                    DOCKER CONTAINERS                    │
├─────────────────────────────────────────────────────────┤
│                                                         │
│  📦 tarl_postgres                                       │
│     - Port: 0.0.0.0:5433 → 5432 (interne)             │
│     - Database: tarl_assessments                       │
│     - User: postgres                                    │
│     - Password: SecureP@ssw0rd2023                     │
│                                                         │
│  📦 tarl_redis                                          │
│     - Port: 0.0.0.0:6379 → 6379 (interne)             │
│     - Cache pour améliorer les performances            │
│                                                         │
└─────────────────────────────────────────────────────────┘
                            ↑
                            │
                            │ Connexion
                            │
┌─────────────────────────────────────────────────────────┐
│           ASSESSMENT SERVICE (Java Spring Boot)         │
│                    Port: 8082                           │
└─────────────────────────────────────────────────────────┘
```

---

## ⚙️ Configuration actuelle

### Fichiers de configuration

| Fichier | Usage | Port PostgreSQL | Port Redis |
|---------|-------|-----------------|------------|
| `application.properties` | **PAR DÉFAUT** | 5433 (Docker) | 6379 (Docker) |
| `application-local.properties` | Profil local | 5433 (Docker) | 6379 (Docker) |
| `application-docker.properties` | Profil Docker explicite | 5433 (Docker) | 6379 (Docker) |

### Variables d'environnement (optionnelles)

Vous pouvez surcharger avec des variables d'environnement :

```bash
# PostgreSQL
DB_HOST=localhost        # Par défaut: localhost
DB_PORT=5433            # Par défaut: 5433 (Docker)
DB_NAME=tarl_assessments # Par défaut: tarl_assessments
DB_USER=postgres         # Par défaut: postgres
DB_PASSWORD=SecureP@ssw0rd2023  # Par défaut: SecureP@ssw0rd2023

# Redis
REDIS_HOST=localhost     # Par défaut: localhost
REDIS_PORT=6379         # Par défaut: 6379

# Server
SERVER_PORT=8082        # Par défaut: 8082
```

---

## ✅ Vérification de la configuration

### 1. Vérifier que Docker tourne

```bash
# Vérifier PostgreSQL
docker ps --filter "name=tarl_postgres"

# Vérifier Redis
docker ps --filter "name=tarl_redis"
```

**Résultat attendu :**
```
NAMES           STATUS                   PORTS
tarl_postgres   Up X minutes (healthy)   0.0.0.0:5433->5432/tcp
tarl_redis      Up X minutes (healthy)   0.0.0.0:6379->6379/tcp
```

### 2. Tester la connexion PostgreSQL

```bash
# Depuis la machine hôte
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT version();"
```

### 3. Tester la connexion Redis

```bash
# Depuis la machine hôte
docker exec -it tarl_redis redis-cli ping
```

**Résultat attendu :** `PONG`

---

## 🚀 Démarrage du service

### Méthode 1 : Démarrage standard

```bash
cd backend/assessment-service
java -jar target/assessment-service-0.0.1-SNAPSHOT.jar
```

Le service utilisera automatiquement `application.properties` qui pointe vers Docker.

### Méthode 2 : Avec profil explicite

```bash
java -jar target/assessment-service-0.0.1-SNAPSHOT.jar --spring.profiles.active=docker
```

### Méthode 3 : Avec variables d'environnement

```bash
export DB_PORT=5433
export REDIS_HOST=localhost
java -jar target/assessment-service-0.0.1-SNAPSHOT.jar
```

---

## 🔍 Logs de démarrage

Au démarrage, vérifiez dans les logs :

### ✅ Connexion PostgreSQL réussie

```
HikariPool-1 - Starting...
HikariPool-1 - Added connection org.postgresql.jdbc.PgConnection@...
HikariPool-1 - Start completed.
```

### ✅ Connexion Redis réussie

```
Lettuce: RedisClient@... connected
```

### ❌ Erreurs courantes

**Erreur : "Connection refused"**
```
Caused by: java.net.ConnectException: Connection refused: connect
```
→ **Solution :** Docker n'est pas démarré. Lancez `docker-compose up -d`

**Erreur : "database does not exist"**
```
PSQLException: FATAL: database "tarl_assessments" does not exist
```
→ **Solution :** La base n'existe pas. Créez-la avec le script d'initialisation.

---

## 🗄️ Structure de la base de données

### Tables principales

| Table | Description | Colonnes |
|-------|-------------|----------|
| `placement_tests` | Tests disponibles | 8 colonnes |
| `objectives` | Objectifs pédagogiques | 11 colonnes |
| `questions` | Questions des tests | 15 colonnes |
| `test_results` | **Résumé des tests passés** | **37 colonnes** ✅ |
| `student_answer_details` | **Détails de chaque réponse** | **17 colonnes** ✅ |
| `test_sessions` | Sessions de test | 10 colonnes |
| `student_levels` | Niveaux des élèves | 10 colonnes |
| `learning_paths` | Parcours d'apprentissage | 8 colonnes |

### Tables mises à jour récemment

✅ **test_results** : Ajout de 15 nouvelles colonnes pour l'analyse détaillée
✅ **student_answer_details** : Table créée pour stocker chaque réponse

---

## 📊 Test de fonctionnement

### Script de test automatique

```bash
cd backend/assessment-service
powershell -ExecutionPolicy Bypass -File test-submit-simple.ps1
```

### Vérification manuelle

1. **Démarrez le service**
2. **Accédez à l'API** : `http://localhost:8082/actuator/health`
3. **Testez un endpoint** : `http://localhost:8082/api/tests/by-level/CE6/by-subject/maths`

---

## 🔧 Maintenance

### Sauvegarder la base de données

```bash
docker exec tarl_postgres pg_dump -U postgres tarl_assessments > backup.sql
```

### Restaurer la base de données

```bash
docker exec -i tarl_postgres psql -U postgres -d tarl_assessments < backup.sql
```

### Voir les logs Docker

```bash
# PostgreSQL
docker logs tarl_postgres --tail 50

# Redis
docker logs tarl_redis --tail 50
```

---

## 🐛 Dépannage

### Le service ne démarre pas

1. Vérifiez que Docker tourne : `docker ps`
2. Vérifiez les ports : `netstat -an | findstr "5433 6379 8082"`
3. Vérifiez les logs du service

### La connexion à PostgreSQL échoue

```bash
# Test de connexion direct
docker exec -it tarl_postgres psql -U postgres -d tarl_assessments

# Vérifier le port
docker port tarl_postgres
```

### La connexion à Redis échoue

```bash
# Test de connexion
docker exec -it tarl_redis redis-cli ping

# Vérifier le port
docker port tarl_redis
```

---

## 📝 Notes importantes

1. ⚠️ **Port PostgreSQL** : Le service utilise le port **5433** (pas 5432) car c'est le port exposé par Docker
2. ✅ **Configuration par défaut** : Tous les fichiers de configuration pointent vers Docker
3. 🔒 **Sécurité** : Le mot de passe est codé en dur pour le développement. En production, utilisez des variables d'environnement sécurisées
4. 📦 **Isolation** : Chaque service (auth, assessment, etc.) a sa propre base de données dans Docker

---

## 🎯 Checklist de configuration

- [x] Docker est installé et en cours d'exécution
- [x] Conteneur `tarl_postgres` est UP sur le port 5433
- [x] Conteneur `tarl_redis` est UP sur le port 6379
- [x] Base de données `tarl_assessments` existe
- [x] Tables `test_results` et `student_answer_details` existent
- [x] Fichier `application.properties` pointe vers le port 5433
- [x] Service démarre sans erreur de connexion
- [x] Endpoint `/actuator/health` retourne `{"status":"UP"}`

---

## 📞 Besoin d'aide ?

Si vous rencontrez des problèmes :

1. Vérifiez les logs : `docker logs tarl_postgres`
2. Testez la connexion : `docker exec -it tarl_postgres psql -U postgres`
3. Relancez Docker : `docker-compose restart`
4. Consultez la documentation : `GUIDE_VERIFICATION_TESTS.md`

