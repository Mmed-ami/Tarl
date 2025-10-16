# Guide de Résolution des Erreurs de Démarrage - Plateforme TARL

## 🚀 Démarrage Correct

### Étape 1: Vérifier Docker Desktop
```powershell
# Vérifier que Docker est installé et en cours d'exécution
docker --version
docker ps
```

Si Docker ne répond pas:
1. Ouvrez le menu Démarrer de Windows
2. Lancez "Docker Desktop"
3. Attendez que l'icône Docker soit stable dans la barre des tâches
4. Relancez les commandes ci-dessus

### Étape 2: Démarrer la plateforme
```powershell
.\start-plateforme-tarl.ps1
```

Le script va:
- ✅ Vérifier Docker
- ✅ Arrêter les anciens conteneurs
- ✅ Nettoyer les images
- ✅ Démarrer tous les services
- ✅ Attendre que tout soit prêt
- ✅ Afficher les URLs et comptes de test

### Étape 3: Accéder à l'application
Ouvrez votre navigateur sur: **http://localhost:3001**

## ❌ Problèmes Courants et Solutions

### Problème 1: "Email ou mot de passe incorrect"

**Cause:** Le compte de test n'existe pas dans la base de données.

**Solution:**
```powershell
cd database
.\apply-fix-user-accounts.ps1
```

Ce script va:
- Déverrouiller le compte admin
- Créer le compte étudiant de test

**Comptes disponibles après correction:**
- **Admin:** admin@tarl.ma / admin2025!
- **Étudiant:** test@tarl.com / password123

### Problème 2: "Cannot connect to Docker daemon"

**Cause:** Docker Desktop n'est pas démarré.

**Solution:**
1. Ouvrez Docker Desktop depuis le menu Démarrer
2. Attendez qu'il soit complètement démarré (icône stable)
3. Relancez le script de démarrage

### Problème 3: Port déjà utilisé (ex: "port 8080 already allocated")

**Cause:** Un autre service utilise le port.

**Solution:**
```powershell
# Arrêter tous les conteneurs TARL
docker-compose down

# Vérifier les processus utilisant le port (exemple pour le port 8080)
netstat -ano | findstr :8080

# Arrêter le processus (remplacer PID par le numéro de processus)
taskkill /PID <PID> /F

# Redémarrer
.\start-plateforme-tarl.ps1
```

### Problème 4: Service en redémarrage constant

**Cause:** Erreur dans la configuration ou problème de base de données.

**Solution:**
```powershell
# Voir les logs du service problématique
docker-compose logs <nom-service>

# Exemples:
docker-compose logs user-service
docker-compose logs gateway-service
docker-compose logs assessment-service
```

### Problème 5: Base de données vide ou manquante

**Cause:** Le script d'initialisation n'a pas été exécuté.

**Solution:**
```powershell
# Arrêter et supprimer tout (⚠️ ATTENTION: supprime les données!)
docker-compose down -v

# Redémarrer (va recréer et initialiser les bases de données)
.\start-plateforme-tarl.ps1
```

### Problème 6: "Failed to fetch" dans le navigateur

**Cause:** Le backend n'est pas encore prêt ou le proxy ne fonctionne pas.

**Solutions:**
1. Attendez 30 secondes et rafraîchissez (F5)
2. Vérifiez que le gateway répond:
   ```powershell
   curl http://localhost:8080/api/health
   ```
3. Vérifiez que le proxy fonctionne:
   ```powershell
   curl http://localhost:3001/api/health
   ```

### Problème 7: Compte admin verrouillé

**Cause:** Trop de tentatives de connexion échouées.

**Solution:**
```powershell
cd database
.\apply-fix-user-accounts.ps1
```

## 🔍 Commandes de Diagnostic

### Vérifier l'état des services
```powershell
docker-compose ps
```

### Voir les logs d'un service
```powershell
docker-compose logs -f <nom-service>
# -f pour suivre en temps réel
```

### Vérifier la base de données
```powershell
# Se connecter à PostgreSQL
docker exec -it tarl_postgres psql -U postgres -d tarl_users

# Lister les utilisateurs
SELECT id, email, role, is_active FROM users;

# Quitter
\q
```

### Redémarrer un service spécifique
```powershell
docker-compose restart <nom-service>
```

### Nettoyer complètement (⚠️ supprime les données)
```powershell
docker-compose down -v
docker system prune -a --volumes
```

## 📊 Ports Utilisés

| Service | Port | URL |
|---------|------|-----|
| Frontend | 3001 | http://localhost:3001 |
| Gateway | 8080 | http://localhost:8080 |
| Auth Service | 8081 | http://localhost:8081 |
| Assessment Service | 8082 | http://localhost:8082 |
| AI Service | 8083 | http://localhost:8083 |
| Content Service | 8084 | http://localhost:8084 |
| Analytics Service | 8085 | http://localhost:8085 |
| PostgreSQL | 5433 | localhost:5433 |
| Redis | 6379 | localhost:6379 |

## 🆘 Support

Si le problème persiste:
1. Consultez `RAPPORT_ERREURS_DEMARRAGE.md`
2. Vérifiez les logs: `docker-compose logs`
3. Vérifiez les fichiers de configuration dans `backend/*/src/main/resources/`
4. Assurez-vous que tous les Dockerfiles sont présents dans les sous-dossiers des services

## ✅ Checklist de Vérification

Avant de signaler un problème, vérifiez:

- [ ] Docker Desktop est installé et démarré
- [ ] Aucun autre service n'utilise les ports (3001, 8080, 8081-8085, 5433, 6379)
- [ ] Les bases de données sont créées: `docker exec tarl_postgres psql -U postgres -c "\l"`
- [ ] Les comptes utilisateurs existent: Exécutez `database/apply-fix-user-accounts.ps1`
- [ ] Le frontend est accessible: http://localhost:3001/health
- [ ] Le gateway répond: http://localhost:8080/api/health
- [ ] Le proxy fonctionne: http://localhost:3001/api/health


