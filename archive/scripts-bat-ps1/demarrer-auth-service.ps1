# Script pour démarrer le service auth-service avec les bonnes variables d'environnement
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Démarrage du service auth-service" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Arrêter les processus Java existants
Write-Host "1. Arrêt des processus Java existants..." -ForegroundColor Yellow
Get-Process | Where-Object { $_.ProcessName -like "*java*" } | Stop-Process -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2
Write-Host "   ✓ Processus arrêtés" -ForegroundColor Green
Write-Host ""

# Définir les variables d'environnement
Write-Host "2. Configuration des variables d'environnement..." -ForegroundColor Yellow
$env:DB_HOST = "localhost"
$env:DB_PORT = "5432"
$env:DB_NAME = "tarl_users"
$env:DB_USER = "postgres"
$env:DB_PASSWORD = "admin"
$env:SERVER_PORT = "8081"
Write-Host "   ✓ Variables configurées" -ForegroundColor Green
Write-Host "     - DB_HOST: $env:DB_HOST" -ForegroundColor Gray
Write-Host "     - DB_PORT: $env:DB_PORT" -ForegroundColor Gray
Write-Host "     - DB_NAME: $env:DB_NAME" -ForegroundColor Gray
Write-Host "     - SERVER_PORT: $env:SERVER_PORT" -ForegroundColor Gray
Write-Host ""

# Aller dans le répertoire du service
Set-Location -Path "backend\auth-service"

# Compiler le projet
Write-Host "3. Compilation du projet..." -ForegroundColor Yellow
mvn clean compile -DskipTests -q
if ($LASTEXITCODE -eq 0) {
    Write-Host "   ✓ Compilation réussie" -ForegroundColor Green
} else {
    Write-Host "   ✗ Erreur de compilation" -ForegroundColor Red
    Set-Location -Path "..\.."
    exit 1
}
Write-Host ""

# Démarrer le service
Write-Host "4. Démarrage du service..." -ForegroundColor Yellow
Write-Host "   Le service sera accessible sur http://localhost:8081" -ForegroundColor Gray
Write-Host "   Appuyez sur Ctrl+C pour arrêter le service" -ForegroundColor Gray
Write-Host ""

# Lancer Maven Spring Boot
mvn spring-boot:run

# Retour au répertoire racine à la fin
Set-Location -Path "..\.."

