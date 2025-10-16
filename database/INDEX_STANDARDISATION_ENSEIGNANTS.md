# 📑 INDEX - STANDARDISATION DES IDENTIFIANTS ENSEIGNANTS

## 🎯 Vue d'ensemble

Ce dossier contient tous les fichiers nécessaires pour standardiser les identifiants de connexion des enseignants TARL au format :
- **Email** : `nom.prenom-enseignant@tarl.ma`
- **Mot de passe** : `nom2025!`

---

## 📁 STRUCTURE DES FICHIERS

### 🔍 1. VÉRIFICATION

#### Script SQL
📄 **`verifier-format-enseignants.sql`**
- **Fonction** : Vérifier le format des identifiants actuels
- **Utilisation** : `psql -U postgres -d tarl_users -f verifier-format-enseignants.sql`
- **Résultat** : Rapport détaillé des formats corrects/incorrects

#### Script PowerShell
📄 **`EXECUTER-verifier-enseignants.ps1`**
- **Fonction** : Exécuter la vérification (Windows)
- **Utilisation** : `.\EXECUTER-verifier-enseignants.ps1`
- **Prérequis** : PostgreSQL installé et accessible

---

### 🔧 2. STANDARDISATION

#### Script SQL
📄 **`standardiser-emails-enseignants.sql`**
- **Fonction** : Mettre à jour tous les emails et mots de passe
- **Utilisation** : `psql -U postgres -d tarl_users -f standardiser-emails-enseignants.sql`
- **Actions** :
  - ✅ Mise à jour emails → `nom.prenom-enseignant@tarl.ma`
  - ✅ Mise à jour mots de passe → `nom2025!`
  - ✅ Gestion automatique des doublons
  - ✅ Affichage récapitulatif complet

#### Script PowerShell
📄 **`EXECUTER-standardiser-enseignants.ps1`**
- **Fonction** : Exécuter la standardisation (Windows)
- **Utilisation** : `.\EXECUTER-standardiser-enseignants.ps1`
- **Sécurité** : Demande le mot de passe PostgreSQL

---

### 🆕 3. CRÉATION DE NOUVEAUX ENSEIGNANTS

#### Script SQL
📄 **`creer-enseignants-standardises.sql`**
- **Fonction** : Créer tous les enseignants au format standard
- **Utilisation** : `psql -U postgres -d tarl_users -f creer-enseignants-standardises.sql`
- **Contenu** :
  - 18 enseignants (CE1 à CE6)
  - 3 matières par niveau (Français, Arabe, Mathématiques)
  - Format standardisé appliqué dès la création

---

### 📚 4. DOCUMENTATION

#### Liste des identifiants
📄 **`IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md`**
- **Contenu** : Liste complète des 18 enseignants
- **Organisation** :
  - Par niveau (CE1 à CE6)
  - Par matière
  - Email + mot de passe pour chaque enseignant

#### Guide d'utilisation
📄 **`README_STANDARDISATION_ENSEIGNANTS.md`**
- **Contenu** : Guide complet d'utilisation
- **Sections** :
  - 🎯 Objectif et format requis
  - 🚀 Procédure étape par étape
  - 📝 Liste des enseignants
  - 🛠️ Dépannage
  - 📊 Statistiques

#### Rapport exécutif
📄 **`RAPPORT_STANDARDISATION_ENSEIGNANTS.md`**
- **Contenu** : Rapport complet du projet
- **Sections** :
  - ✅ Résumé exécutif
  - 🔧 Solution implémentée
  - 📚 Enseignants concernés
  - 🔄 Processus de standardisation
  - 📊 Statistiques et métriques

#### Index (ce fichier)
📄 **`INDEX_STANDARDISATION_ENSEIGNANTS.md`**
- **Contenu** : Vue d'ensemble et navigation
- **Fonction** : Point d'entrée pour la documentation

---

## 🚀 DÉMARRAGE RAPIDE

### Option 1 : PowerShell (Windows) - Recommandé

```powershell
# 1. Se placer dans le dossier database
cd database

# 2. Vérifier l'état actuel
.\EXECUTER-verifier-enseignants.ps1

# 3. Standardiser les identifiants
.\EXECUTER-standardiser-enseignants.ps1

# 4. Vérifier le résultat
.\EXECUTER-verifier-enseignants.ps1
```

### Option 2 : psql (Linux/Mac/Ligne de commande)

