# Dépannage - Page des Élèves Vide

## Problème
La page `http://localhost:3001/students-list` n'affiche rien.

## Solutions par Étapes

### 1. Vérifier le Backend

```bash
# Démarrer le backend si ce n'est pas fait
cd backend
./start-backend.ps1

# Vérifier que les services sont démarrés
# Vous devriez voir les services sur les ports :
# - Gateway: 8080
# - Auth-service: 8081
# - Assessment-service: 8082
```

### 2. Tester l'Endpoint Directement

```bash
# Exécuter le script de diagnostic
node diagnostic-students.js

# Ou tester manuellement avec curl
curl http://localhost:8080/api/users/students
```

### 3. Vérifier l'Authentification

1. **Connectez-vous** en tant qu'admin :
   - Email: `elbouhaliadmin@tarl.ma`
   - Mot de passe: `elbouhaliAdmin`

2. **Vérifiez** que vous êtes bien connecté en regardant l'URL de la page

### 4. Vérifier la Console du Navigateur

1. **Ouvrez** les outils de développement (F12)
2. **Allez** sur l'onglet "Console"
3. **Rechargez** la page `http://localhost:3001/students-list`
4. **Regardez** les messages de débogage qui commencent par :
   - 🔄 Récupération des élèves...
   - ✅ Élèves récupérés: [...]
   - ❌ Erreur lors de la récupération...

### 5. Vérifier la Base de Données

Si l'endpoint fonctionne mais retourne un tableau vide, vérifiez la base de données :

```sql
-- Connectez-vous à PostgreSQL
psql -U postgres -d tarl_users

-- Vérifiez les utilisateurs
SELECT * FROM users WHERE role = 'STUDENT';

-- Si aucun élève, ajoutez-en un pour tester
INSERT INTO users (email, first_name, last_name, role, class_level, school, created_at, updated_at)
VALUES ('test@example.com', 'Jean', 'Dupont', 'STUDENT', 'CE3', 'École Test', NOW(), NOW());
```

### 6. Vérifier la Configuration

**Variables d'environnement** (optionnel) :
```bash
# Dans le dossier frontend, créez un fichier .env.local
echo "VITE_API_URL=http://localhost:8080/api" > .env.local
```

### 7. Redémarrer les Services

Si rien ne fonctionne, redémarrez tout :

```bash
# Arrêter tous les services (Ctrl+C)
# Puis redémarrer
cd backend
./start-backend.ps1

# Dans un autre terminal
cd frontend
npm run dev
```

## Messages d'Erreur Courants

### "Failed to fetch"
- **Cause** : Backend non démarré ou URL incorrecte
- **Solution** : Vérifiez que le backend est démarré sur le port 8080

### "Aucun token d'accès disponible"
- **Cause** : Non connecté ou session expirée
- **Solution** : Reconnectez-vous avec le compte admin

### "Erreur HTTP: 401"
- **Cause** : Token d'authentification invalide
- **Solution** : Déconnectez-vous et reconnectez-vous

### "Erreur HTTP: 500"
- **Cause** : Erreur serveur (base de données, etc.)
- **Solution** : Vérifiez les logs du backend

## Logs Utiles

### Backend
```bash
# Logs du service auth
tail -f backend/auth-service/logs/application.log

# Logs du gateway
tail -f backend/gateway-service/logs/application.log
```

### Frontend
- Ouvrez la console du navigateur (F12)
- Regardez l'onglet "Console" et "Network"

## Test Rapide

Pour tester rapidement si tout fonctionne :

1. **Démarrez** le backend
2. **Connectez-vous** en tant qu'admin
3. **Allez** sur `http://localhost:3001/students-list`
4. **Ouvrez** la console (F12)
5. **Regardez** les messages de débogage

Si vous voyez "✅ Élèves récupérés: []", cela signifie que l'API fonctionne mais qu'il n'y a pas d'élèves dans la base de données.

## Contact

Si le problème persiste, fournissez :
1. Les messages de la console du navigateur
2. Les logs du backend
3. Le résultat du script de diagnostic
