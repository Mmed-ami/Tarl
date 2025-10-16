# 📚 GUIDE DE STANDARDISATION DES IDENTIFIANTS ENSEIGNANTS

## 🎯 Objectif

Standardiser tous les identifiants des enseignants selon le format :
- **Email** : `nom.prenom-enseignant@tarl.ma`
- **Mot de passe** : `nom2025!`

## 📋 Format Requis

### Email
```
Format : nom.prenom-enseignant@tarl.ma

Exemples :
  ✅ dib.jalila-enseignant@tarl.ma
  ✅ bougar.salima-enseignant@tarl.ma
  ✅ errachidi.hassan-enseignant@tarl.ma
  
  ❌ jalila.dib@tarl.ma (sans -enseignant)
  ❌ dib-jalila@tarl.ma (mauvais format)
```

### Mot de passe
```
Format : nom2025!

Exemples :
  ✅ dib2025!
  ✅ bougar2025!
  ✅ errachidi2025!
  
  ❌ Dib2025! (majuscule)
  ❌ dib_2025 (mauvais format)
```

---

## 🚀 ÉTAPE 1 : Vérification

### Option A : PowerShell (Recommandé pour Windows)

```powershell
cd database
.\EXECUTER-verifier-enseignants.ps1
```

### Option B : psql (Linux/Mac ou ligne de commande)

```bash
cd database
psql -U postgres -d tarl_users -f verifier-format-enseignants.sql
```

### 📊 Résultat attendu

Le script affiche :
- ✅ Enseignants avec format **CORRECT**
- ❌ Enseignants avec format **INCORRECT**
- 📊 Statistiques globales
- 💡 Recommandations d'action

---

## 🔧 ÉTAPE 2 : Standardisation

Si des enseignants ont un format incorrect, exécutez la standardisation :

### Option A : PowerShell (Recommandé pour Windows)

```powershell
cd database
.\EXECUTER-standardiser-enseignants.ps1
```

### Option B : psql (Linux/Mac ou ligne de commande)

```bash
cd database
psql -U postgres -d tarl_users -f standardiser-emails-enseignants.sql
```

### ⚙️ Ce que fait le script

1. ✅ Met à jour tous les emails au format `nom.prenom-enseignant@tarl.ma`
2. ✅ Met à jour tous les mots de passe au format `nom2025!`
3. ✅ Gère les doublons automatiquement
4. ✅ Affiche un récapitulatif complet
5. ✅ Affiche tous les nouveaux identifiants

---

## ✅ ÉTAPE 3 : Vérification finale

Après la standardisation, re-vérifiez :

```powershell
.\EXECUTER-verifier-enseignants.ps1
```

Vous devriez voir : **✅ TOUS LES ENSEIGNANTS ONT LE FORMAT CORRECT!**

---

## 📁 Fichiers Disponibles

### Scripts SQL

| Fichier | Description |
|---------|-------------|
| `verifier-format-enseignants.sql` | Vérifie le format des identifiants |
| `standardiser-emails-enseignants.sql` | Standardise tous les emails et mots de passe |
| `creer-enseignants-standardises.sql` | Crée de nouveaux enseignants au bon format |

### Scripts PowerShell

| Fichier | Description |
|---------|-------------|
| `EXECUTER-verifier-enseignants.ps1` | Exécute la vérification (Windows) |
| `EXECUTER-standardiser-enseignants.ps1` | Exécute la standardisation (Windows) |

### Documentation

| Fichier | Description |
|---------|-------------|
| `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md` | Liste complète des identifiants |
| `README_STANDARDISATION_ENSEIGNANTS.md` | Ce guide |

---

## 📝 Liste des Enseignants par Niveau

### CE1
```
mansouri.loubna-enseignant@tarl.ma / mansouri2025! (Français)
mani.hanane-enseignant@tarl.ma / mani2025! (Arabe)
bougar.salima-enseignant@tarl.ma / bougar2025! (Mathématiques)
```

### CE2
```
loghzal.imane-enseignant@tarl.ma / loghzal2025! (Français)
hanim.nadia-enseignant@tarl.ma / hanim2025! (Arabe)
mamoun.rachid-enseignant@tarl.ma / mamoun2025! (Mathématiques)
```

### CE3
```
mssili.imane-enseignant@tarl.ma / mssili2025! (Français)
bouzaid.hanae-enseignant@tarl.ma / bouzaid2025! (Arabe)
dreoua.lamia-enseignant@tarl.ma / dreoua2025! (Mathématiques)
```

