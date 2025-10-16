# 📂 FICHIERS DE STANDARDISATION DES ENSEIGNANTS

## 🎯 Vue d'ensemble

Tous les fichiers nécessaires pour standardiser les identifiants des enseignants au format :
- **Email** : `nom.prenom-enseignant@tarl.ma`
- **Mot de passe** : `nom2025!`

---

## 📁 FICHIERS DANS CE DOSSIER (database/)

### 🔍 Vérification

| Fichier | Type | Description |
|---------|------|-------------|
| `verifier-format-enseignants.sql` | SQL | Vérifier le format actuel des identifiants |
| `EXECUTER-verifier-enseignants.ps1` | PowerShell | Exécuter la vérification (Windows) |

**Usage** :
```powershell
# Windows
.\EXECUTER-verifier-enseignants.ps1

# Linux/Mac
psql -U postgres -d tarl_users -f verifier-format-enseignants.sql
```

---

### 🔧 Standardisation

| Fichier | Type | Description |
|---------|------|-------------|
| `standardiser-emails-enseignants.sql` | SQL | Mettre à jour tous les emails et mots de passe |
| `EXECUTER-standardiser-enseignants.ps1` | PowerShell | Exécuter la standardisation (Windows) |

**Usage** :
```powershell
# Windows
.\EXECUTER-standardiser-enseignants.ps1

# Linux/Mac
psql -U postgres -d tarl_users -f standardiser-emails-enseignants.sql
```

---

### 🆕 Création

| Fichier | Type | Description |
|---------|------|-------------|
| `creer-enseignants-standardises.sql` | SQL | Créer 18 enseignants au format standardisé |

**Usage** :
```bash
psql -U postgres -d tarl_users -f creer-enseignants-standardises.sql
```

---

### 📚 Documentation

| Fichier | Type | Contenu |
|---------|------|---------|
| `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md` | Markdown | Liste complète des 18 enseignants avec identifiants |
| `README_STANDARDISATION_ENSEIGNANTS.md` | Markdown | Guide complet d'utilisation |
| `INDEX_STANDARDISATION_ENSEIGNANTS.md` | Markdown | Index de navigation de tous les fichiers |
| `COMPARAISON_AVANT_APRES.md` | Markdown | Tableau comparatif avant/après standardisation |
| `RESUME_STANDARDISATION.txt` | Texte | Résumé visuel ultra-synthétique |
| `README_FICHIERS_STANDARDISATION.md` | Markdown | Ce fichier - Liste des fichiers |

---

## 📁 FICHIERS À LA RACINE DU PROJET

| Fichier | Type | Contenu |
|---------|------|---------|
| `GUIDE_STANDARDISATION_ENSEIGNANTS.md` | Markdown | Guide rapide de démarrage |
| `RAPPORT_STANDARDISATION_ENSEIGNANTS.md` | Markdown | Rapport exécutif complet |

---

## 🚀 DÉMARRAGE RAPIDE

### 1️⃣ Vérifier l'état actuel

```powershell
cd database
.\EXECUTER-verifier-enseignants.ps1
```

### 2️⃣ Standardiser

```powershell
.\EXECUTER-standardiser-enseignants.ps1
```

### 3️⃣ Re-vérifier

```powershell
.\EXECUTER-verifier-enseignants.ps1
```

✅ **Résultat attendu** : 100% des enseignants au format correct

---

## 📊 FICHIERS PAR FONCTION

### Exécution
- ✅ `EXECUTER-verifier-enseignants.ps1` - Vérification (Windows)
- ✅ `EXECUTER-standardiser-enseignants.ps1` - Standardisation (Windows)
- ✅ `verifier-format-enseignants.sql` - Vérification (SQL)
- ✅ `standardiser-emails-enseignants.sql` - Standardisation (SQL)
- ✅ `creer-enseignants-standardises.sql` - Création (SQL)

### Documentation
- ✅ `RESUME_STANDARDISATION.txt` - **COMMENCER ICI** (résumé visuel)
- ✅ `INDEX_STANDARDISATION_ENSEIGNANTS.md` - Index de navigation
- ✅ `README_STANDARDISATION_ENSEIGNANTS.md` - Guide complet
- ✅ `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md` - Liste identifiants
- ✅ `COMPARAISON_AVANT_APRES.md` - Avant/après détaillé
- ✅ `README_FICHIERS_STANDARDISATION.md` - Ce fichier

