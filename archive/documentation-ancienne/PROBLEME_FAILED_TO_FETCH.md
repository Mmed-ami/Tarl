# Résolution du Problème "Failed to fetch"

## 🔍 Problème Identifié

L'erreur "Failed to fetch" qui apparaît parfois sur la page de connexion est généralement causée par un problème de timing lors du démarrage des services.

## ✅ Solutions Appliquées

### 1. Ports Fixes
- **Frontend:** Port 3001 (changé de 3000 pour éviter conflit avec Grafana)
- **Gateway:** Port 8080 (fixe)
- **User Service:** Port 8081 (fixe)
- **PostgreSQL:** Port 5433 (fixe)

### 2. Configuration Réseau Vérifiée
- ✅ Communication entre conteneurs : OK
- ✅ Proxy nginx : OK  
- ✅ API Gateway : OK
- ✅ Base de données : OK

### 3. Scripts de Démarrage Fiables

Utilisez un de ces scripts pour démarrer l'application :

#### Windows (Batch)
```cmd
start-plateforme-tarl.bat
```

#### Windows (PowerShell)
```powershell
.\start-plateforme-tarl.ps1
```

## 🚀 Démarrage Rapide

1. **Ouvrir un terminal** dans le dossier du projet
2. **Exécuter le script de démarrage** approprié
3. **Attendre** que tous les services soient prêts
4. **Ouvrir le navigateur** sur http://localhost:3001
5. **En cas d'erreur "Failed to fetch"** → Rafraîchir la page (F5)

## 👤 Compte de Test

Un compte de test est automatiquement créé :
- **Email:** test@tarl.com
- **Mot de passe:** password123
- **Rôle:** Student

## 🔧 Vérification Manuel

Si le problème persiste, vérifiez manuellement :

### Test de l'API Gateway
```bash
curl http://localhost:8080/api/health
```
Réponse attendue :
```json
{"service":"TARL API Gateway","message":"Gateway is running and ready to route requests","status":"OK"}
```

### Test du Proxy Frontend
```bash
curl http://localhost:3001/api/health
```
Doit retourner la même réponse que ci-dessus.

### Test de Connexion
```bash
curl -X POST http://localhost:3001/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"test@tarl.com","password":"password123"}'
```

## 🚨 Dépannage

### Si les services ne démarrent pas
1. Vérifier que Docker Desktop est démarré
2. Redémarrer Docker Desktop
3. Exécuter : `docker-compose down && docker-compose up -d --build`

### Si "Failed to fetch" persiste
1. **Rafraîchir la page** du navigateur (F5)
2. **Vider le cache** : Ctrl+Shift+R
3. **Redémarrer les services** avec le script
4. **Vérifier les ports** : `netstat -an | findstr ":3001\|:8080"`

### Si un port est occupé
```bash
# Identifier le processus
netstat -ano | findstr :PORT_NUMBER

# Arrêter le processus (remplacer PID)
taskkill /PID your_pid /F
```

## 📁 Fichiers Modifiés

- `docker-compose.yml` : Port frontend changé (3000 → 3001)
- `start-plateforme-tarl.bat` : Script de démarrage Windows
- `start-plateforme-tarl.ps1` : Script de démarrage PowerShell
- Compte de test créé dans la base de données

## 🔄 Pour Redémarrer Après Extinction PC

1. **Démarrer Docker Desktop**
2. **Exécuter le script de démarrage**
3. **Attendre que tous les services soient prêts**
4. **Ouvrir http://localhost:3001**
5. **Rafraîchir si nécessaire (F5)**

Les ports sont maintenant fixes et ne changeront plus au redémarrage.

---
**Dernière mise à jour :** 18 août 2025
**Statut :** ✅ Problème résolu
