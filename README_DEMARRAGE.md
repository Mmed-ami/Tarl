# 🚀 Guide de Démarrage - Plateforme TARL

## Démarrage Rapide

### 1. Prérequis
- Docker Desktop installé et démarré
- PowerShell 5.0 ou supérieur

### 2. Démarrer la plateforme
```powershell
.\start-plateforme-tarl.ps1
```

### 3. Corriger les comptes utilisateurs (première fois uniquement)
```powershell
cd database
.\apply-fix-user-accounts.ps1
cd ..
```

### 4. Se connecter
Ouvrez http://localhost:3001 dans votre navigateur

**Compte Admin:**
- Email: admin@tarl.ma
- Mot de passe: admin2025!

**Compte Étudiant:**
- Email: test@tarl.com
- Mot de passe: password123

## 📚 Documentation

- **[GUIDE_RESOLUTION_ERREURS_DEMARRAGE.md](GUIDE_RESOLUTION_ERREURS_DEMARRAGE.md)** - Guide complet de résolution des problèmes
- **[RAPPORT_ERREURS_DEMARRAGE.md](RAPPORT_ERREURS_DEMARRAGE.md)** - Analyse technique des erreurs
- **[CORRECTIONS_APPLIQUEES.md](CORRECTIONS_APPLIQUEES.md)** - Résumé des corrections

## ✅ Services Disponibles

| Service | URL | Status |
|---------|-----|--------|
| Frontend | http://localhost:3001 | ✅ |
| API Gateway | http://localhost:8080 | ✅ |
| Health Check | http://localhost:3001/api/health | ✅ |

## ❓ Problèmes Courants

### "Email ou mot de passe incorrect"
Exécutez: `database\apply-fix-user-accounts.ps1`

### "Cannot connect to Docker"
1. Lancez Docker Desktop
2. Attendez qu'il soit complètement démarré
3. Relancez le script

### Plus de solutions
Consultez [GUIDE_RESOLUTION_ERREURS_DEMARRAGE.md](GUIDE_RESOLUTION_ERREURS_DEMARRAGE.md)

## 🔧 Commandes Utiles

```powershell
# Voir l'état des services
docker-compose ps

# Voir les logs
docker-compose logs -f

# Redémarrer
docker-compose restart

# Arrêter
docker-compose down
```


