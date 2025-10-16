# 🔧 Solution : Les équipes ne s'affichent pas

## ✅ Diagnostic effectué

1. ✅ Les modifications sont bien dans `ClassManagementPage.jsx`
2. ✅ Le backend est démarré (port 8081)
3. ✅ Le frontend est démarré (port 3001)
4. ⚠️ Le frontend n'a probablement pas rechargé les modifications

## 🚀 Solution Rapide

### Option 1 : Rafraîchir le navigateur (essayez d'abord)

1. Allez sur http://localhost:3001/dashboard/classes
2. Appuyez sur **Ctrl + Shift + R** (ou **Ctrl + F5**)
   - Cela force un rechargement complet en ignorant le cache

### Option 2 : Redémarrer le frontend

Si l'option 1 ne fonctionne pas :

```bash
# 1. Arrêter le frontend (dans le terminal où il tourne)
# Appuyez sur Ctrl + C

# 2. Nettoyer le cache
npm run build  # ou simplement redémarrer

# 3. Redémarrer
npm start
```

### Option 3 : Vérification complète

Si ça ne fonctionne toujours pas, suivez ces étapes :

#### 1️⃣ Vérifier la console du navigateur

1. Ouvrez http://localhost:3001/dashboard/classes
2. Appuyez sur **F12** pour ouvrir les outils de développement
3. Allez dans l'onglet **Console**
4. Cherchez :
   - ✅ Message "🔄 Chargement des équipes pédagogiques depuis l'API..."
   - ✅ Message "✅ X équipes chargées:"
   - ❌ Erreurs en rouge

**Capturez ce que vous voyez et partagez-le**

#### 2️⃣ Vérifier l'onglet Network

1. Toujours dans F12, allez dans l'onglet **Network** (Réseau)
2. Rafraîchissez la page (F5)
3. Cherchez une requête vers `teams` ou `http://localhost:8081/api/teams`
4. Cliquez dessus et regardez :
   - Le **Status** (devrait être 200)
   - La **Response** (devrait contenir les données JSON des équipes)

#### 3️⃣ Initialiser les équipes dans la base de données

Si l'API ne retourne rien, créez les équipes :

```bash
initialiser-equipes.bat
```

Cela va :
- Créer la table `level_teams` si elle n'existe pas
- Insérer les 6 équipes (CE1-CE6)
- Affecter les enseignants

Puis rafraîchissez le navigateur (Ctrl + Shift + R).

## 🧪 Test rapide de l'API

Ouvrez PowerShell et testez :

```powershell
# Tester l'API des équipes
Invoke-RestMethod -Uri http://localhost:8081/api/teams -Method Get
```

**Résultat attendu :** Vous devriez voir un JSON avec les équipes.

**Si erreur 403 :** L'endpoint nécessite peut-être une authentification. Vérifiez le `TeamController.java`.

## 🔍 Vérifications supplémentaires

### Le fichier est-il bien modifié ?

```bash
# Vérifier que loadTeams existe
findstr /C:"loadTeams" frontend\src\pages\ClassManagementPage.jsx

# Vérifier que teams state existe
findstr /C:"teams, setTeams" frontend\src\pages\ClassManagementPage.jsx

# Vérifier que getTeamForLevel existe
findstr /C:"getTeamForLevel" frontend\src\pages\ClassManagementPage.jsx
```

Toutes ces commandes devraient retourner au moins une ligne.

## 📊 Ce que vous DEVRIEZ voir

Sur la page `/dashboard/classes`, pour chaque niveau (CE1-CE6), vous devriez voir :

```
╔═══════════════════════════════════════════════════╗
║  👥 Équipe Pédagogique du Niveau CE1              ║
║                                     2024-2025     ║
╠═══════════════════════════════════════════════════╣
║  ┌──────────┬──────────┬──────────┐              ║
║  │🔵 Maths  │🟢Français│🟠 Arabe  │              ║
║  │Ahmed     │Fatima    │Hassan    │              ║
║  │Alami     │Bennani   │El Amrani │              ║
║  │email...  │email...  │email...  │              ║
║  └──────────┴──────────┴──────────┘              ║
║  📊 5 classe(s) • 123 élève(s)                    ║
╚═══════════════════════════════════════════════════╝
```

## 🆘 Si rien ne fonctionne

### Étape 1 : Vérifier que le backend a l'API

```bash
# Aller dans le dossier backend
cd backend\auth-service\src\main\java\com\tarl\authservice\controller

# Vérifier que TeamController existe
dir TeamController.java
```

Si le fichier n'existe pas, l'API backend n'est pas implémentée.

### Étape 2 : Vérifier les données dans la base

```bash
# Se connecter à PostgreSQL
psql -U postgres -d tarl_auth

# Vérifier la table level_teams
SELECT * FROM level_teams;

# Vérifier les enseignants
SELECT COUNT(*) FROM teachers;
```

### Étape 3 : Logs du backend

Dans le terminal où le backend tourne, cherchez :
- Erreurs lors du démarrage
- Erreurs quand vous accédez à `/api/teams`

### Étape 4 : Redémarrer TOUT

```bash
# 1. Arrêter le backend (Ctrl + C dans son terminal)
# 2. Arrêter le frontend (Ctrl + C dans son terminal)

# 3. Initialiser les équipes
initialiser-equipes.bat

# 4. Redémarrer le backend
cd backend\auth-service
mvn spring-boot:run

# 5. Dans un autre terminal, redémarrer le frontend
npm start

# 6. Ouvrir dans le navigateur
# http://localhost:3001/dashboard/classes
```

## 📞 Informations à fournir si problème persiste

Si après tout ça, ça ne fonctionne toujours pas, partagez :

1. **Console du navigateur (F12)** : Capture d'écran ou copie du texte
2. **Onglet Network** : Status et Response de la requête vers `/api/teams`
3. **Terminal backend** : Dernières lignes de logs
4. **Résultat de** : `SELECT COUNT(*) FROM level_teams;` dans psql

## ✅ Checklist de résolution

- [ ] Rafraîchi le navigateur avec Ctrl + Shift + R
- [ ] Vérifié la console (F12) pour des erreurs
- [ ] Vérifié l'onglet Network pour la requête API
- [ ] Exécuté `initialiser-equipes.bat`
- [ ] Redémarré le frontend
- [ ] Redémarré le backend
- [ ] Vérifié que les données existent dans la base
- [ ] Testé l'API avec Invoke-RestMethod

---

**99% du temps, le problème est résolu par :**
1. Rafraîchir le navigateur (Ctrl + Shift + R)
2. Ou redémarrer le frontend (Ctrl + C puis npm start)
3. Ou exécuter `initialiser-equipes.bat`

Bonne chance ! 🍀

