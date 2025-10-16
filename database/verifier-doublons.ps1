# =====================================================
# Script PowerShell pour vérifier les doublons d'élèves
# =====================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "VÉRIFICATION DES DOUBLONS D'ÉLÈVES" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Ce script DÉTECTE uniquement les doublons" -ForegroundColor Yellow
Write-Host "Il ne supprime rien de la base de données" -ForegroundColor Yellow
Write-Host ""

# Vérifier si Docker est en cours d'exécution
Write-Host "Vérification de Docker..." -ForegroundColor Yellow
$dockerRunning = docker ps 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Docker n'est pas en cours d'exécution." -ForegroundColor Red
    Write-Host "Veuillez démarrer Docker Desktop et réessayer." -ForegroundColor Red
    pause
    exit 1
}
Write-Host "✓ Docker est actif" -ForegroundColor Green
Write-Host ""

# Vérifier si le conteneur PostgreSQL est actif
Write-Host "Vérification du conteneur PostgreSQL..." -ForegroundColor Yellow
$postgresContainer = docker ps --filter "name=postgres" --format "{{.Names}}" 2>$null
if ([string]::IsNullOrEmpty($postgresContainer)) {
    Write-Host "✗ Le conteneur PostgreSQL n'est pas actif." -ForegroundColor Red
    Write-Host "Veuillez démarrer la plateforme: start-plateforme-tarl.bat" -ForegroundColor Yellow
    pause
    exit 1
}
Write-Host "✓ PostgreSQL actif: $postgresContainer" -ForegroundColor Green
Write-Host ""

# Exécuter le script de vérification
Write-Host "Exécution de la vérification..." -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$scriptPath = "database/verifier-doublons.sql"
if (-not (Test-Path $scriptPath)) {
    Write-Host "✗ Fichier SQL introuvable: $scriptPath" -ForegroundColor Red
    pause
    exit 1
}

# Exécuter le script SQL via Docker
try {
    Get-Content $scriptPath | docker exec -i $postgresContainer psql -U postgres -d tarl_users 2>&1 | Out-Host
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "✓ VÉRIFICATION TERMINÉE" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "✗ Erreur lors de la vérification" -ForegroundColor Red
    }
} catch {
    Write-Host ""
    Write-Host "✗ Erreur: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "Pour nettoyer les doublons (si détectés):" -ForegroundColor Cyan
Write-Host "  → database\executer-prevention-doublons.bat" -ForegroundColor White
Write-Host ""

# Pause pour permettre à l'utilisateur de lire les résultats
Write-Host "Appuyez sur une touche pour continuer..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

