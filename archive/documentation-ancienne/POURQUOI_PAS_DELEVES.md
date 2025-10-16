# ❓ Pourquoi Je Ne Vois Pas les Élèves dans les Classes ?

## 🔍 Diagnostic Rapide

Si vous avez créé 600 élèves mais ne les voyez pas sur `http://localhost:3001/admin/classes`, voici les causes possibles et leurs solutions.

## ✅ Solution Express (1 Minute)

```powershell
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl"
.\verifier-et-repartir-eleves.ps1
```

Ce script vérifie tout et vous dit exactement quoi faire !

## 🎯 Étapes Manuelles

### 1. Ouvrir la Page des Classes

Allez sur : `http://localhost:3001/admin/classes`

### 2. Ouvrir la Console du Navigateur

Appuyez sur **F12** pour ouvrir les outils de développement, puis allez dans l'onglet **Console**.

### 3. Cliquer sur "Répartir les élèves"

Cliquez sur le bouton vert **"🔄 Répartir les élèves"** en haut de la page.

### 4. Vérifier les Logs dans la Console

Vous devriez voir :
```
🔄 Chargement des élèves depuis l'API...
📊 Total utilisateurs reçus: 603
👥 Élèves filtrés: 600
📚 Répartition par niveau: {CE1: 100, CE2: 100, ...}
✅ 600 élèves chargés depuis la base de données
🎯 Début de la répartition des élèves...
✅ Répartition terminée
```

### 5. Vérifier les Classes

Cliquez sur **"Élèves"** sur n'importe quelle carte de classe. Vous devriez voir ~25 élèves.

## ❌ Problèmes Courants et Solutions

### Problème A : "0 élèves" dans la Console

**Console montre :**
```
👥 Élèves filtrés: 0
⚠️ Aucun élève trouvé
```

**Causes possibles :**

#### A1. Le Backend n'est pas démarré

**Solution :**
```bash
cd backend
mvn spring-boot:run
```

Ou avec Docker :
```bash
docker-compose up backend
```

**Comment vérifier :**
Ouvrez : `http://localhost:8081/api/users/public/all`

Vous devriez voir une liste d'utilisateurs en JSON.

#### A2. Les élèves n'existent pas dans la BD

**Solution :**
```powershell
cd database
.\create-600-students.ps1
```

**Comment vérifier :**
```sql
psql -U tarl_user -d tarl_users
SELECT COUNT(*) FROM students;
-- Devrait retourner 600
```

#### A3. Les élèves n'ont pas le rôle STUDENT

**Solution :**
```sql
UPDATE users 
SET role = 'STUDENT' 
WHERE id IN (SELECT user_id FROM students);
```

### Problème B : Backend retourne les élèves mais ils ne s'affichent pas

**Console montre :**
```
✅ 600 élèves chargés
🎯 Début de la répartition...
```

Mais les classes affichent 0 élèves.

**Causes possibles :**

#### B1. Les élèves n'ont pas de `classLevel`

**Solution :**
```sql
-- Vérifier
SELECT COUNT(*) FROM students WHERE class_level IS NULL;

-- Corriger
UPDATE students 
SET class_level = (
    CASE (id % 6)
        WHEN 0 THEN 'CE1'
        WHEN 1 THEN 'CE2'
        WHEN 2 THEN 'CE3'
        WHEN 3 THEN 'CE4'
        WHEN 4 THEN 'CE5'
        ELSE 'CE6'
    END
)
WHERE class_level IS NULL;
```

#### B2. Le `classLevel` n'est pas valide

**Solution :**
```sql
-- Vérifier
SELECT DISTINCT class_level FROM students;

-- Corriger les valeurs incorrectes
UPDATE students 
SET class_level = 'CE1' 
WHERE class_level NOT IN ('CE1','CE2','CE3','CE4','CE5','CE6');
```

#### B3. Cache du navigateur

**Solution :**
- Appuyez sur **Ctrl+Shift+R** (refresh complet)
- Ou **Ctrl+F5**
- Ou videz le cache du navigateur

### Problème C : "API Backend non accessible"

**Console montre :**
```
❌ Failed to fetch
```

**Solutions :**

#### C1. Le Backend n'est pas démarré

```bash
cd backend
mvn spring-boot:run
```

#### C2. Problème CORS

Le backend doit autoriser les requêtes depuis `http://localhost:3001`.

Vérifiez la configuration CORS dans le backend Spring Boot.

#### C3. Mauvais Port

