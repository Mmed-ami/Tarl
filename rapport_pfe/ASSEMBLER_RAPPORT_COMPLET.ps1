# Script PowerShell pour assembler le rapport PFE complet en un seul fichier Word
# Utilisation : .\ASSEMBLER_RAPPORT_COMPLET.ps1

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  ASSEMBLAGE DU RAPPORT PFE COMPLET" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$pandocPath = "C:\Users\Toshiba\AppData\Local\Pandoc\pandoc.exe"
$outputFile = "RAPPORT_PFE_COMPLET_FINAL.docx"

# Liste des fichiers dans l'ordre
$fichiers = @(
    "INTRODUCTION_GENERALE.md",
    "CHAPITRE_1_CONTEXTE_PROBLEMATIQUE.md",
    "CHAPITRE_2_ETAT_ART.md",
    "CHAPITRE_3_CONCEPTION.md",
    "CHAPITRE_4_REALISATION.md",
    "CONCLUSION_GENERALE.md",
    "BIBLIOGRAPHIE.md"
)

Write-Host "Fichiers à assembler :" -ForegroundColor Yellow
foreach ($file in $fichiers) {
    if (Test-Path $file) {
        Write-Host "  ✓ $file" -ForegroundColor Green
    } else {
        Write-Host "  ✗ $file (MANQUANT)" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "Création du fichier temporaire combiné..." -ForegroundColor Yellow

# Créer un fichier temporaire combiné
$tempFile = "TEMP_RAPPORT_COMBINE.md"

# Ajouter le contenu de la page de garde
@"
---
title: "CONCEPTION ET DÉVELOPPEMENT D'UNE PLATEFORME CLOUD D'ENSEIGNEMENT ADAPTATIF BASÉE SUR LA MÉTHODE TARL ET L'INTELLIGENCE ARTIFICIELLE"
subtitle: "Application à l'Enseignement Primaire Marocain (Mathématiques CE1-CE6)"
author: "[VOTRE NOM]"
date: "Année Universitaire 2024-2025"
---

\newpage

"@ | Out-File -FilePath $tempFile -Encoding UTF8

# Assembler tous les fichiers
foreach ($file in $fichiers) {
    if (Test-Path $file) {
        Write-Host "  Ajout de $file..." -ForegroundColor Gray
        Get-Content $file -Encoding UTF8 | Add-Content $tempFile -Encoding UTF8
        "`n\newpage`n" | Add-Content $tempFile -Encoding UTF8
    }
}

Write-Host ""
Write-Host "Conversion en Word avec Pandoc..." -ForegroundColor Yellow

# Convertir en Word
& $pandocPath $tempFile -o $outputFile `
    --toc `
    --toc-depth=2 `
    --number-sections `
    --highlight-style=tango

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✓ SUCCÈS !" -ForegroundColor Green
    Write-Host ""
    Write-Host "Fichier créé : $outputFile" -ForegroundColor Cyan
    
    # Afficher la taille du fichier
    $fileInfo = Get-Item $outputFile
    $sizeKB = [math]::Round($fileInfo.Length / 1KB, 1)
    Write-Host "Taille : $sizeKB Ko" -ForegroundColor Gray
    
    # Supprimer le fichier temporaire
    Remove-Item $tempFile
    Write-Host ""
    Write-Host "Nettoyage terminé." -ForegroundColor Gray
    
    Write-Host ""
    Write-Host "Voulez-vous ouvrir le fichier ? (O/N)" -ForegroundColor Yellow
    $response = Read-Host
    if ($response -eq "O" -or $response -eq "o") {
        Start-Process $outputFile
    }
} else {
    Write-Host ""
    Write-Host "✗ ERREUR lors de la conversion" -ForegroundColor Red
    Write-Host "Code d'erreur : $LASTEXITCODE" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  TERMINÉ" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

