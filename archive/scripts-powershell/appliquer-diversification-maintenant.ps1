# Script pour appliquer la diversification maintenant
Write-Host "=== Application de la diversification ===" -ForegroundColor Cyan
Write-Host ""

# Configuration
$env:PGPASSWORD = "SecureP@ssw0rd2023"

Write-Host "Diversification en cours..." -ForegroundColor Yellow
Write-Host ""

# Executer le script SQL
$result = & psql -h localhost -p 5433 -U postgres -d tarl_users -f "diversifier-noms-etudiants.sql"

Write-Host $result
Write-Host ""

if ($LASTEXITCODE -eq 0) {
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "    DIVERSIFICATION APPLIQUEE! OK" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Verification finale..." -ForegroundColor Yellow
    Write-Host ""
    
    # Lancer la verification
    & .\verifier-noms-duplications.ps1
} else {
    Write-Host "Erreur lors de la diversification" -ForegroundColor Red
}
