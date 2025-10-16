# 🔍 Comment Retrouver les Fichiers Archivés

Ce guide vous aide à retrouver rapidement les fichiers qui ont été archivés.

---

## 📂 Structure d'Archive

```
archive/
├── documentation-md/        # Documentation et guides (218 fichiers)
├── scripts-bat-ps1/        # Scripts PowerShell et Batch (61 fichiers)
├── scripts-sql-temp/       # Scripts SQL temporaires (50 fichiers)
├── fichiers-excel/         # Fichiers Excel d'export (85 fichiers)
├── scripts-python-temp/    # Scripts Python temporaires (28 fichiers)
├── fichiers-csv/           # Fichiers CSV d'export (8 fichiers)
├── fichiers-texte/         # Fichiers texte/JSON/HTML (21 fichiers)
├── backups/                # Fichiers de sauvegarde (5 fichiers)
└── tools/                  # Outils et installateurs (1 fichier)
```

---

## 🔎 Recherche Rapide par Type de Fichier

### Je cherche...

#### 📖 **Un guide ou une documentation**
**Emplacement**: `archive/documentation-md/`

Exemples :
- Guides de démarrage → `GUIDE_*.md`, `DEMARRAGE_*.md`
- Documentation API → `API_*.md`, `DOCUMENTATION_*.md`
- Rapports d'analyse → `RAPPORT_*.md`, `ANALYSE_*.md`
- Résumés → `RESUME_*.md`, `RECAPITULATIF_*.md`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\documentation-md\ -Filter "*mot_clé*.md"
```

---

#### 🔧 **Un script PowerShell ou Batch**
**Emplacement**: `archive/scripts-bat-ps1/`

Exemples :
- Scripts de démarrage → `start-*.ps1`, `demarrer-*.bat`
- Scripts de diagnostic → `diagnostic-*.ps1`, `verifier-*.ps1`
- Scripts de test → `test-*.ps1`, `tester-*.bat`
- Scripts d'import → `importer-*.ps1`, `import-*.bat`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\scripts-bat-ps1\ -Filter "*mot_clé*"
```

---

#### 💾 **Un script SQL**
**Emplacement**: `archive/scripts-sql-temp/`

Exemples :
- Scripts de migration → `migration_*.sql`
- Scripts d'import élèves → `import_students*.sql`
- Scripts d'import tests → `import_tests_*.sql`
- Scripts de mise à jour → `update_*.sql`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\scripts-sql-temp\ -Filter "*.sql"
```

---

#### 📊 **Des identifiants élèves ou données Excel**
**Emplacement**: `archive/fichiers-excel/`

Exemples :
- Identifiants par classe → `IDENTIFIANTS_*APG-*.xlsx`
- Codes de connexion → `CODES_CONNEXION_*.xlsx`
- Statistiques → `STATISTIQUES_*.xlsx`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\fichiers-excel\ -Filter "IDENTIFIANTS_*.xlsx"
```

---

#### 🐍 **Un script Python**
**Emplacement**: `archive/scripts-python-temp/`

Exemples :
- Scripts d'export → `export_*.py`
- Scripts d'extraction → `extract_*.py`
- Scripts de mise à jour → `update_*.py`
- Scripts de génération → `generate_*.py`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\scripts-python-temp\ -Filter "*.py"
```

---

#### 📄 **Des données CSV**
**Emplacement**: `archive/fichiers-csv/`

Exemples :
- Données étudiants → `students_*.csv`, `donnees_*.csv`
- Affectations → `affectations_*.csv`
- Équipes → `equipes_*.csv`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\fichiers-csv\ -Filter "*.csv"
```

---

#### 💾 **Une sauvegarde**
**Emplacement**: `archive/backups/`

Exemples :
- Sauvegardes SQL → `backup_*.sql`
- Backups PostgreSQL → `*.backup`

**Commande PowerShell** :
```powershell
Get-ChildItem -Path archive\backups\
```

---

## 🔍 Recherche par Contenu

### Rechercher dans tous les fichiers Markdown

```powershell
Get-ChildItem -Path archive\documentation-md\ -Filter "*.md" -Recurse | 
    Select-String -Pattern "mot_clé_recherché"
```

### Rechercher dans tous les scripts SQL

