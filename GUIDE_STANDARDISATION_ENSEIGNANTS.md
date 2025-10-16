# 🎓 GUIDE RAPIDE - STANDARDISATION DES IDENTIFIANTS ENSEIGNANTS

## 📋 FORMAT STANDARDISÉ

Tous les enseignants TARL utilisent maintenant :

```
📧 Email : nom.prenom-enseignant@tarl.ma
🔑 Mot de passe : nom2025!
```

### Exemples
```
✅ dib.jalila-enseignant@tarl.ma / dib2025!
✅ bougar.salima-enseignant@tarl.ma / bougar2025!
✅ errachidi.hassan-enseignant@tarl.ma / errachidi2025!
```

---

## 🚀 EXÉCUTION RAPIDE

### Windows (PowerShell)

```powershell
# 1. Vérifier l'état actuel
cd database
.\EXECUTER-verifier-enseignants.ps1

# 2. Standardiser
.\EXECUTER-standardiser-enseignants.ps1

# 3. Re-vérifier
.\EXECUTER-verifier-enseignants.ps1
```

### Linux/Mac (Terminal)

```bash
# 1. Vérifier l'état actuel
cd database
psql -U postgres -d tarl_users -f verifier-format-enseignants.sql

# 2. Standardiser
psql -U postgres -d tarl_users -f standardiser-emails-enseignants.sql

# 3. Re-vérifier
psql -U postgres -d tarl_users -f verifier-format-enseignants.sql
```

---

## 📚 ENSEIGNANTS (18 au total)

### CE1
- `mansouri.loubna-enseignant@tarl.ma / mansouri2025!` (Français)
- `mani.hanane-enseignant@tarl.ma / mani2025!` (Arabe)
- `bougar.salima-enseignant@tarl.ma / bougar2025!` (Mathématiques)

### CE2
- `loghzal.imane-enseignant@tarl.ma / loghzal2025!` (Français)
- `hanim.nadia-enseignant@tarl.ma / hanim2025!` (Arabe)
- `mamoun.rachid-enseignant@tarl.ma / mamoun2025!` (Mathématiques)

### CE3
- `mssili.imane-enseignant@tarl.ma / mssili2025!` (Français)
- `bouzaid.hanae-enseignant@tarl.ma / bouzaid2025!` (Arabe)
- `dreoua.lamia-enseignant@tarl.ma / dreoua2025!` (Mathématiques)

### CE4
- `meliani.hajiba-enseignant@tarl.ma / meliani2025!` (Français)
- `chahidi.mohammed-enseignant@tarl.ma / chahidi2025!` (Arabe)
- `belahcen.rabia-enseignant@tarl.ma / belahcen2025!` (Mathématiques)

### CE5
- `mounir.hassan-enseignant@tarl.ma / mounir2025!` (Français)
- `affane.abdelali-enseignant@tarl.ma / affane2025!` (Arabe)
- `harouch.jalal-enseignant@tarl.ma / harouch2025!` (Mathématiques)

### CE6
- `dib.jalila-enseignant@tarl.ma / dib2025!` (Français)
- `errachidi.hassan-enseignant@tarl.ma / errachidi2025!` (Arabe)
- `bougar.salima-enseignant@tarl.ma / bougar2025!` (Mathématiques)

---

## 📁 FICHIERS CRÉÉS

### Dans `database/`

#### Scripts SQL
- ✅ `verifier-format-enseignants.sql` - Vérification
- ✅ `standardiser-emails-enseignants.sql` - Standardisation
- ✅ `creer-enseignants-standardises.sql` - Création

#### Scripts PowerShell
- ✅ `EXECUTER-verifier-enseignants.ps1` - Vérification (Windows)
- ✅ `EXECUTER-standardiser-enseignants.ps1` - Standardisation (Windows)

#### Documentation
- ✅ `IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md` - Liste complète
- ✅ `README_STANDARDISATION_ENSEIGNANTS.md` - Guide détaillé
- ✅ `RAPPORT_STANDARDISATION_ENSEIGNANTS.md` - Rapport complet
- ✅ `INDEX_STANDARDISATION_ENSEIGNANTS.md` - Index de navigation

---

## 📊 STATISTIQUES

| Catégorie | Nombre |
|-----------|--------|
| Total enseignants | 18 |
| Niveaux couverts | 6 (CE1-CE6) |
| Matières | 3 (Français, Arabe, Maths) |
| Enseignants/niveau | 3 |
| Scripts créés | 5 |
| Documents créés | 4 |

---

## ✅ CHECKLIST

### Avant
- [ ] Backup de la base de données
- [ ] PostgreSQL accessible
- [ ] Droits administrateur

### Pendant
- [ ] Exécuter vérification
- [ ] Exécuter standardisation
- [ ] Vérifier résultat (100%)

### Après
- [ ] Tester connexions
- [ ] Informer enseignants
- [ ] Archiver anciens identifiants

---

## 🔗 DOCUMENTATION COMPLÈTE

Pour plus de détails, consultez :

- **📂 `database/INDEX_STANDARDISATION_ENSEIGNANTS.md`** - Point d'entrée
- **📖 `database/README_STANDARDISATION_ENSEIGNANTS.md`** - Guide complet
- **📊 `RAPPORT_STANDARDISATION_ENSEIGNANTS.md`** - Rapport exécutif

---

## 🎯 OBJECTIF

✅ **100% des enseignants** avec format standardisé :
- Email : `nom.prenom-enseignant@tarl.ma`
- Mot de passe : `nom2025!`

---

*Guide créé le : 15 octobre 2025*
*Statut : ✅ Prêt à l'emploi*