Vérifiez que le backend tourne sur le port **8081** :
```bash
netstat -ano | findstr :8081
```

### Problème D : Les classes n'existent pas

**Solution :**
```powershell
cd database
.\init-classes.ps1
```

Cela créera les 24 classes (CE1-CE6, 4 groupes chacun).

## 🔧 Commandes de Diagnostic

### Vérifier les élèves dans la BD

```sql
psql -U tarl_user -d tarl_users

-- Nombre total
SELECT COUNT(*) FROM students;

-- Par niveau
SELECT class_level, COUNT(*) 
FROM students 
GROUP BY class_level 
ORDER BY class_level;

-- Vérifier les classLevel invalides
SELECT id, first_name, last_name, class_level 
FROM students 
WHERE class_level IS NULL 
   OR class_level NOT IN ('CE1','CE2','CE3','CE4','CE5','CE6')
LIMIT 10;
```

### Vérifier l'API Backend

```powershell
# PowerShell
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" | 
  Where-Object { $_.role -eq 'STUDENT' } | 
  Measure-Object | 
  Select-Object Count
```

### Vérifier les classes

```sql
SELECT COUNT(*) FROM classes;
-- Devrait retourner 24
```

## 📋 Checklist Complète

Avant de dire "ça ne marche pas", vérifiez :

- [ ] PostgreSQL est démarré
- [ ] La base de données `tarl_users` existe
- [ ] Les tables `students` et `classes` existent
- [ ] Il y a des élèves dans la table `students`
- [ ] Les élèves ont un `class_level` valide (CE1-CE6)
- [ ] Les utilisateurs ont le rôle `STUDENT`
- [ ] Le backend Spring Boot est démarré (port 8081)
- [ ] Le frontend React est démarré (port 3001)
- [ ] L'API `http://localhost:8081/api/users/public/all` retourne des données
- [ ] La console du navigateur ne montre pas d'erreurs
- [ ] Vous avez cliqué sur "Répartir les élèves"
- [ ] Vous avez actualisé la page (Ctrl+F5)

## 🎯 Procédure Garantie (10 Minutes)

### Étape 1 : Vérifier PostgreSQL

```powershell
# Test connexion
psql -U tarl_user -d tarl_users -c "SELECT version();"
```

### Étape 2 : Vérifier/Créer les Élèves

```powershell
cd database

# Vérifier
psql -U tarl_user -d tarl_users -c "SELECT COUNT(*) FROM students;"

# Si 0, créer
.\create-600-students.ps1
```

### Étape 3 : Vérifier/Créer les Classes

```powershell
# Vérifier
psql -U tarl_user -d tarl_users -c "SELECT COUNT(*) FROM classes;"

# Si 0, créer
.\init-classes.ps1
```

### Étape 4 : Vérifier les classLevel

```sql
psql -U tarl_user -d tarl_users

SELECT class_level, COUNT(*) 
FROM students 
GROUP BY class_level;

-- Si NULL ou invalide, corriger avec le UPDATE ci-dessus
```

### Étape 5 : Démarrer le Backend

```bash
cd backend
mvn spring-boot:run
```

Attendez le message : `Started Application in X seconds`

### Étape 6 : Tester l'API

```
http://localhost:8081/api/users/public/all
```

Vous devez voir du JSON avec des utilisateurs.

### Étape 7 : Démarrer le Frontend

```bash
cd frontend
npm start
```

### Étape 8 : Ouvrir la Page et Répartir

1. Ouvrez : `http://localhost:3001/admin/classes`
2. F12 → Console
3. Cliquez "Répartir les élèves"
4. Vérifiez les logs
5. Cliquez "Élèves" sur une classe

## 🆘 Si Rien ne Marche

Exécutez le script de diagnostic complet :

```powershell
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl"
.\verifier-et-repartir-eleves.ps1
```

Il vous dira **exactement** quel est le problème et comment le résoudre.

## 📸 Captures d'Écran Utiles

Pour obtenir de l'aide, prenez des captures d'écran de :

1. La console du navigateur (F12 → Console)
2. Le résultat de `SELECT COUNT(*) FROM students;`
3. Le résultat de `SELECT class_level, COUNT(*) FROM students GROUP BY class_level;`
4. La page `http://localhost:8081/api/users/public/all`
5. La sortie du script `verifier-et-repartir-eleves.ps1`

---

**Résumé** : Dans 99% des cas, le problème vient du fait que vous n'avez pas cliqué sur **"Répartir les élèves"** après avoir créé les élèves ! 😊

