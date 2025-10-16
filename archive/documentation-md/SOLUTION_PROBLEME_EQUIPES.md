# Solution au problème "Impossible de charger les équipes pédagogiques"

## 📋 Problème identifié

Sur la page `/dashboard/equipes`, l'erreur "Impossible de charger les équipes pédagogiques" apparaissait même après avoir créé la table et les endpoints.

## 🔍 Causes identifiées

### 1. Configuration API frontend incorrecte
**Fichier:** `frontend/src/services/teamService.js`
- **Problème:** Utilisait `process.env.REACT_APP_API_BASE_URL` (React) au lieu de la configuration Vite
- **Solution:** Modifié pour utiliser `ENV_CONFIG.AUTH_API_URL` depuis `config/env.js`

### 2. Configuration de sécurité Spring
**Fichier:** `backend/auth-service/src/main/java/com/tarl/authservice/security/SecurityConfig.java`
- **Problème:** L'endpoint `/api/teams/**` n'était pas explicitement autorisé
- **Solution:** Ajouté `.requestMatchers("/api/teams/**").authenticated()` pour autoriser les utilisateurs authentifiés

### 3. Connexion à la base de données
**Problème:** Le service auth-service essayait de se connecter à `postgres` (Docker) au lieu de `localhost`
- **Solution:** Définir les variables d'environnement `DB_HOST=localhost` et `DB_PASSWORD=admin`

### 4. Requête SQL incorrecte
**Fichier:** `backend/auth-service/src/main/java/com/tarl/authservice/service/TeamService.java`
- **Problème:** La requête utilisait `s.class_id` mais la colonne n'existe pas
- **Solution:** Changé pour `s.class_level` (jointure sur le niveau au lieu de l'ID)

```java
// AVANT (incorrect)
"FROM classes c LEFT JOIN students s ON c.id = s.class_id WHERE c.level = ?"

// APRÈS (correct)
"FROM classes c LEFT JOIN students s ON c.level = s.class_level WHERE c.level = ?"
```

## ✅ Fichiers modifiés

1. `frontend/src/services/teamService.js`
   - Import de `ENV_CONFIG`
   - Changement de `API_BASE_URL`

2. `backend/auth-service/src/main/java/com/tarl/authservice/security/SecurityConfig.java`
   - Ajout des règles d'autorisation pour `/api/teams/**`, `/api/classes/**`, `/api/teachers/**`

3. `backend/auth-service/src/main/java/com/tarl/authservice/service/TeamService.java`
   - Correction de la requête SQL pour utiliser `class_level`

## 🚀 Comment démarrer le service

### Option 1: Utiliser le script PowerShell (Recommandé)

```powershell
.\demarrer-auth-service.ps1
```

Ce script:
- Arrête les processus Java existants
- Configure automatiquement les variables d'environnement
- Compile le projet
- Démarre le service sur le port 8081

### Option 2: Démarrage manuel

```powershell
# 1. Arrêter les processus Java
Get-Process | Where-Object { $_.ProcessName -like "*java*" } | Stop-Process -Force

# 2. Définir les variables d'environnement
$env:DB_HOST = "localhost"
$env:DB_PASSWORD = "admin"

# 3. Compiler et démarrer
cd backend\auth-service
mvn clean compile -DskipTests
mvn spring-boot:run
```

## 🧪 Test de vérification

Une fois le service démarré, vous pouvez tester l'endpoint:

```powershell
# 1. Se connecter
$loginData = @{
    email = "elbouhaliadmin@tarl.ma"
    password = "elbouhaliAdmin"
} | ConvertTo-Json

$response = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/login" -Method Post -Body $loginData -ContentType "application/json"

# 2. Appeler l'endpoint des équipes
$headers = @{
    Authorization = "Bearer $($response.token)"
}

Invoke-RestMethod -Uri "http://localhost:8081/api/teams" -Method Get -Headers $headers
```

## 📊 Résultat attendu

L'endpoint `/api/teams` devrait maintenant retourner 6 équipes (CE1 à CE6) avec:
- Le niveau
- Les 3 enseignants (Maths, Français, Arabe)
- Le nombre de classes
- Le nombre d'élèves
- Les noms des classes

Exemple de réponse:
```json
[
  {
    "id": 1,
    "level": "CE1",
    "mathTeacher": {
      "id": 10,
      "fullName": "Rachid Ghallab",
      "subject": "Mathématiques",
      "email": "rachid.ghallab@tarl.ma"
    },
    "frenchTeacher": {
      "id": 11,
      "fullName": "Loubna Mansouri",
      "subject": "Français",
      "email": "loubna.mansouri@tarl.ma"
    },
    "arabicTeacher": {
      "id": 12,
      "fullName": "Hanane Mani",
      "subject": "Arabe",
      "email": "hanane.mani@tarl.ma"
    },
    "numberOfClasses": 4,
    "numberOfStudents": 59,
    "classNames": ["1APG-1", "1APG-2", "1APG-3", "1APG-4"]
  }
  // ... 5 autres équipes (CE2 à CE6)
]
```

## 🔗 Endpoints disponibles

- `GET /api/teams` - Toutes les équipes (ADMIN)
- `GET /api/teams/level/{level}` - Équipe par niveau (ex: CE1)
- `GET /api/teams/teacher/{teacherId}` - Équipe d'un enseignant
- `GET /api/teams/student/{studentId}/teachers` - Enseignants d'un élève
- `PUT /api/teams/level/{level}` - Mettre à jour une équipe (ADMIN)

## 🌐 Frontend

Le frontend sur `http://localhost:3001/dashboard/equipes` devrait maintenant afficher les équipes correctement une fois que:
1. Le backend auth-service est démarré
2. Vous êtes connecté en tant qu'administrateur
3. Le frontend est démarré (`cd frontend && npm run dev`)

## ⚠️ Points importants

1. **PostgreSQL doit être démarré** (service Windows ou Docker)
2. **Le mot de passe PostgreSQL** est `admin` par défaut
3. **Le service écoute sur le port 8081** - assurez-vous qu'il est libre
4. **Les équipes sont déjà créées** dans la base (6 équipes pour CE1-CE6)
5. **L'authentification est requise** - utilisez un compte ADMIN ou TEACHER

## 📝 Notes

- La table `level_teams` contient déjà les 6 équipes
- Tous les enseignants ont été affectés à leurs niveaux respectifs
- La structure de la base de données utilise `class_level` pour la jointure, pas `class_id`
- Les mots de passe sont stockés en texte clair (PlainTextPasswordEncoder)

## 🆘 En cas de problème

1. Vérifier que PostgreSQL tourne: `Get-Service postgresql*`
2. Vérifier les logs du backend
3. Vérifier la console du navigateur (F12) pour les erreurs frontend
4. Vérifier que le token JWT est valide et non expiré
5. Vérifier que l'utilisateur a le rôle ADMIN ou TEACHER

