# 🚀 Démarrage Rapide - Plateforme TARL

**Date :** 8 octobre 2025

---

## ⚡ Démarrage en 3 Étapes

### 1️⃣ Démarrer Docker Desktop
Assurez-vous que Docker Desktop est en cours d'exécution sur votre ordinateur.

### 2️⃣ Lancer la plateforme
**Double-cliquez sur :** `demarrer-plateforme.bat`

**OU en ligne de commande :**
```powershell
.\demarrer-plateforme.ps1
```

### 3️⃣ Ouvrir dans le navigateur
Attendez 30 secondes, puis ouvrez : **http://localhost:3001**

---

## 👤 Identifiants de Connexion

### Étudiant : Hakimi Othmane
- **Email :** `hakimi.othmane1-eleve@tarl.ma`
- **Mot de passe :** `hakimi2025!`

### Format des mots de passe pour tous les étudiants
**Règle :** `nomdefamille2025!`

**Exemples :**
- Alami → `alami2025!`
- Bennani → `bennani2025!`
- El Jaouhari → `eljaouhari2025!`

---

## 🌐 URLs Importantes

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:3001 | Interface utilisateur |
| **API Gateway** | http://localhost:8080 | Gateway central |
| **Health Check** | http://localhost:3001/api/health | Vérification de santé |

---

## 🔧 Commandes Utiles

### Démarrer la plateforme
```powershell
docker-compose up -d
```

### Arrêter la plateforme
```powershell
docker-compose down
```

### Voir l'état des services
```powershell
docker ps
```

### Voir les logs d'un service
```powershell
docker logs tarl_frontend
docker logs tarl_gateway_service
docker logs tarl_user_service
```

### Redémarrer un service spécifique
```powershell
docker-compose restart tarl_frontend
```

### Reconstruire et redémarrer
```powershell
docker-compose down
docker-compose up -d --build
```

---

## 🆘 Résolution de Problèmes

### ❌ Erreur "Failed to fetch"

**Solution 1 : Vider le cache du navigateur**
1. Appuyez sur `Ctrl + Shift + Delete`
2. Sélectionnez "Images et fichiers en cache"
3. Cliquez sur "Effacer les données"
4. Rechargez la page avec `Ctrl + Shift + R`

**Solution 2 : Redémarrer les services**
```powershell
docker-compose down
docker-compose up -d
```

**Solution 3 : Vérifier que les services sont démarrés**
```powershell
docker ps
```
Vous devriez voir 8 conteneurs en cours d'exécution.

### ❌ Docker n'est pas disponible

**Assurez-vous que :**
1. Docker Desktop est installé
2. Docker Desktop est en cours d'exécution
3. Vous avez les droits administrateur si nécessaire

### ❌ Port déjà utilisé

**Identifier le processus qui utilise le port :**
```powershell
netstat -ano | findstr :3001
netstat -ano | findstr :8080
```

**Arrêter le processus :**
```powershell
taskkill /PID <PID> /F
```

---

## 📊 Services de la Plateforme

| Service | Port | Description |
|---------|------|-------------|
| Frontend | 3001 | Interface React |
| Gateway | 8080 | API Gateway |
| User Service | 8081 | Authentification et utilisateurs |
| Assessment Service | 8082 | Tests et évaluations |
| AI Service | 8083 | Intelligence artificielle |
| Content Service | 8084 | Gestion du contenu |
| Analytics Service | 8085 | Analyses et statistiques |
| PostgreSQL | 5433 | Base de données |

---

## 🔄 Après Extinction du PC

1. **Démarrer Docker Desktop**
2. **Lancer la plateforme :**
   ```powershell
   .\demarrer-plateforme.ps1
   ```
   ou double-cliquez sur `demarrer-plateforme.bat`

3. **Attendre 30 secondes**
4. **Ouvrir http://localhost:3001**

Les configurations sont **persistantes** - pas besoin de reconfigurer !

---

## 📁 Fichiers Importants

| Fichier | Description |
|---------|-------------|
| `demarrer-plateforme.bat` | **Double-cliquez** pour démarrer |
| `demarrer-plateforme.ps1` | Script PowerShell de démarrage |
| `docker-compose.yml` | Configuration des services |
| `SOLUTION_FAILED_TO_FETCH_FINAL.md` | Documentation technique détaillée |
| `DEMARRAGE_RAPIDE.md` | Ce fichier |

---

## 💡 Conseils

1. **Attendez toujours 30 secondes** après le démarrage pour que tous les services soient prêts
2. **Videz le cache du navigateur** si vous aviez ouvert la page avant les corrections
3. **Utilisez Chrome ou Firefox** pour de meilleures performances
4. **Gardez Docker Desktop ouvert** tant que vous utilisez la plateforme

---

## 📞 Support

En cas de problème persistant :
1. Consultez `SOLUTION_FAILED_TO_FETCH_FINAL.md`
2. Vérifiez les logs : `docker logs tarl_frontend`
3. Ouvrez la console du navigateur (`F12`) pour voir les erreurs JavaScript

---

## ✅ Checklist de Vérification

Avant de contacter le support, vérifiez :

- [ ] Docker Desktop est démarré
- [ ] 8 conteneurs sont en cours d'exécution (`docker ps`)
- [ ] Le cache du navigateur est vidé
- [ ] Vous utilisez l'URL correcte : http://localhost:3001
- [ ] Vous avez attendu 30 secondes après le démarrage
- [ ] Les ports 3001 et 8080 ne sont pas utilisés par d'autres applications

---

**🎓 Bonne utilisation de la Plateforme TARL !**

*Pour plus de détails techniques, consultez `SOLUTION_FAILED_TO_FETCH_FINAL.md`*

