# 🚀 Démarrage Backend + Frontend + Test

## ⚠️ PROBLÈME DÉTECTÉ

La table `level_teams` a été créée avec succès, MAIS le backend ne répond plus.

---

## 📋 SOLUTION COMPLÈTE

### Étape 1 : Démarrer le Backend

```bash
# Ouvrez un terminal PowerShell
cd C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl\backend\auth-service

# Démarrez le backend
mvn spring-boot:run
```

**Attendez** que vous voyiez :
```
Started AuthServiceApplication in X.XX seconds
```

### Étape 2 : Vérifier le Frontend

Le frontend devrait déjà tourner. Si non :

```bash
# Ouvrez un NOUVEAU terminal PowerShell
cd C:\Users\Toshiba\Desktop\STIDRAK\Plateforme_Tarl\frontend

# Démarrez le frontend
npm start
```

### Étape 3 : Tester la Connexion

Ouvrez votre navigateur et allez sur :

```
http://localhost:3001
```

**Connectez-vous avec :**
- Email : `testadmin@tarl.ma`
- Mot de passe : `admin123`

---

## 🎯 Accéder aux Équipes

Une fois connecté :

1. Cliquez sur l'onglet **"Équipes"** dans la navigation
2. OU accédez directement à : `http://localhost:3001/dashboard/equipes`

Vous devriez voir les **6 équipes pédagogiques** (CE1 à CE6) !

---

## ✅ Ce qui a été fait

1. ✅ Table `level_teams` créée dans la base de données
2. ✅ 6 équipes insérées (CE1, CE2, CE3, CE4, CE5, CE6)
3. ✅ Utilisateur admin de test créé (`testadmin@tarl.ma` / `admin123`)
4. ✅ Frontend configuré et prêt
5. ✅ Backend configuré (juste besoin de le redémarrer)

---

## 🧪 Test Rapide (une fois le backend démarré)

Exécutez ce script pour vérifier que tout fonctionne :

```powershell
.\diagnostic-equipes.ps1
```

**OU testez manuellement :**

```powershell
# Test 1 : Backend accessible ?
Test-NetConnection localhost -Port 8081

# Test 2 : Connexion admin
$body = @{email="testadmin@tarl.ma"; password="admin123"} | ConvertTo-Json
$response = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/login" -Method POST -Body $body -ContentType "application/json"
Write-Host "Token : $($response.token.Substring(0,30))..."

# Test 3 : Récupérer les équipes
$headers = @{Authorization="Bearer $($response.token)"}
$teams = Invoke-RestMethod -Uri "http://localhost:8081/api/teams" -Headers $headers
Write-Host "Équipes trouvées : $($teams.Count)"
$teams | ForEach-Object { Write-Host "- $($_.level)" }
```

---

## 📊 Données Disponibles

### Équipes dans la base :

| Niveau | Math Teacher ID | French Teacher ID | Arabic Teacher ID |
|--------|----------------|-------------------|-------------------|
| CE1    | 10             | 11                | 12                |
| CE2    | 13             | 14                | 15                |
| CE3    | 16             | 17                | 18                |
| CE4    | 19             | 20                | 21                |
| CE5    | 22             | 23                | 24                |
| CE6    | 9              | 25                | 26                |

### Comptes Admin disponibles :

| Email                    | Mot de passe      |
|--------------------------|-------------------|
| `testadmin@tarl.ma`      | `admin123`        |
| `elbouhaliadmin@tarl.ma` | `elbouhaliAdmin`  |

---

## 🐛 En cas de problème

### Backend ne démarre pas ?

```bash
# Vérifiez PostgreSQL
Test-NetConnection localhost -Port 5432

# Vérifiez les logs du backend
# Regardez le terminal où vous avez lancé mvn spring-boot:run
```

### Frontend ne se connecte pas au backend ?

```bash
# Vérifiez que le backend écoute sur le port 8081
Test-NetConnection localhost -Port 8081

# Vérifiez les logs du navigateur (F12 > Console)
```

### Page équipes vide ?

1. Ouvrez F12 dans le navigateur
2. Allez dans l'onglet "Console"
3. Regardez s'il y a des erreurs rouges
4. Regardez l'onglet "Network" pour voir les requêtes HTTP

---

## 🎯 URLs Importantes

| Service | URL |
|---------|-----|
| Frontend | http://localhost:3001 |
| Backend | http://localhost:8081 |
| Page Équipes | http://localhost:3001/dashboard/equipes |
| API Équipes | http://localhost:8081/api/teams |

---

## ✨ Prochaines Étapes

Une fois tout démarré :

1. Connectez-vous avec `testadmin@tarl.ma` / `admin123`
2. Allez sur `/dashboard/equipes`
3. Vous verrez les 6 équipes avec leurs enseignants !
4. Vous pouvez modifier les affectations

---

**Redémarrez le backend et tout devrait fonctionner ! 🚀**

