# 📝 CONVERTIR LE RAPPORT EN WORD

---

## 🎯 Deux Solutions pour Vous

### ✅ SOLUTION 1 : Copier-Coller Manuel (Rapide, 30 minutes)

La plus simple et rapide si vous voulez contrôler la mise en forme.

**Étapes** :

1. **Ouvrir Word** (ou Google Docs)

2. **Pour chaque fichier .md** :
   - Ouvrir le fichier dans un éditeur de texte (Notepad, VS Code)
   - **Sélectionner Tout** (Ctrl+A)
   - **Copier** (Ctrl+C)
   - **Coller dans Word** (Ctrl+V)
   - Word va préserver la structure (titres, listes, tableaux)

3. **Appliquer les Styles** :
   - Sélectionner les titres de niveau 1 (ex: "# CHAPITRE 1") → Style "Titre 1"
   - Sélectionner les titres de niveau 2 (ex: "## 1.1 Introduction") → Style "Titre 2"
   - Sélectionner les titres de niveau 3 (ex: "### 1.1.1 Section") → Style "Titre 3"
   - Le texte normal reste en "Normal"

4. **Blocs de Code** :
   - Sélectionner les blocs de code (entre ```)
   - Changer la police → **Courier New** ou **Consolas**
   - Réduire la taille (10pt)
   - Encadrer (Bordures)

5. **Générer la Table des Matières** :
   - Références → Table des matières → Automatique
   - Word génère automatiquement avec les numéros de pages

6. **Sauvegarder chaque partie** :
   - `00_Introduction_Generale.docx`
   - `01_Chapitre_1.docx`
   - etc.

**Avantages** ✅ :
- Contrôle total de la mise en forme
- Pas besoin d'installer de logiciel
- Résultat professionnel

**Temps estimé** : 30-45 minutes pour tout le rapport

---

### ✅ SOLUTION 2 : Conversion Automatique avec Pandoc (Parfait, 5 minutes)

La plus professionnelle et rapide.

#### Étape 1 : Installer Pandoc

**Télécharger Pandoc** :
- Aller sur : https://pandoc.org/installing.html
- Télécharger **pandoc-3.x-windows-x86_64.msi**
- Double-cliquer et installer (Next → Next → Finish)

**Ou avec Chocolatey** (si vous l'avez) :
```powershell
choco install pandoc
```

#### Étape 2 : Utiliser le Script de Conversion

J'ai créé un script PowerShell qui va convertir automatiquement tous les fichiers !

**Fichier** : `rapport_pfe/convertir_en_word.ps1`

**Contenu du script** :
```powershell
# Script de conversion Markdown → Word (.docx)

Write-Host "🔄 Conversion des fichiers Markdown en Word..." -ForegroundColor Cyan
Write-Host ""

# Liste des fichiers à convertir (dans l'ordre)
$fichiers = @(
    "00_PAGES_PRELIMINAIRES.md",
    "00_INTRODUCTION_GENERALE.md",
    "01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md",
    "02_CHAPITRE_2_ETAT_DE_LART.md",
    "03_CHAPITRE_3_PARTIE_1_ANALYSE_BESOINS.md",
    "03_CHAPITRE_3_PARTIE_2_UML.md",
    "03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE.md",
    "04_CHAPITRE_4_REALISATION.md",
    "04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md",
    "05_CONCLUSION_GENERALE.md",
    "06_ANNEXES.md"
)

# Créer le dossier de sortie
$dossierSortie = "rapport_word"
if (-not (Test-Path $dossierSortie)) {
    New-Item -ItemType Directory -Path $dossierSortie | Out-Null
}

# Compteur
$total = $fichiers.Count
$actuel = 0

# Convertir chaque fichier
foreach ($fichier in $fichiers) {
    $actuel++
    
    # Nom du fichier de sortie
    $nomSortie = $fichier -replace ".md", ".docx"
    $cheminSortie = Join-Path $dossierSortie $nomSortie
    
    Write-Host "[$actuel/$total] Conversion de $fichier..." -ForegroundColor Yellow
    
    # Conversion avec Pandoc
    pandoc $fichier `
        -o $cheminSortie `
        --toc `
        --toc-depth=3 `
        --number-sections `
        --highlight-style=tango `
        --reference-doc=template_reference.docx
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "  ✅ Converti : $cheminSortie" -ForegroundColor Green
    } else {
        Write-Host "  ❌ Erreur lors de la conversion de $fichier" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "✅ Conversion terminée !" -ForegroundColor Green
Write-Host "📂 Fichiers Word créés dans le dossier : $dossierSortie" -ForegroundColor Cyan
Write-Host ""

# Créer aussi un fichier combiné (tout en un)
Write-Host "📚 Création du rapport complet combiné..." -ForegroundColor Yellow

pandoc `
    00_PAGES_PRELIMINAIRES.md `
    00_INTRODUCTION_GENERALE.md `
    01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md `
    02_CHAPITRE_2_ETAT_DE_LART.md `
    03_CHAPITRE_3_PARTIE_1_ANALYSE_BESOINS.md `
    03_CHAPITRE_3_PARTIE_2_UML.md `
    03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE.md `
    04_CHAPITRE_4_REALISATION.md `
    04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md `
    05_CONCLUSION_GENERALE.md `
    06_ANNEXES.md `
    -o "$dossierSortie/RAPPORT_COMPLET.docx" `
    --toc `
    --toc-depth=3 `
    --number-sections `
    --highlight-style=tango

Write-Host "✅ Rapport complet créé : $dossierSortie/RAPPORT_COMPLET.docx" -ForegroundColor Green
Write-Host ""
Write-Host "🎉 Terminé ! Ouvrez les fichiers .docx dans Word." -ForegroundColor Cyan
```

#### Étape 3 : Exécuter le Script

**Dans PowerShell** :
```powershell
cd rapport_pfe
.\convertir_en_word.ps1
```

**Résultat** :
- Dossier `rapport_word/` créé
- 11 fichiers `.docx` individuels
- 1 fichier `RAPPORT_COMPLET.docx` (tout combiné)

---

### ✅ SOLUTION 3 : Convertisseur en Ligne (Sans Installation)

Si vous ne voulez pas installer Pandoc :

**Sites de Conversion Gratuits** :

1. **Markdown to Word** : https://products.aspose.app/words/conversion/md-to-docx
   - Uploader votre fichier .md
   - Télécharger le .docx

2. **CloudConvert** : https://cloudconvert.com/md-to-docx
   - Drag & drop les fichiers .md
   - Conversion automatique

3. **OnlineConvert** : https://www.online-convert.com/
   - Section "Document Converter"
   - Markdown to Word

**Avantages** ✅ :
- Pas d'installation
- Rapide

**Inconvénients** ❌ :
- Un fichier à la fois
- Mise en forme basique (à ajuster dans Word après)

---

## 📋 Ordre de Conversion Recommandé

Pour créer votre rapport Word final :

1. **Pages Préliminaires** :
   - `00_PAGES_PRELIMINAIRES.md` → `00_Pages_Preliminaires.docx`

2. **Introduction** :
   - `00_INTRODUCTION_GENERALE.md` → `01_Introduction.docx`

3. **Chapitre 1** :
   - `01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md` → `02_Chapitre_1.docx`

4. **Chapitre 2** :
   - `02_CHAPITRE_2_ETAT_DE_LART.md` → `03_Chapitre_2.docx`

5. **Chapitre 3** (3 fichiers à combiner) :
   - `03_CHAPITRE_3_PARTIE_1_ANALYSE_BESOINS.md`
   - `03_CHAPITRE_3_PARTIE_2_UML.md`
   - `03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE.md`
   → `04_Chapitre_3.docx`

6. **Chapitre 4** (2 fichiers à combiner) :
   - `04_CHAPITRE_4_REALISATION.md`
   - `04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md`
   → `05_Chapitre_4.docx`

7. **Conclusion** :
   - `05_CONCLUSION_GENERALE.md` → `06_Conclusion.docx`

8. **Annexes** :
   - `06_ANNEXES.md` → `07_Annexes.docx`

---

## 🎨 Mise en Forme dans Word Après Conversion

### Styles à Appliquer

**Titres** :
- `# Titre` → **Titre 1** (Police 18pt, Gras, Bleu foncé)
- `## Titre` → **Titre 2** (Police 16pt, Gras, Bleu)
- `### Titre` → **Titre 3** (Police 14pt, Gras)
- `#### Titre` → **Titre 4** (Police 12pt, Gras)

**Corps de texte** :
- Police : **Calibri** ou **Times New Roman**
- Taille : **12pt**
- Interligne : **1.5**
- Alignement : **Justifié**

**Code** :
- Police : **Courier New** ou **Consolas**
- Taille : **10pt**
- Fond : Gris clair (#F5F5F5)
- Bordure : Fine

**Tableaux** :
- Style : **Grille claire - Accentuation 1**
- En-têtes : Fond bleu, texte blanc

**Figures** :
- Légende : en dessous, italique
- Numérotation : Figure 1.1, Figure 1.2, etc.

---

## ⚡ Option Rapide : Je Crée le Script pour Vous


