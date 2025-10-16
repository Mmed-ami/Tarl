# 📦 Archive du Projet Plateforme TARL

**Date d'archivage**: 14 octobre 2025  
**Fichiers archivés**: 437

---

## 📋 Qu'est-ce que ce dossier ?

Ce dossier contient tous les fichiers temporaires, scripts de migration, documentation de développement et fichiers de données qui ont été créés pendant le développement du projet mais qui ne sont plus nécessaires dans le répertoire racine actif.

**Ces fichiers ne sont PAS supprimés** - ils sont organisés et archivés pour référence future.

---

## 📂 Structure

```
archive/
├── documentation-md/        # 218 fichiers - Documentation et guides
├── scripts-bat-ps1/        #  61 fichiers - Scripts PowerShell/Batch
├── scripts-sql-temp/       #  50 fichiers - Scripts SQL temporaires
├── fichiers-excel/         #  85 fichiers - Fichiers Excel d'export
├── scripts-python-temp/    #  28 fichiers - Scripts Python temporaires
├── fichiers-csv/           #   8 fichiers - Fichiers CSV d'export
├── fichiers-texte/         #  21 fichiers - Fichiers texte/JSON/HTML
├── backups/                #   5 fichiers - Sauvegardes
└── tools/                  #   1 fichier  - Outils et installateurs
```

---

## 🔍 Comment Utiliser

### Rechercher un fichier

Consultez le fichier **`COMMENT_RETROUVER_FICHIERS.md`** pour :
- Trouver un fichier par type
- Rechercher dans le contenu
- Commandes PowerShell utiles

### Restaurer un fichier

```powershell
# Copier un fichier vers la racine
Copy-Item -Path "archive/chemin/fichier" -Destination ../

# Déplacer un fichier vers la racine
Move-Item -Path "archive/chemin/fichier" -Destination ../
```

---

## 📊 Contenu par Catégorie

### 📖 Documentation (218 fichiers)
- Rapports d'analyse et d'implémentation
- Guides de configuration et de tests
- Documentation API et architecture
- Résumés et récapitulatifs

### 🔧 Scripts PowerShell/Batch (61 fichiers)
- Scripts de démarrage et initialisation
- Scripts de diagnostic et vérification
- Scripts d'import/export
- Scripts de test

### 💾 Scripts SQL (50 fichiers)
- Migrations de bases de données
- Scripts d'importation de données
- Scripts de création/modification de tables
- Requêtes utiles

### 📊 Fichiers Excel (85 fichiers)
- Identifiants élèves par classe (75 fichiers)
- Codes de connexion
- Statistiques et données complètes

### 🐍 Scripts Python (28 fichiers)
- Scripts d'export et conversion
- Scripts d'extraction de données
- Scripts d'analyse
- Scripts de mise à jour

### 📄 Autres Fichiers (39 fichiers)
- CSV : Données étudiants, affectations
- JSON : Données temporaires
- TXT : Rapports, structures
- Backups : Sauvegardes SQL
- Tools : Installateurs

---

## 📝 Documentation Importante

### Dans ce dossier
- **`COMMENT_RETROUVER_FICHIERS.md`** - Guide de recherche détaillé
- **`documentation-ancienne/`** - Documentation historique supplémentaire

### À la racine du projet
- **`RAPPORT_ARCHIVAGE.md`** - Rapport complet de l'archivage
- **`README.md`** - Documentation principale du projet

---

## ⚠️ Important

### À Faire ✅
- Consulter ces fichiers pour référence
- Copier les fichiers nécessaires avant modification
- Maintenir l'organisation en cas d'ajout

### À Ne Pas Faire ❌
- Modifier directement les fichiers archivés
- Supprimer des fichiers sans consultation
- Ajouter de nouveaux fichiers temporaires ici sans organisation

---

## 🎯 Pourquoi ces fichiers ont été archivés ?

### Objectifs de l'archivage
1. **Nettoyer le répertoire racine** - Faciliter la navigation
2. **Organiser les fichiers** - Structure claire et logique
3. **Préserver l'historique** - Garder la trace du développement
4. **Améliorer la maintenabilité** - Séparation code actif/archives

### Bénéfices
- ✅ Structure propre et professionnelle
- ✅ Navigation simplifiée dans le projet
- ✅ ~42 MB libérés dans la racine
- ✅ Historique de développement intact
- ✅ Prêt pour le contrôle de version

---

## 📚 Ressources

- **Rapport d'archivage complet** : `../RAPPORT_ARCHIVAGE.md`
- **Guide de recherche** : `COMMENT_RETROUVER_FICHIERS.md`
- **Documentation active** : `../docs/`
- **Scripts actifs** : `../scripts/`

---

## 📞 Questions ?

Pour toute question sur l'utilisation de l'archive ou pour retrouver un fichier spécifique :

1. Consultez `COMMENT_RETROUVER_FICHIERS.md`
2. Consultez `RAPPORT_ARCHIVAGE.md` à la racine
3. Utilisez la recherche Windows dans ce dossier

---

*Archive créée automatiquement le 14 octobre 2025*  
*Total : 437 fichiers organisés et préservés*

