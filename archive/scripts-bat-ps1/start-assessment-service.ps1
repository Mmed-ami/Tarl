# ========================================
# Démarrage du Assessment Service
# ========================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Démarrage du Assessment Service" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Java est installé
Write-Host "Vérification de Java..." -ForegroundColor Yellow
try {
    $javaVersion = java -version 2>&1
    Write-Host "✓ Java est installé" -ForegroundColor Green
    Write-Host $javaVersion -ForegroundColor Gray
} catch {
    Write-Host "✗ ERREUR: Java n'est pas installé ou n'est pas dans le PATH" -ForegroundColor Red
    Write-Host "Téléchargez Java depuis: https://www.oracle.com/java/technologies/downloads/" -ForegroundColor Yellow
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host ""
Write-Host "Changement de répertoire..." -ForegroundColor Yellow
Set-Location backend\assessment-service

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Service démarré sur le port 8082" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "URL de test: http://localhost:8082/api/placement-tests/all" -ForegroundColor Yellow
Write-Host ""
Write-Host "Appuyez sur Ctrl+C pour arrêter le service" -ForegroundColor Yellow
Write-Host ""

# Démarrer le service
mvn spring-boot:run

Write-Host ""
Read-Host "Appuyez sur Entrée pour quitter"

