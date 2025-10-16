# Script d'installation de Graphviz
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "   Installation de Graphviz pour Windows" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Chocolatey est installé
$chocoInstalled = Get-Command choco -ErrorAction SilentlyContinue

if ($chocoInstalled) {
    Write-Host "✓ Chocolatey détecté" -ForegroundColor Green
    Write-Host "Installation de Graphviz via Chocolatey..." -ForegroundColor Yellow
    choco install graphviz -y
    
    Write-Host ""
    Write-Host "✓ Installation terminée !" -ForegroundColor Green
    Write-Host "Veuillez REDÉMARRER votre terminal pour que Graphviz soit disponible." -ForegroundColor Yellow
} else {
    Write-Host "⚠ Chocolatey n'est pas installé" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1 - Installation manuelle (Recommandée):" -ForegroundColor Cyan
    Write-Host "  1. Téléchargez Graphviz depuis :" -ForegroundColor White
    Write-Host "     https://graphviz.org/download/" -ForegroundColor White
    Write-Host "  2. Installez le fichier .msi téléchargé" -ForegroundColor White
    Write-Host "  3. Ajoutez à PATH : C:\Program Files\Graphviz\bin" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2 - Installer Chocolatey puis Graphviz:" -ForegroundColor Cyan
    Write-Host "  1. Ouvrez PowerShell en Administrateur" -ForegroundColor White
    Write-Host "  2. Exécutez :" -ForegroundColor White
    Write-Host "     Set-ExecutionPolicy Bypass -Scope Process -Force" -ForegroundColor Gray
    Write-Host "     [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072" -ForegroundColor Gray
    Write-Host "     iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))" -ForegroundColor Gray
    Write-Host "  3. Puis exécutez à nouveau ce script" -ForegroundColor White
    Write-Host ""
    
    # Ouvrir la page de téléchargement
    $response = Read-Host "Voulez-vous ouvrir la page de téléchargement de Graphviz ? (O/N)"
    if ($response -eq 'O' -or $response -eq 'o') {
        Start-Process "https://graphviz.org/download/"
    }
}

Write-Host ""
Write-Host "===============================================" -ForegroundColor Cyan
pause



