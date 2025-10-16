# 🚀 Redémarrage Rapide Après Migration des Mots de Passe

## 📋 Situation Actuelle

✅ **Complété :**
- Backend recompilé avec `PlainTextPasswordEncoder`
- 613 étudiants migrés au format `nom2025!`
- Email de Jamila corrigé : `eljaouhari-jamila.student@tarl.ma`
- Mot de passe : `eljaouhari2025!`

⚠️ **À Faire :**
- Redémarrer les services Docker pour activer les changements

---

## 🔄 Étapes de Redémarrage

### Étape 1 : Démarrer Docker Desktop

1. **Ouvrir Docker Desktop** depuis le menu Démarrer de Windows
2. **Attendre** que Docker soit complètement démarré (icône Docker dans la barre des tâches)
3. Vérifier que l'icône Docker affiche "Docker Desktop is running"

### Étape 2 : Redémarrer la Plateforme TARL

Une fois Docker Desktop démarré, exécutez l'une des méthodes suivantes :

#### Option A : Script PowerShell (Recommandé)

```powershell
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl"
.\start-plateforme-tarl.ps1
```

#### Option B : Manuellement avec Docker Compose

```powershell
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl"

# Arrêter les conteneurs existants
docker-compose down

# Reconstruire et redémarrer tous les services
docker-compose up -d --build
```

#### Option C : Script Batch

```cmd
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl"
start-plateforme-tarl.bat
```

---

## ⏱️ Temps d'Attente

- **Docker Desktop** : 30-60 secondes
- **Services Backend** : 60-90 secondes
- **Frontend** : 30-45 secondes

**Total estimé** : 2-3 minutes

---

## ✅ Vérification

### 1. Vérifier que les services sont démarrés

```powershell
# Vérifier les conteneurs Docker
docker ps

# Vous devriez voir :
# - tarl_postgres (PostgreSQL)
# - tarl-gateway (API Gateway)
# - tarl-auth-service (Auth Service)
# - tarl-frontend (React Frontend)
```

### 2. Tester l'API Backend

```powershell
curl http://localhost:8080/api/health
```

**Réponse attendue :**
```json
{
  "status": "OK",
  "message": "TARL Auth Service is running"
}
```

### 3. Ouvrir le Frontend

**URL :** http://localhost:3001

Vous devriez voir la page de connexion de la plateforme TARL.

---

## 🧪 Test avec Jamila

### Connexion

1. **Ouvrir** : http://localhost:3001
2. **Email** : `eljaouhari-jamila.student@tarl.ma`
3. **Mot de passe** : `eljaouhari2025!`
4. **Cliquer** : Se connecter

✅ **La connexion devrait fonctionner !**

### Passer le Test

1. Sélectionner un test (ex: Maths CE6)
2. **Compléter toutes les questions**
3. **Cliquer sur "Terminer le test"** à la fin
4. Vérifier que le résultat s'affiche

### Vérifier l'Enregistrement

Après que Jamila ait terminé le test, vérifiez que ses réponses sont enregistrées :

```powershell
$env:PGPASSWORD = "SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_assessments -c "SELECT COUNT(*) as nb_reponses FROM student_responses WHERE student_id = 627;"
```

**Résultat attendu :** Un nombre > 0

---

## 🔧 Dépannage

### Problème 1 : Docker Desktop ne démarre pas

**Solution :**
1. Redémarrer l'ordinateur
2. Réinstaller Docker Desktop si nécessaire

### Problème 2 : Les services ne démarrent pas

**Solution :**
```powershell
# Nettoyer complètement
docker-compose down --volumes --remove-orphans

# Redémarrer
docker-compose up -d --build
```

### Problème 3 : Le port 8080 est déjà utilisé

**Solution :**
```powershell
# Trouver le processus qui utilise le port
netstat -ano | findstr ":8080"

# Arrêter le processus (remplacer PID par le numéro trouvé)
Stop-Process -Id PID -Force
```

### Problème 4 : Erreur "Email ou mot de passe incorrect" persiste

**Vérifications :**

1. **Vérifier le mot de passe dans la base de données :**
```powershell
$env:PGPASSWORD = "SecureP@ssw0rd2023"
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT email, password FROM users WHERE email = 'eljaouhari-jamila.student@tarl.ma';"
```

**Résultat attendu :** Le mot de passe doit être `eljaouhari2025!` (texte clair, pas de hash BCrypt)

2. **Vérifier que le backend utilise PlainTextPasswordEncoder :**
   - Consulter les logs du conteneur auth-service
   - Chercher "PlainTextPasswordEncoder" dans les logs

---

## 📊 Checklist Complète

- [ ] Docker Desktop est démarré
- [ ] Services Docker sont en cours d'exécution (`docker ps`)
- [ ] API Backend répond sur http://localhost:8080/api/health
- [ ] Frontend est accessible sur http://localhost:3001
- [ ] Connexion de Jamila fonctionne (`eljaouhari-jamila.student@tarl.ma` / `eljaouhari2025!`)
- [ ] Jamila peut passer un test
- [ ] Les réponses de Jamila sont enregistrées dans la base de données

---

## 📞 Autres Étudiants à Tester

Une fois que Jamila fonctionne, testez avec d'autres étudiants :

| Nom | Email | Mot de Passe |
|-----|-------|--------------|
| Ikram Argaz | argaz-ikram.student@tarl.ma | `argaz2025!` |
| Ghani Elbouhali | elbouhali-ghani.student@tarl.ma | `elbouhali2025!` |
| Fatima Zahra | zahra-fatima.student@tarl.ma | `zahra2025!` |
| Fatima Alami | alami-fatima.student@tarl.ma | `alami2025!` |

Tous les 613 étudiants suivent le même format : **`nom2025!`**

---

## 🎯 Résumé

1. ✅ **Démarrer Docker Desktop**
2. ✅ **Exécuter** `.\start-plateforme-tarl.ps1`
3. ✅ **Attendre** 2-3 minutes
4. ✅ **Tester** la connexion de Jamila
5. ✅ **Vérifier** l'enregistrement des réponses

---

**Date :** 1er octobre 2025  
**Statut :** ⏳ En attente du redémarrage de Docker Desktop