### CE4
```
meliani.hajiba-enseignant@tarl.ma / meliani2025! (Français)
chahidi.mohammed-enseignant@tarl.ma / chahidi2025! (Arabe)
belahcen.rabia-enseignant@tarl.ma / belahcen2025! (Mathématiques)
```

### CE5
```
mounir.hassan-enseignant@tarl.ma / mounir2025! (Français)
affane.abdelali-enseignant@tarl.ma / affane2025! (Arabe)
harouch.jalal-enseignant@tarl.ma / harouch2025! (Mathématiques)
```

### CE6
```
dib.jalila-enseignant@tarl.ma / dib2025! (Français)
errachidi.hassan-enseignant@tarl.ma / errachidi2025! (Arabe)
bougar.salima-enseignant@tarl.ma / bougar2025! (Mathématiques - partagé avec CE1)
```

---

## 🔐 Règles de Formatage

### Nettoyage des noms
- Conversion en **minuscules**
- Suppression des **accents** (é → e, è → e, à → a, etc.)
- Suppression des **espaces**
- Suppression des préfixes "El ", "Al "

### Exemples de transformation

| Nom original | Email généré |
|-------------|--------------|
| Jalila Dib | `dib.jalila-enseignant@tarl.ma` |
| Salima Bougar | `bougar.salima-enseignant@tarl.ma` |
| Hassan Errachidi | `errachidi.hassan-enseignant@tarl.ma` |
| Imane Mssili | `mssili.imane-enseignant@tarl.ma` |

---

## 🛠️ Dépannage

### Problème : "psql n'est pas reconnu"

**Solution** : Ajoutez PostgreSQL au PATH Windows
```powershell
# Ajouter temporairement
$env:Path += ";C:\Program Files\PostgreSQL\15\bin"

# Ou installer avec chocolatey
choco install postgresql
```

### Problème : "Mot de passe incorrect"

**Solution** : Vérifiez votre mot de passe PostgreSQL
- Par défaut : `SecureP@ssw0rd2023`
- Vérifiez dans `docker-compose.yml` ou configuration PostgreSQL

### Problème : "Base de données tarl_users n'existe pas"

**Solution** : Créez la base de données
```sql
CREATE DATABASE tarl_users;
```

### Problème : "Doublons d'emails"

**Solution** : Le script gère automatiquement les doublons en ajoutant un ID
```
Exemple : dib.jalila-enseignant@tarl.ma
Si doublon : dib.jalila123-enseignant@tarl.ma
```

---

## 📊 Statistiques

Après standardisation, vous devriez avoir :

| Niveau | Enseignants | Matières |
|--------|------------|----------|
| CE1 | 3 | Français, Arabe, Mathématiques |
| CE2 | 3 | Français, Arabe, Mathématiques |
| CE3 | 3 | Français, Arabe, Mathématiques |
| CE4 | 3 | Français, Arabe, Mathématiques |
| CE5 | 3 | Français, Arabe, Mathématiques |
| CE6 | 3 | Français, Arabe, Mathématiques |
| **TOTAL** | **18** | **3 matières × 6 niveaux** |

---

## 🎓 Commandes Utiles

### Lister tous les enseignants
```sql
SELECT 
    t.first_name || ' ' || t.last_name as nom,
    t.subject as matiere,
    t.grade_level as niveau,
    u.email,
    u.password
FROM teachers t
JOIN users u ON t.user_id = u.id
WHERE u.role = 'TEACHER'
ORDER BY t.grade_level, t.subject;
```

### Compter par matière
```sql
SELECT 
    subject,
    COUNT(*) as nombre
FROM teachers
GROUP BY subject;
```

### Compter par niveau
```sql
SELECT 
    grade_level,
    COUNT(*) as nombre
FROM teachers
GROUP BY grade_level
ORDER BY grade_level;
```

---

## ⚠️ Important

1. **Backup** : Faites une sauvegarde avant la standardisation
   ```bash
   pg_dump -U postgres tarl_users > backup_before_standardization.sql
   ```

2. **Test** : Testez d'abord sur une base de données de test

3. **Production** : En production, utilisez BCrypt pour hasher les mots de passe

4. **Communication** : Informez les enseignants du changement d'identifiants

---

## 📞 Support

En cas de problème :
1. Vérifiez les logs de la console
2. Consultez `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md`
3. Exécutez `verifier-format-enseignants.sql`
4. Contactez l'administrateur système

---

*Document créé le : 15 octobre 2025*
*Dernière mise à jour : 15 octobre 2025*