```powershell
Get-ChildItem -Path archive\scripts-sql-temp\ -Filter "*.sql" -Recurse | 
    Select-String -Pattern "nom_table"
```

### Rechercher dans tous les scripts PowerShell

```powershell
Get-ChildItem -Path archive\scripts-bat-ps1\ -Filter "*.ps1" -Recurse | 
    Select-String -Pattern "fonction_recherchée"
```

---

## 📋 Index des Fichiers Importants

### Documentation Clés

| Fichier | Contenu | Emplacement |
|---------|---------|-------------|
| `GUIDE_RAPIDE_BASES_DONNEES.md` | Guide des bases de données | `archive/documentation-md/` |
| `GUIDE_RAPIDE_TESTS_TARL.md` | Guide des tests TARL | `archive/documentation-md/` |
| `CAHIER_DES_CHARGES_COMPLET.md` | Cahier des charges | `archive/documentation-md/` |
| `ARCHITECTURE_PLATEFORME_INTELLIGENTE_TARL.md` | Architecture du système | `archive/documentation-md/` |

### Scripts Utiles

| Fichier | Fonction | Emplacement |
|---------|----------|-------------|
| `demarrer-plateforme.ps1` | Démarrage de la plateforme | `archive/scripts-bat-ps1/` |
| `verifier-bases-donnees.ps1` | Vérification des BDD | `archive/scripts-bat-ps1/` |
| `importer-tous-tests-tarl.ps1` | Import des tests TARL | `archive/scripts-bat-ps1/` |

### Scripts SQL Importants

| Fichier | Fonction | Emplacement |
|---------|----------|-------------|
| `import_students_final.sql` | Import final des étudiants | `archive/scripts-sql-temp/` |
| `initialiser_equipes_pedagogiques.sql` | Initialisation des équipes | `archive/scripts-sql-temp/` |
| `migration_nouvelle_structure_tarl.sql` | Migration structure TARL | `archive/scripts-sql-temp/` |

---

## 💡 Astuces

### 1. Ouvrir un dossier d'archive dans l'explorateur

```powershell
explorer archive\documentation-md\
```

### 2. Lister tous les fichiers d'un type dans l'archive

```powershell
# Tous les fichiers Markdown
Get-ChildItem -Path archive\ -Filter "*.md" -Recurse

# Tous les fichiers SQL
Get-ChildItem -Path archive\ -Filter "*.sql" -Recurse

# Tous les fichiers Excel
Get-ChildItem -Path archive\ -Filter "*.xlsx" -Recurse
```

### 3. Compter les fichiers par catégorie

```powershell
# Nombre de fichiers MD
(Get-ChildItem -Path archive\documentation-md\ -File).Count

# Nombre de scripts PS1
(Get-ChildItem -Path archive\scripts-bat-ps1\ -Filter "*.ps1").Count

# Nombre de fichiers SQL
(Get-ChildItem -Path archive\scripts-sql-temp\ -Filter "*.sql").Count
```

### 4. Récupérer un fichier archivé

```powershell
# Copier un fichier vers la racine
Copy-Item -Path "archive\documentation-md\GUIDE_*.md" -Destination .

# Déplacer un fichier vers la racine
Move-Item -Path "archive\scripts-bat-ps1\script.ps1" -Destination .
```

---

## ⚠️ Bonnes Pratiques

1. **Ne pas modifier directement les fichiers dans l'archive**
   - Copier le fichier avant de le modifier
   - Si modifications nécessaires, créer une nouvelle version

2. **Ne pas supprimer de fichiers de l'archive sans raison**
   - L'archive préserve l'historique du projet
   - En cas de doute, consulter `RAPPORT_ARCHIVAGE.md`

3. **Ajouter de nouveaux fichiers à l'archive**
   - Utiliser la même structure de dossiers
   - Suivre la convention de nommage existante

---

## 📞 Besoin d'Aide ?

Si vous ne trouvez pas ce que vous cherchez :

1. Consultez `RAPPORT_ARCHIVAGE.md` pour la liste complète
2. Utilisez la recherche Windows dans le dossier `archive/`
3. Utilisez les commandes PowerShell ci-dessus pour rechercher par nom ou contenu

---

*Guide créé le 14 octobre 2025*

