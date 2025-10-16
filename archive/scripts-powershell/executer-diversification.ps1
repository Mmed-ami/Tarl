# Script pour exécuter la diversification des noms
Write-Host "=== Diversification des noms de famille des étudiants ===" -ForegroundColor Cyan
Write-Host ""

# Configuration
$dbHost = "localhost"
$dbPort = "5433"
$dbName = "tarl_users"
$dbUser = "postgres"
$env:PGPASSWORD = "SecureP@ssw0rd2023"

Write-Host "1. Analyse de l'état actuel..." -ForegroundColor Yellow
Write-Host ""

# Vérifier l'état actuel
.\verifier-noms-duplications.ps1

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
$response = Read-Host "Voulez-vous continuer avec la diversification des noms? (O/N)"

if ($response -eq "O" -or $response -eq "o") {
    Write-Host ""
    Write-Host "2. Application de la diversification..." -ForegroundColor Yellow
    Write-Host ""
    
    # Exécuter le script SQL
    $result = Get-Content "diversifier-noms-etudiants.sql" | & psql -h $dbHost -p $dbPort -U $dbUser -d $dbName
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host $result -ForegroundColor Green
        Write-Host ""
        Write-Host "3. Vérification finale..." -ForegroundColor Yellow
        Write-Host ""
        
        # Vérifier à nouveau
        .\verifier-noms-duplications.ps1
        
        Write-Host ""
        Write-Host "=== Diversification terminée avec succès! ===" -ForegroundColor Green
        Write-Host ""
        Write-Host "Chaque nom de famille apparaît maintenant au maximum 2 fois." -ForegroundColor Green
    } else {
        Write-Host "Erreur lors de l'exécution du script SQL" -ForegroundColor Red
    }
} else {
    Write-Host "Opération annulée." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Script terminé." -ForegroundColor Cyan

