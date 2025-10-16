# 🚀 GUIDE COMPLET : CONVERSION MARKDOWN → WORD

## Rapport PFE Plateforme TARL - Version Finale 2025

---

## 📋 Vue d'Ensemble

Ce guide vous accompagne pas à pas dans la conversion de votre rapport PFE (format Markdown) vers un document Word professionnel prêt pour l'impression et la soumission.

**Durée estimée:** 4-6 heures (selon personnalisation)

**Prérequis:**
- Rapport Markdown complet (tous les chapitres)
- Pandoc installé
- Microsoft Word ou LibreOffice Writer
- Python 3.8+ (pour scripts automatisés)

---

## 🎯 Méthode Recommandée : Pandoc + Post-Processing

### Pourquoi Pandoc ?

✅ **Avantages:**
- Conversion automatique Markdown → DOCX
- Préservation de la structure (titres, listes, tableaux)
- Support des métadonnées
- Scripts personnalisables
- Gratuit et open-source

✅ **Résultat:**
- Document Word structuré
- Table des matières automatique
- Numérotation cohérente
- Styles appliqués

---

## 📥 Étape 1: Installation des Outils

### A. Installer Pandoc

**Windows:**
```powershell
# Via Chocolatey
choco install pandoc

# Ou téléchargement direct:
# https://pandoc.org/installing.html
```

**macOS:**
```bash
brew install pandoc
```

**Linux:**
```bash
sudo apt-get install pandoc
# ou
sudo dnf install pandoc
```

**Vérification:**
```bash
pandoc --version
# Doit afficher: pandoc 3.x ou supérieur
```

### B. Installer Python (si scripts automatisés)

```bash
# Vérifier Python
python --version  # ou python3 --version

# Installer packages nécessaires
pip install python-docx
pip install markdown
```

---

## 📂 Étape 2: Organisation des Fichiers

### A. Structure Recommandée

```
rapport_pfe/
├── source/                          # Fichiers Markdown sources
│   ├── 00_PAGES_PRELIMINAIRES.md
│   ├── 00_INTRODUCTION_GENERALE.md
│   ├── 01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md
│   ├── 02_CHAPITRE_2_ETAT_DE_LART.md
│   ├── 03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE_V2.md  ← Version finale
│   ├── 04_CHAPITRE_4_REALISATION.md
│   ├── 04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md
│   ├── 05_CONCLUSION_GENERALE.md
│   └── 06_ANNEXES.md
│
├── images/                          # Figures et diagrammes
│   ├── figure_1_1_structure_educative.png
│   ├── figure_3_1_architecture_microservices.png
│   ├── figure_3_2_kmeans_clusters.png
│   └── ...
│
├── templates/                       # Templates Word
│   ├── template_universite.docx
│   └── reference.docx
│
├── output/                          # Documents générés
│   ├── chapitres/                   # Par chapitre
│   └── RAPPORT_COMPLET_FINAL.docx   # Document final
│
└── scripts/                         # Scripts de conversion
    ├── convert_all.py
    ├── convert_chapter.sh
    └── merge_docx.py
```

### B. Créer les Dossiers

```powershell
# PowerShell
New-Item -ItemType Directory -Path "rapport_pfe\images"
New-Item -ItemType Directory -Path "rapport_pfe\templates"
New-Item -ItemType Directory -Path "rapport_pfe\output\chapitres"
New-Item -ItemType Directory -Path "rapport_pfe\scripts"
```

```bash
# Bash
mkdir -p rapport_pfe/{images,templates,output/chapitres,scripts}
```

---

## 🔧 Étape 3: Préparation des Fichiers Markdown

### A. Nettoyage et Standardisation

**1. Vérifier les Titres (Headings)**

Les titres doivent suivre une hiérarchie correcte:
```markdown
# Titre Niveau 1 (Chapitre)
## Titre Niveau 2 (Section)
### Titre Niveau 3 (Sous-section)
#### Titre Niveau 4 (Paragraphe)
```

**2. Corriger les Tableaux**

Pandoc supporte les tableaux Markdown:
```markdown
| Colonne 1 | Colonne 2 | Colonne 3 |
|-----------|-----------|-----------|
| Donnée 1  | Donnée 2  | Donnée 3  |
```

**3. Images et Figures**

