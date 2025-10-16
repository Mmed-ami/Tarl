# 🚨 Dépannage Rapide - Tests

## Problème : "Erreur lors du chargement des tests"

Si vous voyez cette erreur dans l'interface d'administration, suivez ces étapes dans l'ordre :

### 🔍 **Étape 1 : Diagnostic Automatique**

Exécutez le script de diagnostic :
```powershell
.\diagnostic-placement-tests.ps1
```

Ce script vérifiera :
- ✅ PostgreSQL est installé et accessible
- ✅ Connexion à la base de données
- ✅ Tables existent
- ✅ Données sont présentes
- ✅ Services backend/frontend sont accessibles

### 🔧 **Étape 2 : Solutions selon le diagnostic**

#### **Si PostgreSQL n'est pas accessible :**
```bash
# Installer PostgreSQL ou l'ajouter au PATH
# Vérifier que le service PostgreSQL est démarré
```

#### **Si la base de données n'existe pas :**
```sql
-- Créer la base de données
CREATE DATABASE tarl_assessments;
```

#### **Si les tables n'existent pas :**
```powershell
# Exécuter le script de création des tables
psql -h localhost -U postgres -d tarl_assessments -f database/placement-tests-schema.sql
```

#### **Si les données sont manquantes :**
```powershell
# Exécuter le script d'initialisation complet
.\init-placement-tests.ps1
```

#### **Si le backend n'est pas accessible :**
```bash
# Démarrer le backend
cd backend/assessment-service
mvn spring-boot:run
```

#### **Si le frontend n'est pas accessible :**
```bash
# Démarrer le frontend
cd frontend
npm start
```

### 🧪 **Étape 3 : Test de l'API**

Exécutez le script de test de l'API :
```powershell
.\test-backend-api.ps1
```

Ce script testera tous les endpoints de l'API.

### 🔄 **Étape 4 : Vérification des Services**

#### **Backend (Port 8080) :**
```bash
# Vérifier que le backend répond
curl http://localhost:8080/api/placement-tests/subject/maths
```

#### **Frontend (Port 3001) :**
```bash
# Vérifier que le frontend répond
curl http://localhost:3001
```

### 📊 **Étape 5 : Vérification des Données**

Connectez-vous à la base de données et vérifiez :
```sql
-- Vérifier les tests
SELECT COUNT(*) FROM placement_tests WHERE subject = 'maths';

-- Vérifier les objectifs
SELECT COUNT(*) FROM placement_test_objectives;

-- Vérifier les questions
SELECT COUNT(*) FROM placement_test_questions;
```

### 🎯 **Solutions Rapides**

#### **Solution 1 : Réinitialisation Complète**
```powershell
# 1. Arrêter tous les services
# 2. Supprimer et recréer la base de données
DROP DATABASE tarl_assessments;
CREATE DATABASE tarl_assessments;

# 3. Exécuter l'initialisation
.\init-placement-tests.ps1

# 4. Redémarrer les services
cd backend/assessment-service && mvn spring-boot:run
cd frontend && npm start
```

#### **Solution 2 : Vérification des Ports**
```bash
# Vérifier que les ports sont libres
netstat -an | findstr :8080  # Backend
netstat -an | findstr :3001  # Frontend
netstat -an | findstr :5432  # PostgreSQL
```

#### **Solution 3 : Logs de Debug**
```bash
# Backend logs
tail -f backend/assessment-service/logs/application.log

# Frontend logs (Console du navigateur)
F12 > Console
```

### 🚀 **Configuration Rapide**

#### **Variables d'environnement :**
```bash
# Base de données
DB_HOST=localhost
DB_PORT=5432
DB_NAME=tarl_assessments
DB_USER=postgres
DB_PASSWORD=password

# Services
BACKEND_URL=http://localhost:8080
FRONTEND_URL=http://localhost:3001
```

#### **URLs de test :**
- Interface Admin supprimée
- **API Backend** : http://localhost:8080/api/placement-tests/subject/maths
- **Health Check** : http://localhost:8080/actuator/health

### 📞 **En Cas de Problème Persistant**

1. **Vérifiez les logs** :
   - Backend : `backend/assessment-service/logs/`
   - Frontend : Console du navigateur (F12)

2. **Vérifiez la configuration** :
   - `frontend/src/config/api.js`
   - `backend/assessment-service/src/main/resources/application.properties`

3. **Testez manuellement** :
   ```bash
   # Test direct de l'API
   curl -X GET "http://localhost:8080/api/placement-tests/subject/maths" \
        -H "Accept: application/json"
   ```

4. **Redémarrez tout** :
   ```bash
   # Arrêter tous les services
   # Redémarrer PostgreSQL
   # Redémarrer le backend
   # Redémarrer le frontend
   ```

---

## ✅ **Vérification Finale**

Une fois tout configuré, vous devriez voir :

1. Interface Admin supprimée
   - 5 tests de mathématiques affichés
   - Statistiques correctes
   - Pas d'erreur

2. **API Backend** : http://localhost:8080/api/placement-tests/subject/maths
   - Retourne un JSON avec 5 tests
   - Pas d'erreur 404 ou 500

3. **Base de données** :
   - 5 tests dans `placement_tests`
   - 19 objectifs dans `placement_test_objectives`
   - 50+ questions dans `placement_test_questions`

---

**🎯 Si tout fonctionne, vous devriez voir l'interface d'administration avec les tests de positionnement !**
