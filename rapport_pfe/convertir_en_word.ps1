# Script de Conversion Markdown → Word
# Plateforme TARL - Rapport PFE

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  CONVERSION MARKDOWN → WORD                            ║" -ForegroundColor Cyan
Write-Host "║  Rapport de Projet de Fin d'Études                     ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Pandoc est installé
$pandocInstalled = Get-Command pandoc -ErrorAction SilentlyContinue

if (-not $pandocInstalled) {
    Write-Host "❌ Pandoc n'est pas installé !" -ForegroundColor Red
    Write-Host ""
    Write-Host "📥 Pour installer Pandoc :" -ForegroundColor Yellow
    Write-Host "   1. Télécharger depuis : https://pandoc.org/installing.html" -ForegroundColor White
    Write-Host "   2. Installer le fichier .msi" -ForegroundColor White
    Write-Host "   3. Relancer ce script" -ForegroundColor White
    Write-Host ""
    Write-Host "   OU avec Chocolatey : choco install pandoc" -ForegroundColor White
    Write-Host ""
    
    # Proposer une solution alternative
    Write-Host "🌐 SOLUTION ALTERNATIVE (Sans installer Pandoc) :" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "   Utilisez un convertisseur en ligne :" -ForegroundColor White
    Write-Host "   • https://products.aspose.app/words/conversion/md-to-docx" -ForegroundColor Green
    Write-Host "   • https://cloudconvert.com/md-to-docx" -ForegroundColor Green
    Write-Host ""
    Write-Host "   Ou copiez-collez directement dans Word (voir CONVERTIR_EN_WORD.md)" -ForegroundColor Yellow
    Write-Host ""
    
    pause
    exit 1
}

Write-Host "✅ Pandoc détecté : Version $(pandoc --version | Select-Object -First 1)" -ForegroundColor Green
Write-Host ""

# Créer le dossier de sortie
$dossierSortie = "rapport_word"
if (-not (Test-Path $dossierSortie)) {
    New-Item -ItemType Directory -Path $dossierSortie | Out-Null
    Write-Host "📁 Dossier créé : $dossierSortie" -ForegroundColor Green
}

# Liste des fichiers à convertir
$fichiers = @(
    @{Nom="00_PAGES_PRELIMINAIRES.md"; Titre="Pages Préliminaires"},
    @{Nom="00_INTRODUCTION_GENERALE.md"; Titre="Introduction Générale"},
    @{Nom="01_CHAPITRE_1_CONTEXTE_ET_PROBLEMATIQUE.md"; Titre="Chapitre 1"},
    @{Nom="02_CHAPITRE_2_ETAT_DE_LART.md"; Titre="Chapitre 2"},
    @{Nom="03_CHAPITRE_3_PARTIE_1_ANALYSE_BESOINS.md"; Titre="Chapitre 3 - Partie 1"},
    @{Nom="03_CHAPITRE_3_PARTIE_2_UML.md"; Titre="Chapitre 3 - Partie 2"},
    @{Nom="03_CHAPITRE_3_PARTIE_3_CONCEPTION_TECHNIQUE.md"; Titre="Chapitre 3 - Partie 3"},
    @{Nom="04_CHAPITRE_4_REALISATION.md"; Titre="Chapitre 4 - Partie 1"},
    @{Nom="04_CHAPITRE_4_PARTIE_2_TESTS_DEPLOIEMENT.md"; Titre="Chapitre 4 - Partie 2"},
    @{Nom="05_CONCLUSION_GENERALE.md"; Titre="Conclusion Générale"},
    @{Nom="06_ANNEXES.md"; Titre="Annexes"}
)

$total = $fichiers.Count
$actuel = 0
$erreurs = 0

Write-Host "📚 Conversion de $total fichiers..." -ForegroundColor Cyan
Write-Host ""

# Convertir chaque fichier
foreach ($fichier in $fichiers) {
    $actuel++
    $nomFichier = $fichier.Nom
    $titre = $fichier.Titre
    
    # Nom du fichier de sortie
    $nomSortie = $nomFichier -replace ".md", ".docx"
    $cheminSortie = Join-Path $dossierSortie $nomSortie
    
    Write-Host "[$actuel/$total] $titre..." -ForegroundColor Yellow -NoNewline
    
    # Vérifier que le fichier source existe
    if (-not (Test-Path $nomFichier)) {
        Write-Host " ❌ Fichier non trouvé !" -ForegroundColor Red
        $erreurs++
        continue
    }
    
    try {
        # Conversion avec Pandoc
        & pandoc $nomFichier `
            -o $cheminSortie `
            --toc `
            --toc-depth=3 `
            --number-sections `
            --highlight-style=tango `
            2>&1 | Out-Null
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host " ✅" -ForegroundColor Green
        } else {
            Write-Host " ❌ Erreur Pandoc" -ForegroundColor Red
            $erreurs++
        }
    }
    catch {
        Write-Host " ❌ Exception : $($_.Exception.Message)" -ForegroundColor Red
        $erreurs++
    }
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

# Créer un fichier combiné (tout en un)
Write-Host "📖 Création du rapport complet (tout combiné)..." -ForegroundColor Yellow

try {
    & pandoc `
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
        -o "$dossierSortie/RAPPORT_COMPLET_PFE.docx" `
        --toc `
        --toc-depth=3 `
        --number-sections `
        --highlight-style=tango `
        2>&1 | Out-Null
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Rapport complet créé : RAPPORT_COMPLET_PFE.docx" -ForegroundColor Green
    }
}
catch {
    Write-Host "❌ Erreur création rapport complet" -ForegroundColor Red
}

Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host ""

# Résumé
Write-Host "📊 RÉSUMÉ :" -ForegroundColor Cyan
Write-Host "   Fichiers convertis : $($total - $erreurs)/$total" -ForegroundColor White
if ($erreurs -gt 0) {
    Write-Host "   Erreurs : $erreurs" -ForegroundColor Red
} else {
    Write-Host "   Erreurs : 0 🎉" -ForegroundColor Green
}
Write-Host "   Dossier de sortie : $dossierSortie\" -ForegroundColor White
Write-Host ""

# Ouvrir le dossier
Write-Host "📂 Ouvrir le dossier de sortie ? (O/N)" -ForegroundColor Yellow -NoNewline
$reponse = Read-Host " "
if ($reponse -eq "O" -or $reponse -eq "o") {
    Invoke-Item $dossierSortie
}

Write-Host ""
Write-Host "🎉 Conversion terminée avec succès !" -ForegroundColor Green
Write-Host ""

pause

