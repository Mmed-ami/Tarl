# 📧 Format des Emails des Élèves

## 📋 Nouveau Format

Les emails des élèves suivent maintenant le format :

```
nom-prenom.student@tarl.ma
```

### Exemples

| Nom Complet | Email |
|-------------|---------------------------------------|
| Ahmed Alami | **alami-ahmed.student@tarl.ma** |
| Fatima Bennani | **bennani-fatima.student@tarl.ma** |
| Hassan El Amrani | **elamrani-hassan.student@tarl.ma** |
| Mohammed Idrissi | **idrissi-mohammed.student@tarl.ma** |
| Aicha Fassi | **fassi-aicha.student@tarl.ma** |

### ⚠️ Gestion des Doublons

Si deux élèves ont le même nom et prénom, le système ajoute automatiquement un suffixe numérique :
- Premier Ahmed Alami : `alami-ahmed.student@tarl.ma`
- Second Ahmed Alami : `alami-ahmed123.student@tarl.ma` (ID ajouté)

## ✨ Caractéristiques

### 1. Format Standardisé
- **Structure** : `nom-prenom.student@tarl.ma`
- **Domaine** : `@tarl.ma`
- **Gestion doublons** : Suffixe numérique ajouté automatiquement si nécessaire

### 2. Normalisation
- ✅ Tout en **minuscules**
- ✅ Espaces remplacés par des **tirets** (-)
- ✅ Accents supprimés (é → e, à → a, etc.)
- ✅ "El " traité correctement (El Amrani → elamrani)

### 3. Exemples de Transformation

```
Ahmed Alami          → alami-ahmed.student@tarl.ma
Fatima Zahra         → zahra-fatima.student@tarl.ma
Hassan El Amrani     → elamrani-hassan.student@tarl.ma
Mohammed Ben Khalid  → benkhalid-mohammed.student@tarl.ma
```

**En cas de doublon :**
```
Ahmed Alami (1er)    → alami-ahmed.student@tarl.ma
Ahmed Alami (2ème)   → alami-ahmed234.student@tarl.ma (ID ajouté)
```

## 🔄 Mettre à Jour les Emails Existants

Si vous avez déjà créé des élèves avec l'ancien format (`eleve1@tarl.ma`), vous pouvez mettre à jour tous les emails :

### Option 1 : PowerShell (Recommandé)

```powershell
cd "C:\Users\Toshiba\Desktop\Tarl oumaima\Plateforme_Tarl\database"
.\update-emails-format.ps1
```

### Option 2 : Batch (Windows)

```cmd
cd database
update-emails-format.bat
```

### Option 3 : Directement avec psql

```bash
psql -h localhost -p 5432 -U tarl_user -d tarl_users -f update-emails-format.sql
```

## 📊 Résultat Attendu

Après la mise à jour, vous verrez :

```
═══════════════════════════════════════════════
  MISE À JOUR DES EMAILS DES ÉLÈVES
═══════════════════════════════════════════════

  eleve1@tarl.ma → alami-ahmed.student@tarl.ma
  eleve2@tarl.ma → bennani-fatima.student@tarl.ma
  eleve3@tarl.ma → elamrani-hassan.student@tarl.ma
  ...

✓ 100 emails mis à jour...
✓ 200 emails mis à jour...
✓ 300 emails mis à jour...
✓ 400 emails mis à jour...
✓ 500 emails mis à jour...
✓ 600 emails mis à jour...

═══════════════════════════════════════════════
✅ 600 emails mis à jour avec succès!
═══════════════════════════════════════════════
```

## 🎯 Nouvelles Créations

Pour créer de nouveaux élèves avec le bon format d'email dès le départ :

```powershell
cd database
.\create-600-students.ps1
```

Le script créera automatiquement les emails au format :
- **Élève** : `nom-prenom.student@tarl.ma`
- **Parent** : `parent.nom-prenom@tarl.ma`

## 🔍 Vérification

### Vérifier dans PostgreSQL

```sql
-- Se connecter
psql -h localhost -p 5432 -U tarl_user -d tarl_users

-- Voir quelques exemples
SELECT 
    s.first_name || ' ' || s.last_name as nom_complet,
    s.class_level as niveau,
    u.email as email
FROM students s
JOIN users u ON s.user_id = u.id
WHERE u.role = 'STUDENT'
ORDER BY s.id
LIMIT 10;
```

### Vérifier dans l'Interface

1. Accédez à : `http://localhost:3001/admin/classes`
2. Cliquez sur **"Répartir les élèves"**
3. Cliquez sur **"Élèves"** sur une classe
4. Les emails doivent apparaître au format : `nom-prenom.studentID@tarl.ma`

## 📝 Format Complet

### Structure Email Élève
```
[nom en minuscules]-[prenom en minuscules].student@tarl.ma
```

**Note** : Si cet email existe déjà (doublon), le format devient :
```
[nom]-[prenom][ID].student@tarl.ma
```

### Structure Email Parent
```
parent.[nom en minuscules]-[prenom en minuscules]@tarl.ma
```

## ⚠️ Points Importants

### Unicité Garantie
Le système détecte automatiquement les doublons et ajoute un suffixe si nécessaire :
- `alami-ahmed.student@tarl.ma` (premier élève)
- `alami-ahmed234.student@tarl.ma` (doublon avec ID ajouté)

### Caractères Spéciaux
Les caractères suivants sont automatiquement normalisés :
- **Espaces** → `-` (tiret)
- **é, è, ê** → `e`
- **à, â** → `a`
- **ç** → `c`
- **ï, î** → `i`
- **ô** → `o`

### Cas Particuliers
```
El Amrani    → elamrani (pas el-amrani)
Ben Ali      → ben-ali
Ould Hassan  → ould-hassan
```

## 🔐 Connexion

Les élèves peuvent se connecter avec :
- **Email** : `nom-prenom.student@tarl.ma`
- **Mot de passe** : `nom2025!` (nom de famille en minuscules + "2025!")
  - Exemple : Pour "Alami Ahmed" → Email: `alami-ahmed.student@tarl.ma`, Mot de passe: `alami2025!`
  - Exemple : Pour "El Amrani Hassan" → Email: `elamrani-hassan.student@tarl.ma`, Mot de passe: `elamrani2025!`

## 📞 Avantages

✅ **Professionnel** : Format standardisé et reconnaissable

✅ **Lisible** : Facile à mémoriser et communiquer

✅ **Unique** : Détection automatique des doublons avec ajout d'un suffixe

✅ **Recherche** : Facile de trouver un élève par son nom

✅ **Clair** : Format simple et facile à mémoriser

## 🔄 Workflow Complet

### Pour Nouveaux Élèves
```powershell
# 1. Créer 600 élèves avec le bon format
.\create-600-students.ps1

# 2. Vérifier
psql -U tarl_user -d tarl_users -c "SELECT email FROM users WHERE role='STUDENT' LIMIT 5;"
```

### Pour Élèves Existants
```powershell
# 1. Mettre à jour les emails
.\update-emails-format.ps1

# 2. Vérifier
psql -U tarl_user -d tarl_users -c "SELECT email FROM users WHERE role='STUDENT' LIMIT 5;"

# 3. Répartir dans les classes
# Aller sur http://localhost:3001/admin/classes
# Cliquer sur "Répartir les élèves"
```

---

**Format** : `nom-prenom.student@tarl.ma`  
**Exemple** : `alami-ahmed.student@tarl.ma`  
**Version** : 2.1  
**Date** : 30 septembre 2025

