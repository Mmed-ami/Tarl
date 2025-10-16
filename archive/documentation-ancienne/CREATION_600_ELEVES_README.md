# 👥 Création de 600 Élèves - Guide Complet

## 📋 Vue d'ensemble

Ce script crée automatiquement **600 élèves** répartis équitablement sur les **6 niveaux** (CE1 à CE6).

### Répartition
- **CE1**: 100 élèves
- **CE2**: 100 élèves
- **CE3**: 100 élèves
- **CE4**: 100 élèves
- **CE5**: 100 élèves
- **CE6**: 100 élèves

**Total**: 600 élèves

## 🚀 Méthode 1 : Script PowerShell (Recommandé)

### Étapes

1. **Ouvrir PowerShell**
   ```powershell
   cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl\database"
   ```

2. **Exécuter le script**
   ```powershell
   .\create-600-students.ps1
   ```

3. **Attendre 30-60 secondes**
   Le script va :
   - Vérifier la connexion à PostgreSQL
   - Créer 600 élèves avec des noms variés
   - Afficher les statistiques

4. **Vérifier le résultat**
   ```
   ✅ 600 élèves ont été créés avec succès!
   
   CE1 | 100 élèves
   CE2 | 100 élèves
   CE3 | 100 élèves
   CE4 | 100 élèves
   CE5 | 100 élèves
   CE6 | 100 élèves
   ```

## 🚀 Méthode 2 : Script Batch (Windows)

```cmd
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl\database"
create-600-students.bat
```

## 🚀 Méthode 3 : Directement avec psql

```bash
cd database
psql -h localhost -p 5432 -U tarl_user -d tarl_users -f create-600-students.sql
```

## 📊 Détails des Élèves Créés

### Informations Générées

Pour chaque élève :

#### 1. **Compte Utilisateur** (table `users`)
- Email: `nom-prenom.student@tarl.ma` (format: nom-prénom)
- Mot de passe: `nom2025!` (nom de famille en minuscules + 2025!)
- Rôle: `STUDENT`
- Statut: Actif

#### 2. **Profil Élève** (table `students`)
- **Prénom**: Aléatoire parmi 60 prénoms marocains
  - Exemples: Ahmed, Fatima, Mohammed, Aicha, Hassan, Khadija, etc.
  
- **Nom**: Aléatoire parmi 60 noms de famille marocains
  - Exemples: Alami, Bennani, El Amrani, Idrissi, Fassi, etc.

- **Niveau**: CE1 à CE6 (100 par niveau)

- **Date de naissance**: Générée aléatoirement (6-12 ans)

- **École**: École TARL Maroc

- **Parent**:
  - Nom: Parent [Nom de famille]
  - Email: `parent.eleveN@tarl.ma`
  - Téléphone: +212 6XXXXXXXX

- **Date d'inscription**: Date récente aléatoire

- **Statut**: ACTIVE

## 📋 Exemples d'Élèves Créés

```
┌────┬────────────────────┬─────────┬────────────────────┬──────────────┐
│ ID │ Nom complet        │ Niveau  │ Email              │ Naissance    │
├────┼────────────────────┼─────────┼────────────────────┼──────────────┤
│  1 │ Ahmed Alami        │ CE1     │ eleve1@tarl.ma     │ 15/03/2016   │
│  2 │ Fatima Bennani     │ CE1     │ eleve2@tarl.ma     │ 22/08/2015   │
│  3 │ Hassan El Amrani   │ CE1     │ eleve3@tarl.ma     │ 10/11/2016   │
│101 │ Mohammed Idrissi   │ CE2     │ eleve101@tarl.ma   │ 05/02/2015   │
│201 │ Aicha Fassi        │ CE3     │ eleve201@tarl.ma   │ 18/06/2014   │
│301 │ Omar Alaoui        │ CE4     │ eleve301@tarl.ma   │ 25/09/2013   │
│401 │ Khadija Berrada    │ CE5     │ eleve401@tarl.ma   │ 12/04/2012   │
│501 │ Youssef Tazi       │ CE6     │ eleve501@tarl.ma   │ 30/01/2011   │
└────┴────────────────────┴─────────┴────────────────────┴──────────────┘
```

## 🎯 Après la Création des Élèves

### 1. Vérifier dans la Base de Données

```sql
-- Se connecter
psql -h localhost -p 5432 -U tarl_user -d tarl_users

-- Vérifier le total
SELECT COUNT(*) FROM students;

-- Vérifier par niveau
SELECT class_level, COUNT(*) 
FROM students 
GROUP BY class_level 
ORDER BY class_level;

-- Voir quelques exemples
SELECT s.first_name, s.last_name, s.class_level, u.email
FROM students s
JOIN users u ON s.user_id = u.id
LIMIT 10;
```

### 2. Répartir dans les Classes

1. Ouvrez : **http://localhost:3001/admin/classes**

2. Cliquez sur le bouton vert **"🔄 Répartir les élèves"**

3. Confirmez l'action

