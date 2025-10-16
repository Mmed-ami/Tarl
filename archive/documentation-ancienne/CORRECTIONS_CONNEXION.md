# Corrections des Problèmes de Connexion - Plateforme TARL

## Problèmes Identifiés

### 1. Configuration Proxy Frontend
**Problème** : Le fichier `frontend/vite.config.js` utilisait `localhost:8080` au lieu de `gateway-service:8080` pour le proxy en mode Docker.

**Solution** : 
- Modification de la configuration pour utiliser `process.env.VITE_API_URL || 'http://gateway-service:8080'`
- Ajout d'une règle de réécriture pour s'assurer que les chemins API sont correctement routés

### 2. Script de Démarrage
**Problème** : Le script original avait des timeouts trop courts et ne gérait pas bien les erreurs de démarrage.

**Solution** :
- Augmentation du timeout à 120 secondes
- Ajout de tentatives multiples avec compteurs
- Meilleure gestion des erreurs et des états des services
- Nettoyage complet des ressources avant redémarrage

### 3. Configuration Nginx
**Problème** : La configuration nginx était correcte mais pouvait avoir des problèmes de timing.

**Solution** :
- La configuration nginx reste inchangée car elle était correcte
- Ajout de timeouts plus longs dans le script de démarrage

## Fichiers Créés/Modifiés

### 1. `start-plateforme-tarl-fixed.ps1` (NOUVEAU)
Script de démarrage amélioré avec :
- Vérification de Docker Compose
- Nettoyage complet des ressources
- Timeouts plus longs (120 secondes)
- Tentatives multiples pour chaque service
- Meilleure gestion des erreurs
- Commandes de diagnostic intégrées

### 2. `diagnostic-connexion.ps1` (NOUVEAU)
Script de diagnostic complet qui :
- Vérifie l'état des conteneurs
- Teste la connectivité réseau
- Affiche les logs des services
- Vérifie la configuration réseau Docker
- Teste la connectivité interne entre conteneurs
- Fournit des recommandations de résolution

### 3. `test-demarrage-rapide.ps1` (NOUVEAU)
Script de test rapide pour :
- Arrêt et redémarrage rapide
- Tests de connectivité basiques
- Vérification rapide du fonctionnement

### 4. `frontend/vite.config.js` (MODIFIÉ)
Correction de la configuration proxy :
```javascript
proxy: {
  '/api': {
    target: process.env.VITE_API_URL || 'http://gateway-service:8080',
    changeOrigin: true,
    secure: false,
    rewrite: (path) => path.replace(/^\/api/, '/api')
  }
}
```

## Instructions d'Utilisation

### 1. Démarrage Normal
```powershell
.\start-plateforme-tarl-fixed.ps1
```

### 2. Test Rapide
```powershell
.\test-demarrage-rapide.ps1
```

### 3. Diagnostic en Cas de Problème
```powershell
.\diagnostic-connexion.ps1
```

## Résolution des Problèmes Courants

### "Failed to fetch" dans le navigateur
1. Attendez 30 secondes supplémentaires après le démarrage
2. Rafraîchissez la page (F5)
3. Vérifiez que Docker Desktop est bien démarré
4. Utilisez le script de diagnostic

### Gateway non accessible
1. Vérifiez les logs : `docker logs tarl_gateway_service`
2. Redémarrez le gateway : `docker-compose restart gateway-service`
3. Vérifiez que le port 8080 n'est pas utilisé par une autre application

### Frontend non accessible
1. Vérifiez les logs : `docker logs tarl_frontend`
2. Redémarrez le frontend : `docker-compose restart frontend`
3. Vérifiez que le port 3001 n'est pas utilisé

### Proxy API non fonctionnel
1. Vérifiez que le gateway est accessible
2. Testez directement : `curl http://localhost:8080/api/health`
3. Vérifiez la configuration nginx dans le frontend

## Commandes Utiles

### Voir les logs
```bash
# Gateway
docker logs tarl_gateway_service

# Frontend
docker logs tarl_frontend

# Base de données
docker logs tarl_postgres
```

### Redémarrer un service
```bash
docker-compose restart gateway-service
docker-compose restart frontend
docker-compose restart postgres
```

### Nettoyer complètement
```bash
docker-compose down --volumes --remove-orphans
docker system prune -f
docker volume prune -f
```

### Reconstruire les images
```bash
docker-compose up -d --build --force-recreate
```

## Architecture de Connexion

```
Navigateur → localhost:3001 (Frontend/Nginx)
                    ↓
            localhost:3001/api/* (Proxy Nginx)
                    ↓
            gateway-service:8080/api/* (Gateway)
                    ↓
            user-service:8081 (Services Backend)
            assessment-service:8082
            postgres:5432 (Base de données)
```

## Variables d'Environnement

### Frontend
- `VITE_API_URL`: URL de l'API Gateway (défaut: http://gateway-service:8080)

### Gateway
- `SERVER_PORT`: Port d'écoute (défaut: 8080)
- `JWT_SECRET`: Clé secrète JWT

### Base de données
- `POSTGRES_DB`: Nom de la base (tarl_users)
- `POSTGRES_USER`: Utilisateur (postgres)
- `POSTGRES_PASSWORD`: Mot de passe

## Compte de Test

- **Email**: test@tarl.com
- **Password**: password123
- **Rôle**: Student

## URLs d'Accès

- **Application Web**: http://localhost:3001
- **API Gateway**: http://localhost:8080
- **Test de Santé**: http://localhost:8080/api/health
- **Base de Données**: localhost:5433 (PostgreSQL)

## Notes Importantes

1. **Docker Desktop** doit être démarré avant d'exécuter les scripts
2. **Ports requis** : 3001, 8080, 8081, 8082, 5433
3. **Premier démarrage** : Peut prendre plus de temps pour télécharger les images
4. **Réseau Docker** : Les conteneurs communiquent via le réseau `tarl_network`
5. **Proxy Nginx** : Gère le routage des requêtes API du frontend vers le gateway

## Support

En cas de problème persistant :
1. Utilisez le script de diagnostic
2. Vérifiez les logs des conteneurs
3. Redémarrez Docker Desktop
4. Nettoyez complètement et redémarrez