Format standard:
```markdown
![Description de la figure](images/figure_3_1_architecture.png)
```

Ou avec légende:
```markdown
![Figure 3.1: Architecture Microservices](images/figure_3_1.png)
```

**4. Blocs de Code**

Utiliser les balises de code avec langage:
````markdown
```java
@Service
public class TestService {
    // Code Java
}
```

```python
def create_groups(students, k=3):
    # Code Python
    pass
```

```sql
SELECT * FROM placement_tests
WHERE level = 'CE3';
```
````

### B. Ajouter les Métadonnées YAML (En-tête)

**Créer un fichier `metadata.yaml`:**

```yaml
---
title: "Conception et Développement d'une Plateforme Cloud d'Enseignement Adaptatif basée sur la Méthode TARL et l'Intelligence Artificielle"
subtitle: "Application à l'Enseignement Primaire Marocain (Mathématiques CE1-CE6)"
author: "[Votre Prénom NOM]"
date: "Année Universitaire 2024-2025"
institution: "[Nom de l'Université]"
faculty: "[Faculté / École]"
program: "Master Informatique Appliquée Offshoring"
supervisor: "Pr. [Nom de l'Encadrant Académique]"
keywords: ["TARL", "Intelligence Artificielle", "K-Means", "Microservices", "Redis", "Spring Boot", "React", "EdTech"]
lang: fr-FR
toc: true
toc-depth: 3
numbersections: true
documentclass: report
geometry: "left=3cm,right=2.5cm,top=2.5cm,bottom=2.5cm"
fontsize: 12pt
linestretch: 1.5
papersize: a4
---
```

---

## 🎨 Étape 4: Création du Template Word

### A. Template de Base

**1. Ouvrir Word**

**2. Configurer les Styles**