4. Les 600 élèves seront répartis automatiquement :
   ```
   CE1 (100 élèves):
   ├─ 1AEP1: 25 élèves
   ├─ 1AEP2: 25 élèves
   ├─ 1AEP3: 25 élèves
   └─ 1AEP4: 25 élèves
   
   CE2 (100 élèves):
   ├─ 2AEP1: 25 élèves
   ├─ 2AEP2: 25 élèves
   ├─ 2AEP3: 25 élèves
   └─ 2AEP4: 25 élèves
   
   ... (idem pour CE3, CE4, CE5, CE6)
   ```

### 3. Vérifier la Répartition

Cliquez sur **"Élèves"** sur n'importe quelle carte de classe pour voir les 25 élèves assignés.

## 🔍 Vérification et Tests

### Test API

```powershell
# Vérifier que l'API retourne les élèves
Invoke-RestMethod -Uri "http://localhost:8081/api/users/public/all" -Method Get | 
  Where-Object { $_.role -eq 'STUDENT' } | 
  Measure-Object | 
  Select-Object Count
```

Résultat attendu : `Count : 600`

### Logs Console

Ouvrez la console du navigateur (F12) sur la page des classes :

```
🔄 Chargement des élèves depuis l'API...
📊 Total utilisateurs reçus: 603
👥 Élèves filtrés: 600
📚 Répartition par niveau: {CE1: 100, CE2: 100, CE3: 100, CE4: 100, CE5: 100, CE6: 100}
✅ 600 élèves chargés depuis la base de données
🎯 Début de la répartition des élèves...
   CE1: 100 élèves
   CE2: 100 élèves
   CE3: 100 élèves
   CE4: 100 élèves
   CE5: 100 élèves
   CE6: 100 élèves
   1AEP1: 25 élèves assignés
   1AEP2: 25 élèves assignés
   ...
✅ Répartition terminée
```

## 🗑️ Supprimer les Élèves de Test (Optionnel)

Si vous voulez recommencer à zéro :

```sql
-- Se connecter
psql -h localhost -p 5432 -U tarl_user -d tarl_users

-- Supprimer tous les élèves de test
DELETE FROM students WHERE email LIKE 'eleve%@tarl.ma';
DELETE FROM users WHERE email LIKE 'eleve%@tarl.ma';

-- Vérifier
SELECT COUNT(*) FROM students;  -- Devrait retourner 0
```

Puis relancez le script de création.

## 📊 Statistiques Attendues

### Par Niveau
```
┌─────────┬──────────────────┬──────────────┐
│ Niveau  │ Nombre d'élèves  │ Pourcentage  │
├─────────┼──────────────────┼──────────────┤
│ CE1     │ 100              │ 16.67%       │
│ CE2     │ 100              │ 16.67%       │
│ CE3     │ 100              │ 16.67%       │
│ CE4     │ 100              │ 16.67%       │
│ CE5     │ 100              │ 16.67%       │
│ CE6     │ 100              │ 16.67%       │
├─────────┼──────────────────┼──────────────┤
│ Total   │ 600              │ 100.00%      │
└─────────┴──────────────────┴──────────────┘
```

### Par Groupe (après répartition)
```
24 classes × 25 élèves = 600 élèves
```

## ⚠️ Points Importants

### Performance
- Le script utilise des optimisations PostgreSQL
- Création : ~30-60 secondes pour 600 élèves
- Les triggers sont temporairement désactivés pendant l'insertion

### Données Générées
- **Prénoms**: 60 prénoms marocains variés
- **Noms**: 60 noms de famille marocains variés
- **Combinaisons possibles**: 60 × 60 = 3,600 noms différents
- Pour 600 élèves, peu de doublons

### Mot de Passe
- Format du mot de passe : `nom2025!` (nom de famille de l'étudiant en minuscules + "2025!")
- Exemple : Pour "El Amrani" → `elamrani2025!`
- Exemple : Pour "Bennani" → `bennani2025!`
- Stocké en texte clair dans la base de données
- Peut être changé individuellement après création

## 🔧 Dépannage

### Erreur : "could not connect to server"
```powershell
# Vérifier que PostgreSQL est démarré
Get-Service -Name postgresql*

# Démarrer si nécessaire
Start-Service postgresql-x64-15  # Adaptez le nom
```

### Erreur : "database does not exist"
```sql
-- Créer la base de données
psql -U postgres
CREATE DATABASE tarl_users;
```

### Erreur : "permission denied"
```sql
-- Vérifier les permissions
GRANT ALL PRIVILEGES ON DATABASE tarl_users TO tarl_user;
```

## 📞 Support

Si vous rencontrez des problèmes :

1. Vérifiez les prérequis :
   - PostgreSQL installé et démarré
   - Base de données `tarl_users` créée
   - Tables `users` et `students` existantes

2. Consultez les logs :
   - Sortie du script PowerShell
   - Logs PostgreSQL

3. Utilisez le script de diagnostic :
   ```powershell
   .\test-eleves-classes.ps1
   ```

---

**Version** : 1.0.0  
**Date** : 30 septembre 2025  
**Compatibilité** : PostgreSQL 12+, Plateforme TARL v1.2.0+