```bash
# 1. Se placer dans le dossier database
cd database

# 2. Vérifier l'état actuel
psql -U postgres -d tarl_users -f verifier-format-enseignants.sql

# 3. Standardiser les identifiants
psql -U postgres -d tarl_users -f standardiser-emails-enseignants.sql

# 4. Vérifier le résultat
psql -U postgres -d tarl_users -f verifier-format-enseignants.sql
```

---

## 📊 RÉSULTAT ATTENDU

### Avant standardisation
```
❌ loubna.mansouri@tarl.ma
❌ hanane.mani@tarl.ma
❌ salima.bougar@tarl.ma
```

### Après standardisation
```
✅ mansouri.loubna-enseignant@tarl.ma / mansouri2025!
✅ mani.hanane-enseignant@tarl.ma / mani2025!
✅ bougar.salima-enseignant@tarl.ma / bougar2025!
```

---

## 🗂️ ORGANISATION DES FICHIERS

```
database/
│
├── 🔍 VÉRIFICATION
│   ├── verifier-format-enseignants.sql
│   └── EXECUTER-verifier-enseignants.ps1
│
├── 🔧 STANDARDISATION
│   ├── standardiser-emails-enseignants.sql
│   └── EXECUTER-standardiser-enseignants.ps1
│
├── 🆕 CRÉATION
│   └── creer-enseignants-standardises.sql
│
└── 📚 DOCUMENTATION
    ├── IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md
    ├── README_STANDARDISATION_ENSEIGNANTS.md
    ├── RAPPORT_STANDARDISATION_ENSEIGNANTS.md
    └── INDEX_STANDARDISATION_ENSEIGNANTS.md (ce fichier)
```

---

## 📋 CHECKLIST D'UTILISATION

### Avant de commencer
- [ ] Faire un backup de la base de données
- [ ] Vérifier que PostgreSQL est installé
- [ ] Avoir les accès administrateur

### Exécution
- [ ] Exécuter la vérification initiale
- [ ] Noter les enseignants à corriger
- [ ] Exécuter la standardisation
- [ ] Vérifier que 100% sont au bon format

### Après standardisation
- [ ] Tester la connexion de quelques enseignants
- [ ] Informer tous les enseignants
- [ ] Mettre à jour la documentation
- [ ] Archiver les anciens identifiants

---

## 🔗 LIENS RAPIDES

### Scripts principaux
- [Vérifier format](verifier-format-enseignants.sql)
- [Standardiser](standardiser-emails-enseignants.sql)
- [Créer enseignants](creer-enseignants-standardises.sql)

### Documentation
- [Liste identifiants](IDENTIFIANTS_ENSEIGNANTS_STANDARDISES.md)
- [Guide utilisation](README_STANDARDISATION_ENSEIGNANTS.md)
- [Rapport complet](RAPPORT_STANDARDISATION_ENSEIGNANTS.md)

### Scripts PowerShell
- [Vérifier (PS1)](EXECUTER-verifier-enseignants.ps1)
- [Standardiser (PS1)](EXECUTER-standardiser-enseignants.ps1)

---

## 📞 SUPPORT

### En cas de problème

1. **Consulter la documentation**
   - `README_STANDARDISATION_ENSEIGNANTS.md` (section Dépannage)

2. **Vérifier les logs**
   - Examiner la sortie console du script

3. **Vérifier la base de données**
   ```sql
   SELECT * FROM teachers t
   JOIN users u ON t.user_id = u.id
   WHERE u.role = 'TEACHER';
   ```

4. **Contacter le support**
   - Email : support@tarl.ma
   - Documentation : Ce dossier

---

## ✅ STATUT ACTUEL

| Composant | Statut | Note |
|-----------|--------|------|
| Scripts SQL | ✅ Créés | 3 fichiers |
| Scripts PowerShell | ✅ Créés | 2 fichiers |
| Documentation | ✅ Complète | 4 documents |
| Tests | ⏳ À exécuter | Prêts |
| Déploiement | ⏳ En attente | Prêt |

---

## 🎯 OBJECTIF FINAL

**100% des enseignants** avec le format standardisé :
- ✅ Email : `nom.prenom-enseignant@tarl.ma`
- ✅ Mot de passe : `nom2025!`
- ✅ 18 enseignants au total
- ✅ 6 niveaux (CE1 à CE6)
- ✅ 3 matières par niveau

---

*Index créé le : 15 octobre 2025*
*Dernière mise à jour : 15 octobre 2025*
*Statut : ✅ Complet et prêt à l'emploi*