### Racine du projet
- ✅ `GUIDE_STANDARDISATION_ENSEIGNANTS.md` - Guide rapide
- ✅ `RAPPORT_STANDARDISATION_ENSEIGNANTS.md` - Rapport exécutif

---

## 🗺️ NAVIGATION RECOMMANDÉE

### Pour commencer
1. 📄 `RESUME_STANDARDISATION.txt` - Vue d'ensemble rapide
2. 📄 `GUIDE_STANDARDISATION_ENSEIGNANTS.md` (racine) - Guide rapide
3. 📄 `INDEX_STANDARDISATION_ENSEIGNANTS.md` - Index détaillé

### Pour exécuter
1. 📄 `README_STANDARDISATION_ENSEIGNANTS.md` - Guide étape par étape
2. 📄 Scripts PowerShell ou SQL selon votre système

### Pour référence
1. 📄 `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md` - Tous les identifiants
2. 📄 `COMPARAISON_AVANT_APRES.md` - Transformations détaillées
3. 📄 `RAPPORT_STANDARDISATION_ENSEIGNANTS.md` - Rapport complet

---

## ✅ CHECKLIST D'UTILISATION

### Préparation
- [ ] Lire `RESUME_STANDARDISATION.txt`
- [ ] Consulter `GUIDE_STANDARDISATION_ENSEIGNANTS.md`
- [ ] Faire un backup de la base de données

### Exécution
- [ ] Exécuter `EXECUTER-verifier-enseignants.ps1`
- [ ] Exécuter `EXECUTER-standardiser-enseignants.ps1`
- [ ] Re-exécuter `EXECUTER-verifier-enseignants.ps1`

### Validation
- [ ] Vérifier 100% au format correct
- [ ] Tester connexion de quelques enseignants
- [ ] Consulter `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md`

---

## 📈 STATISTIQUES DES FICHIERS

| Catégorie | Nombre de fichiers |
|-----------|-------------------|
| Scripts SQL | 3 |
| Scripts PowerShell | 2 |
| Documentation Markdown | 6 |
| Documentation Texte | 1 |
| **Total** | **12** |

---

## 🎯 FORMAT FINAL

Après exécution, tous les enseignants auront :

```
✅ Email : nom.prenom-enseignant@tarl.ma
✅ Mot de passe : nom2025!

Exemples :
  - dib.jalila-enseignant@tarl.ma / dib2025!
  - bougar.salima-enseignant@tarl.ma / bougar2025!
  - errachidi.hassan-enseignant@tarl.ma / errachidi2025!
```

---

## 📞 AIDE ET SUPPORT

### Fichiers de référence
1. **Guide rapide** : `GUIDE_STANDARDISATION_ENSEIGNANTS.md` (racine)
2. **Guide complet** : `README_STANDARDISATION_ENSEIGNANTS.md`
3. **Dépannage** : Section "Dépannage" dans `README_STANDARDISATION_ENSEIGNANTS.md`

### En cas de problème
1. Vérifier les logs de la console
2. Consulter la section Dépannage
3. Vérifier la connexion PostgreSQL
4. Relire la documentation

---

## 🔗 LIENS RAPIDES

### Commencer ici
- 📄 [RESUME_STANDARDISATION.txt](RESUME_STANDARDISATION.txt)

### Guides
- 📄 [Guide rapide (racine)](../GUIDE_STANDARDISATION_ENSEIGNANTS.md)
- 📄 [Guide complet](README_STANDARDISATION_ENSEIGNANTS.md)

### Listes
- 📄 [Tous les identifiants](IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md)
- 📄 [Avant/après](COMPARAISON_AVANT_APRES.md)

### Rapports
- 📄 [Rapport exécutif (racine)](../RAPPORT_STANDARDISATION_ENSEIGNANTS.md)
- 📄 [Index complet](INDEX_STANDARDISATION_ENSEIGNANTS.md)

---

*Documentation créée le : 15 octobre 2025*
*Statut : ✅ Complet et prêt à l'emploi*