| Style | Police | Taille | Couleur | Espacement |
|-------|--------|--------|---------|------------|
| Titre (Heading 1) | Arial Bold | 18pt | Bleu foncé (#003366) | Avant: 24pt, Après: 12pt |
| Titre 2 (Heading 2) | Arial Bold | 16pt | Bleu (#0066CC) | Avant: 18pt, Après: 10pt |
| Titre 3 (Heading 3) | Arial | 14pt | Noir | Avant: 12pt, Après: 8pt |
| Normal (Paragraph) | Times New Roman | 12pt | Noir | Interligne: 1.5, Justifié |
| Code | Courier New | 10pt | #333333 | Fond gris clair |

**3. Configurer la Page**

```
Marges:
  - Gauche: 3 cm (reliure)
  - Droite: 2.5 cm
  - Haut: 2.5 cm
  - Bas: 2.5 cm

Orientation: Portrait
Papier: A4 (21 × 29.7 cm)
Interligne: 1.5
Police: Times New Roman 12pt
Justification: Justifiée
```

**4. En-têtes et Pieds de Page**

```
En-tête (pages paires):
  [Chapitre X - Titre du Chapitre]                    [Page X]

En-tête (pages impaires):
  [Page X]                    [Nom de l'Étudiant - PFE 2024-2025]

Pied de page:
  Plateforme TARL - Master Informatique Appliquée Offshoring
```

**5. Sauvegarder comme Template**

- **Fichier** → **Enregistrer sous**
- Nom: `template_pfe_tarl.docx`
- Emplacement: `rapport_pfe/templates/`

### B. Template avec Logo Université

```markdown
<!-- En-tête du document -->
┌─────────────────────────────────────────┐
│  [LOGO UNIVERSITÉ]     [LOGO FACULTÉ]   │
│                                         │
│         UNIVERSITÉ [NOM]                │
│      FACULTÉ [NOM]                      │
│                                         │
│    MASTER INFORMATIQUE APPLIQUÉE        │
│           OFFSHORING                    │
└─────────────────────────────────────────┘
```

---

## 🚀 Étape 5: Conversion avec Pandoc

### A. Conversion d'un Chapitre Unique

**Commande de base:**
```bash
pandoc \
  03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE_V2.md \
  -o output/chapitres/Chapitre_3_Conception.docx \
  --reference-doc=templates/template_pfe_tarl.docx \
  --toc \
  --number-sections \
  --highlight-style=tango
```

**Explications:**
- `--reference-doc`: Applique le template Word
- `--toc`: Génère une table des matières
- `--number-sections`: Numérotation automatique (1.1, 1.2, etc.)
- `--highlight-style`: Style de coloration syntaxique pour le code

### B. Conversion du Rapport Complet

**Option 1: Fusionner puis Convertir**

```bash
# Fusionner tous les chapitres
cat \
  00_PAGES_PRELIMINAIRES.md \
  00_INTRODUCTION_GENERALE.md \
  01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md \
  02_CHAPITRE_2_ETAT_DE_LART.md \
  03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE_V2.md \
  04_CHAPITRE_4_REALISATION.md \
  04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md \
  05_CONCLUSION_GENERALE.md \
  06_ANNEXES.md \
  > RAPPORT_COMPLET.md

# Convertir
pandoc \
  metadata.yaml \
  RAPPORT_COMPLET.md \
  -o output/RAPPORT_COMPLET_FINAL.docx \
  --reference-doc=templates/template_pfe_tarl.docx \
  --toc \
  --toc-depth=3 \
  --number-sections \
  --highlight-style=tango \
  --filter pandoc-crossref  # Pour références croisées
```

**Option 2: Script PowerShell Automatisé**

Créer `scripts/convert_all.ps1`:

```powershell
# Script de conversion automatique
param(
    [string]$OutputDir = "output",
    [string]$TemplateDoc = "templates/template_pfe_tarl.docx"
)

Write-Host "🚀 Conversion du Rapport PFE en cours..." -ForegroundColor Green

# Liste des chapitres dans l'ordre
$chapters = @(
    "00_PAGES_PRELIMINAIRES.md",
    "00_INTRODUCTION_GENERALE.md",
    "01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md",
    "02_CHAPITRE_2_ETAT_DE_LART.md",
    "03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE_V2.md",
    "04_CHAPITRE_4_REALISATION.md",
    "04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md",
    "05_CONCLUSION_GENERALE.md",
    "06_ANNEXES.md"
)

# Fusionner les chapitres
$mergedContent = ""
foreach ($chapter in $chapters) {
    Write-Host "📄 Traitement: $chapter" -ForegroundColor Cyan
    
    if (Test-Path $chapter) {
        $mergedContent += Get-Content $chapter -Raw
        $mergedContent += "`n`n"
    } else {
        Write-Warning "⚠️  Fichier non trouvé: $chapter"
    }
}

# Sauvegarder le fichier fusionné
$mergedFile = "RAPPORT_COMPLET_MERGED.md"
$mergedContent | Out-File -FilePath $mergedFile -Encoding UTF8

Write-Host "✅ Fusion terminée: $mergedFile" -ForegroundColor Green

# Conversion Pandoc
Write-Host "🔄 Conversion Pandoc en cours..." -ForegroundColor Cyan

$outputFile = "$OutputDir/RAPPORT_COMPLET_FINAL.docx"

pandoc `
    metadata.yaml `
    $mergedFile `
    -o $outputFile `
    --reference-doc=$TemplateDoc `
    --toc `
    --toc-depth=3 `
    --number-sections `
    --highlight-style=tango `
    --verbose

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Conversion réussie!" -ForegroundColor Green
    Write-Host "📁 Fichier généré: $outputFile" -ForegroundColor Yellow
    
    # Ouvrir automatiquement
    Start-Process $outputFile
} else {
    Write-Host "❌ Erreur lors de la conversion" -ForegroundColor Red
    exit 1
}

# Nettoyage
Remove-Item $mergedFile
```

**Exécution:**
```powershell
cd rapport_pfe
.\scripts\convert_all.ps1
```

### C. Conversion Chapitre par Chapitre

**Script Python `scripts/convert_all.py`:**

```python
#!/usr/bin/env python3
"""
Script de conversion Markdown → Word par chapitre
Usage: python convert_all.py
"""

import subprocess
import os
from pathlib import Path

# Configuration
TEMPLATE_DOC = "templates/template_pfe_tarl.docx"
OUTPUT_DIR = "output/chapitres"
METADATA_FILE = "metadata.yaml"

# Liste des chapitres
CHAPTERS = [
    ("00_PAGES_PRELIMINAIRES.md", "00_Pages_Preliminaires.docx"),
    ("00_INTRODUCTION_GENERALE.md", "01_Introduction_Generale.docx"),
    ("01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md", "02_Chapitre_1_Contexte.docx"),
    ("02_CHAPITRE_2_ETAT_DE_LART.md", "03_Chapitre_2_Etat_de_lArt.docx"),
    ("03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE_V2.md", "04_Chapitre_3_Conception.docx"),
    ("04_CHAPITRE_4_REALISATION.md", "05_Chapitre_4_Realisation.docx"),
    ("04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md", "06_Chapitre_4_Tests.docx"),
    ("05_CONCLUSION_GENERALE.md", "07_Conclusion_Generale.docx"),
    ("06_ANNEXES.md", "08_Annexes.docx"),
]

def convert_chapter(input_file, output_file):
    """Convertit un chapitre Markdown en Word"""
    print(f"🔄 Conversion: {input_file} → {output_file}")
    
    if not os.path.exists(input_file):
        print(f"⚠️  Fichier non trouvé: {input_file}")
        return False
    
    cmd = [
        "pandoc",
        input_file,
        "-o", os.path.join(OUTPUT_DIR, output_file),
        f"--reference-doc={TEMPLATE_DOC}",
        "--number-sections",
        "--highlight-style=tango",
    ]
    
    try:
        subprocess.run(cmd, check=True)
        print(f"✅ {output_file} créé avec succès!")
        return True
    except subprocess.CalledProcessError as e:
        print(f"❌ Erreur: {e}")
        return False

def main():
    print("🚀 Conversion du Rapport PFE - Chapitre par Chapitre\n")
    
    # Créer le dossier de sortie
    Path(OUTPUT_DIR).mkdir(parents=True, exist_ok=True)
    
    # Convertir chaque chapitre
    success_count = 0
    for input_file, output_file in CHAPTERS:
        if convert_chapter(input_file, output_file):
            success_count += 1
        print()
    
    print(f"📊 Résumé: {success_count}/{len(CHAPTERS)} chapitres convertis avec succès")
    
    if success_count == len(CHAPTERS):
        print("\n✅ Tous les chapitres ont été convertis!")
        print(f"📁 Fichiers disponibles dans: {OUTPUT_DIR}/")
    else:
        print("\n⚠️  Certains chapitres n'ont pas pu être convertis. Vérifiez les erreurs ci-dessus.")

if __name__ == "__main__":
    main()
```

**Exécution:**
```bash
cd rapport_pfe
python scripts/convert_all.py
```

---

## 🎨 Étape 6: Post-Processing dans Word

### A. Ouvrir le Document Généré

```
Fichier: output/RAPPORT_COMPLET_FINAL.docx
```

### B. Vérifications et Ajustements

**1. Table des Matières**

```
- Insertion → Table des Matières → Automatique
- Clic droit sur la table → Mettre à jour le champ
- Options: Afficher 3 niveaux (Heading 1, 2, 3)
```

**2. Numérotation des Pages**

```
Pages Préliminaires (i, ii, iii, ...):
  - Insertion → Numéro de page → Format
  - Format: i, ii, iii (chiffres romains minuscules)
  - Commencer à: i

Corps du Rapport (1, 2, 3, ...):
  - Saut de section après les pages préliminaires
  - Format: 1, 2, 3 (chiffres arabes)
  - Commencer à: 1
```

**3. En-Têtes et Pieds de Page**

```
- Insertion → En-tête → Modifier
- Activer "Première page différente"
- Activer "Pages paires et impaires différentes"
- Ajouter le titre du chapitre (Field: StyleRef Heading 1)
```

**4. Liste des Figures**

```
- Références → Insérer une table des illustrations
- Type: Figures
- Format: À partir du modèle
```

**5. Liste des Tableaux**

```
- Références → Insérer une table des illustrations
- Type: Tableaux
- Format: À partir du modèle
```

### C. Insertion des Figures

**1. Remplacer les Placeholders**

Rechercher toutes les occurrences de `![Figure X.X: ...]` et remplacer par les vraies images:

```
- Supprimer le texte Markdown
- Insertion → Image → Depuis un fichier
- Sélectionner l'image dans images/
- Ajouter la légende:
  - Références → Insérer une légende
  - Type: Figure
  - Position: Sous l'élément sélectionné
```

**2. Format des Figures**

```
Largeur: 15 cm (max)
Hauteur: Automatique
Alignement: Centré
Habillage du texte: Haut et bas
Légende: Figure X.X - Description
```

### D. Blocs de Code

**1. Formater le Code**

```
Style personnalisé "Code":
  - Police: Courier New 10pt
  - Couleur: #333333
  - Fond: Gris clair (#F5F5F5)
  - Bordure: 1pt gris (#CCCCCC)
  - Espacement: 6pt avant/après
```

**2. Coloration Syntaxique (optionnel)**

Si la coloration Pandoc ne suffit pas, installer l'extension **Syntax Highlight** pour Word.

---

## 🔍 Étape 7: Révision et Qualité

### A. Checklist de Révision

```markdown
### Contenu

- [ ] Tous les chapitres présents
- [ ] Numérotation cohérente (1.1, 1.2, etc.)
- [ ] Table des matières complète et à jour
- [ ] Liste des figures complète
- [ ] Liste des tableaux complète
- [ ] Bibliographie formatée correctement

### Mise en Forme

- [ ] Styles appliqués uniformément
- [ ] Polices cohérentes (Times New Roman 12pt)
- [ ] Interligne 1.5 partout
- [ ] Marges correctes (gauche 3cm, autres 2.5cm)
- [ ] Numérotation des pages (romains → arabes)
- [ ] En-têtes et pieds de page corrects

### Figures et Tableaux

- [ ] Toutes les figures insérées
- [ ] Toutes les figures légendées (Figure X.X: ...)
- [ ] Tous les tableaux formatés
- [ ] Références croisées fonctionnelles

### Code et Technique

- [ ] Blocs de code formatés (Courier New, fond gris)
- [ ] Coloration syntaxique visible
- [ ] Indentation préservée
- [ ] Extraits de code lisibles

### Qualité Linguistique

- [ ] Orthographe vérifiée (F7 dans Word)
- [ ] Grammaire corrigée
- [ ] Terminologie cohérente
- [ ] Pas de fautes de frappe

### Conformité Académique

- [ ] Page de garde conforme
- [ ] Dédicace et remerciements
- [ ] Résumé/Abstract
- [ ] Liste des acronymes
- [ ] Bibliographie complète (25+ références)
```

### B. Outils de Révision

**1. Correcteur Orthographique Word**

```
Révision → Orthographe et grammaire (F7)
```

**2. Lecture de Révision**

```
Révision → Lire à haute voix
```

**3. Recherche de Doublons**

```powershell
# Script PowerShell pour trouver les mots répétés
Get-Content RAPPORT_COMPLET_FINAL.docx | 
    Select-String -Pattern '\b(\w+)\s+\1\b' -AllMatches
```

**4. Vérification des Références Croisées**

```
- Ctrl+F → Rechercher "voir section"
- Vérifier que toutes les références sont cliquables
- Mettre à jour tous les champs (Ctrl+A puis F9)
```

---

## 📤 Étape 8: Export Final

### A. Générer le PDF

**Option 1: Depuis Word**

```
Fichier → Enregistrer sous → PDF
Options:
  - Qualité: Standard (impression)
  - Inclure: Propriétés du document
  - Options PDF: PDF/A (archivage)
```

**Option 2: Pandoc Direct**

```bash
pandoc \
  RAPPORT_COMPLET.md \
  -o RAPPORT_COMPLET_FINAL.pdf \
  --pdf-engine=xelatex \
  --toc \
  --number-sections \
  --highlight-style=tango \
  --variable mainfont="Times New Roman" \
  --variable fontsize=12pt \
  --variable geometry:margin=2.5cm \
  --variable linestretch=1.5
```

### B. Compression du PDF (si trop volumineux)

```bash
# Ghostscript (compression)
gs -sDEVICE=pdfwrite \
   -dCompatibilityLevel=1.4 \
   -dPDFSETTINGS=/printer \
   -dNOPAUSE -dQUIET -dBATCH \
   -sOutputFile=RAPPORT_COMPLET_FINAL_COMPRESSED.pdf \
   RAPPORT_COMPLET_FINAL.pdf
```

### C. Vérifications Finales PDF

```markdown
- [ ] Toutes les pages présentes
- [ ] Liens hypertexte fonctionnels (table des matières)
- [ ] Figures visibles et nettes
- [ ] Pas de pages blanches indésirables
- [ ] Taille < 20 Mo
- [ ] Métadonnées correctes (titre, auteur)
```

---

## 🎓 Étape 9: Préparation pour l'Impression

### A. Paramètres d'Impression

```
Type: Recto-verso (reliure gauche)
Papier: A4 (80g)
Couleur: Couleur (pour figures et diagrammes)
Reliure: Spirale ou Thermocollée
Couverture: Transparente (avant) + Carton (arrière)
Nombre d'exemplaires: 3-4 (selon université)
```

### B. Checklist Avant Impression

```markdown
- [ ] Document relu et validé par l'encadrant
- [ ] Toutes les corrections apportées
- [ ] Version finale exportée en PDF
- [ ] Nom du fichier: PFE_[NOM]_[Année]_TARL_Platform.pdf
- [ ] Backup sauvegardé (cloud + USB)
```

### C. Services d'Impression Recommandés

```
Imprimeries Universitaires:
  - Généralement moins chères
  - Habituées aux formats académiques
  - Délai: 24-48h

Imprimeries Professionnelles:
  - Qualité supérieure
  - Options de reliure variées
  - Délai: 1-3 jours

Impression en Ligne:
  - Pratique
  - Livraison à domicile
  - Comparer les prix
```

---

## 🤖 Étape 10: Scripts Avancés (Optionnel)

### A. Script de Fusion et Conversion Complet

**`scripts/generate_report.py`:**

```python
#!/usr/bin/env python3
"""
Script complet de génération du rapport PFE
Fonctionnalités:
  - Fusion des chapitres Markdown
  - Conversion Pandoc → DOCX + PDF
  - Post-processing automatique
  - Vérifications de qualité
"""

import os
import sys
import subprocess
import shutil
from pathlib import Path
from datetime import datetime

class ReportGenerator:
    def __init__(self):
        self.chapters = [
            "00_PAGES_PRELIMINAIRES.md",
            "00_INTRODUCTION_GENERALE.md",
            "01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md",
            "02_CHAPITRE_2_ETAT_DE_LART.md",
            "03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE_V2.md",
            "04_CHAPITRE_4_REALISATION.md",
            "04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md",
            "05_CONCLUSION_GENERALE.md",
            "06_ANNEXES.md",
        ]
        
        self.template_doc = "templates/template_pfe_tarl.docx"
        self.output_dir = Path("output")
        self.merged_file = "RAPPORT_COMPLET_MERGED.md"
        self.final_docx = self.output_dir / "RAPPORT_COMPLET_FINAL.docx"
        self.final_pdf = self.output_dir / "RAPPORT_COMPLET_FINAL.pdf"
    
    def check_prerequisites(self):
        """Vérifie que tous les outils sont installés"""
        print("🔍 Vérification des prérequis...")
        
        # Vérifier Pandoc
        try:
            result = subprocess.run(["pandoc", "--version"], 
                                    capture_output=True, text=True)
            print(f"✅ Pandoc installé: {result.stdout.splitlines()[0]}")
        except FileNotFoundError:
            print("❌ Pandoc non trouvé. Installez-le: https://pandoc.org/")
            sys.exit(1)
        
        # Vérifier les chapitres
        missing = [ch for ch in self.chapters if not os.path.exists(ch)]
        if missing:
            print(f"⚠️  Fichiers manquants: {missing}")
            return False
        
        print(f"✅ Tous les {len(self.chapters)} chapitres trouvés")
        
        # Vérifier le template
        if not os.path.exists(self.template_doc):
            print(f"⚠️  Template non trouvé: {self.template_doc}")
            return False
        
        print(f"✅ Template trouvé: {self.template_doc}")
        
        return True
    
    def merge_chapters(self):
        """Fusionne tous les chapitres Markdown"""
        print("\n📄 Fusion des chapitres...")
        
        merged_content = []
        
        for chapter in self.chapters:
            print(f"  - {chapter}")
            with open(chapter, 'r', encoding='utf-8') as f:
                content = f.read()
                merged_content.append(content)
                merged_content.append("\n\n")
        
        # Sauvegarder
        with open(self.merged_file, 'w', encoding='utf-8') as f:
            f.write(''.join(merged_content))
        
        print(f"✅ Fusion terminée: {self.merged_file}")
        return True
    
    def convert_to_docx(self):
        """Conversion Markdown → DOCX"""
        print("\n🔄 Conversion vers DOCX...")
        
        cmd = [
            "pandoc",
            self.merged_file,
            "-o", str(self.final_docx),
            f"--reference-doc={self.template_doc}",
            "--toc",
            "--toc-depth=3",
            "--number-sections",
            "--highlight-style=tango",
        ]
        
        try:
            subprocess.run(cmd, check=True)
            print(f"✅ DOCX créé: {self.final_docx}")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Erreur Pandoc: {e}")
            return False
    
    def convert_to_pdf(self):
        """Conversion Markdown → PDF"""
        print("\n🔄 Conversion vers PDF...")
        
        cmd = [
            "pandoc",
            self.merged_file,
            "-o", str(self.final_pdf),
            "--pdf-engine=xelatex",
            "--toc",
            "--toc-depth=3",
            "--number-sections",
            "--highlight-style=tango",
            "--variable", "mainfont=Times New Roman",
            "--variable", "fontsize=12pt",
            "--variable", "geometry:margin=2.5cm",
            "--variable", "linestretch=1.5",
        ]
        
        try:
            subprocess.run(cmd, check=True)
            print(f"✅ PDF créé: {self.final_pdf}")
            return True
        except subprocess.CalledProcessError as e:
            print(f"❌ Erreur Pandoc PDF: {e}")
            return False
    
    def cleanup(self):
        """Nettoie les fichiers temporaires"""
        print("\n🧹 Nettoyage...")
        
        if os.path.exists(self.merged_file):
            os.remove(self.merged_file)
            print(f"✅ {self.merged_file} supprimé")
    
    def generate_report(self):
        """Génère le rapport complet"""
        print("=" * 60)
        print("🚀 GÉNÉRATION DU RAPPORT PFE - PLATEFORME TARL")
        print("=" * 60)
        
        # Créer le dossier de sortie
        self.output_dir.mkdir(parents=True, exist_ok=True)
        
        # Étapes
        if not self.check_prerequisites():
            print("\n❌ Prérequis non satisfaits. Arrêt.")
            sys.exit(1)
        
        if not self.merge_chapters():
            print("\n❌ Erreur lors de la fusion. Arrêt.")
            sys.exit(1)
        
        success_docx = self.convert_to_docx()
        success_pdf = self.convert_to_pdf()
        
        self.cleanup()
        
        # Résumé
        print("\n" + "=" * 60)
        print("📊 RÉSUMÉ DE LA GÉNÉRATION")
        print("=" * 60)
        
        if success_docx:
            size_docx = os.path.getsize(self.final_docx) / (1024 * 1024)
            print(f"✅ DOCX: {self.final_docx} ({size_docx:.2f} Mo)")
        
        if success_pdf:
            size_pdf = os.path.getsize(self.final_pdf) / (1024 * 1024)
            print(f"✅ PDF:  {self.final_pdf} ({size_pdf:.2f} Mo)")
        
        if success_docx or success_pdf:
            print("\n🎉 Génération réussie!")
            print(f"📁 Fichiers disponibles dans: {self.output_dir}/")
        else:
            print("\n❌ Erreurs lors de la génération. Consultez les messages ci-dessus.")

if __name__ == "__main__":
    generator = ReportGenerator()
    generator.generate_report()
```

**Exécution:**
```bash
cd rapport_pfe
python scripts/generate_report.py
```

---

## 🎯 Récapitulatif: Workflow Complet

```mermaid
graph TD
    A[Fichiers Markdown] --> B[Vérification et Nettoyage]
    B --> C[Fusion des Chapitres]
    C --> D[Conversion Pandoc]
    D --> E[DOCX Généré]
    E --> F[Post-Processing Word]
    F --> G[Insertion Figures/Tableaux]
    G --> H[Révision Qualité]
    H --> I[Export PDF]
    I --> J[Impression]
    J --> K[Rapport Final]
```

**Durée totale estimée:**
- Préparation et nettoyage: 1h
- Conversion Pandoc: 15 min
- Post-processing Word: 2-3h
- Révision et corrections: 1-2h
- **Total: 4-6 heures**

---

## 🆘 Dépannage (Troubleshooting)

### Problème 1: Pandoc ne trouve pas le template

**Erreur:**
```
Error: Could not find data file 'templates/template_pfe_tarl.docx'
```

**Solution:**
```bash
# Vérifier le chemin relatif
ls -l templates/template_pfe_tarl.docx

# Utiliser un chemin absolu
pandoc input.md -o output.docx \
  --reference-doc=/path/absolu/template_pfe_tarl.docx
```

### Problème 2: Tableaux mal formatés

**Erreur:**
Les tableaux Markdown ne sont pas convertis correctement.

**Solution:**
Utiliser le format "pipe table" strict:
```markdown
| Colonne 1 | Colonne 2 |
|-----------|-----------|
| Donnée 1  | Donnée 2  |
```

### Problème 3: Images manquantes dans le DOCX

**Erreur:**
Les images ne s'affichent pas ou sont remplacées par du texte.

**Solution:**
```markdown
# Utiliser des chemins relatifs corrects
![Description](images/figure.png)

# Ou chemins absolus
![Description](C:/Users/You/rapport_pfe/images/figure.png)
```

### Problème 4: PDF trop volumineux

**Erreur:**
Le PDF dépasse 20 Mo (limite de certaines plateformes).

**Solution:**
```bash
# Compresser avec Ghostscript
gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.4 \
   -dPDFSETTINGS=/ebook \
   -dNOPAUSE -dQUIET -dBATCH \
   -sOutputFile=rapport_compressed.pdf rapport.pdf
```

### Problème 5: Coloration syntaxique absente

**Erreur:**
Le code n'a pas de coloration dans le DOCX.

**Solution:**
```bash
# Ajouter --highlight-style
pandoc input.md -o output.docx \
  --highlight-style=tango  # ou pygments, kate, espresso
```

---

## 📚 Ressources Complémentaires

### Documentation Officielle

- **Pandoc:** https://pandoc.org/MANUAL.html
- **Markdown Guide:** https://www.markdownguide.org/
- **Word VBA (automation):** https://docs.microsoft.com/en-us/office/vba/api/overview/word

### Templates et Exemples

- **Templates LaTeX → Word:** https://github.com/jgm/pandoc/wiki/User-contributed-templates
- **Exemples de rapports:** https://github.com/search?q=rapport+pfe+markdown

### Outils Alternatifs

- **Typora:** Éditeur Markdown WYSIWYG (payant)
- **Obsidian:** Éditeur avec prévisualisation (gratuit)
- **VS Code + Extension Markdown PDF:** Conversion directe

---

## ✅ Checklist Finale

```markdown
### Avant Conversion

- [ ] Tous les fichiers Markdown complétés
- [ ] Images préparées (PNG/JPG, 300 DPI min)
- [ ] Template Word créé et testé
- [ ] Pandoc installé et fonctionnel
- [ ] Scripts prêts

### Après Conversion

- [ ] Document DOCX ouvert et vérifié
- [ ] Table des matières générée
- [ ] Numérotation des pages correcte
- [ ] Toutes les figures insérées
- [ ] Tous les tableaux formatés
- [ ] Code formaté (Courier New, fond gris)
- [ ] Styles appliqués uniformément

### Avant Impression

- [ ] PDF généré et vérifié
- [ ] Relecture complète effectuée
- [ ] Validation par l'encadrant
- [ ] Backup sauvegardé (cloud + USB)
- [ ] Nombre d'exemplaires déterminé
- [ ] Imprimerie choisie et contactée

### Jour de Soumission

- [ ] Exemplaires imprimés et reliés
- [ ] CD/USB avec version numérique
- [ ] Formulaires administratifs remplis
- [ ] Rapport remis à l'administration
- [ ] Confirmation de réception obtenue
```

---

## 🎉 Félicitations !

Vous avez maintenant un **guide complet** pour convertir votre rapport PFE Markdown en un document Word/PDF professionnel et prêt pour l'impression.

**Points clés à retenir:**
- Pandoc est votre meilleur allié
- Le template Word définit 80% de la mise en forme
- Le post-processing manuel reste nécessaire (figures, révision)
- Automatiser avec des scripts économise du temps
- Toujours faire des backups !

**Bon courage pour la finalisation et la soutenance ! 🚀📚🎓**

---

*Guide créé le : 14 octobre 2025*  
*Version : 2.0 - Architecture Finale*  
*Durée estimée : 4-6 heures*

---

