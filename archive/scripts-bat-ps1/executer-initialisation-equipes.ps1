#!/usr/bin/env pwsh
# Script pour initialiser les équipes pédagogiques dans la base de données

Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "  INITIALISATION DES EQUIPES PEDAGOGIQUES" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Variables de connexion PostgreSQL
$DB_HOST = if ($env:DB_HOST) { $env:DB_HOST } else { "localhost" }
$DB_PORT = if ($env:DB_PORT) { $env:DB_PORT } else { "5432" }
$DB_NAME = if ($env:DB_NAME) { $env:DB_NAME } else { "tarl_users" }
$DB_USER = if ($env:DB_USER) { $env:DB_USER } else { "postgres" }
$DB_PASSWORD = if ($env:DB_PASSWORD) { $env:DB_PASSWORD } else { "SecureP@ssw0rd2023" }

Write-Host "Configuration de connexion:" -ForegroundColor Yellow
Write-Host "   Host:     $DB_HOST" -ForegroundColor White
Write-Host "   Port:     $DB_PORT" -ForegroundColor White
Write-Host "   Database: $DB_NAME" -ForegroundColor White
Write-Host "   User:     $DB_USER" -ForegroundColor White
Write-Host ""

# Vérifier si psql est disponible
Write-Host "Verification de PostgreSQL..." -NoNewline
$psqlPath = Get-Command psql -ErrorAction SilentlyContinue

if (-not $psqlPath) {
    Write-Host " NON DISPONIBLE" -ForegroundColor Red
    Write-Host ""
    Write-Host "PostgreSQL client (psql) n'est pas installe ou pas dans le PATH." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Solutions possibles:" -ForegroundColor Cyan
    Write-Host "   1. Installer PostgreSQL: https://www.postgresql.org/download/" -ForegroundColor White
    Write-Host "   2. Utiliser pgAdmin pour executer le script SQL" -ForegroundColor White
    Write-Host "   3. Utiliser DBeaver, DataGrip, etc." -ForegroundColor White
    Write-Host ""
    Write-Host "Le fichier SQL est pret:" -ForegroundColor Cyan
    Write-Host "   initialiser_equipes_pedagogiques_complet.sql" -ForegroundColor White
    Write-Host ""
    exit 1
}

Write-Host " OK" -ForegroundColor Green
Write-Host ""

# Vérifier la connexion à la base de données
Write-Host "Test de connexion a la base de donnees..." -NoNewline

$env:PGPASSWORD = $DB_PASSWORD
$testOutput = & psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT 1;" 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host " ECHEC" -ForegroundColor Red
    Write-Host ""
    Write-Host "Impossible de se connecter a PostgreSQL." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Verifiez que:" -ForegroundColor Cyan
    Write-Host "   1. PostgreSQL est demarre" -ForegroundColor White
    Write-Host "   2. Les parametres de connexion sont corrects" -ForegroundColor White
    Write-Host "   3. La base de donnees '$DB_NAME' existe" -ForegroundColor White
    Write-Host ""
    exit 1
}

Write-Host " OK" -ForegroundColor Green
Write-Host ""

# Exécuter le script SQL
Write-Host "Execution du script SQL..." -ForegroundColor Yellow
Write-Host ""
Write-Host "================================================================" -ForegroundColor Gray

$env:PGPASSWORD = $DB_PASSWORD
$sqlResult = & psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "initialiser_equipes_pedagogiques_complet.sql" 2>&1

Write-Host "================================================================" -ForegroundColor Gray
Write-Host ""

if ($LASTEXITCODE -eq 0) {
    Write-Host "INITIALISATION REUSSIE !" -ForegroundColor Green
    Write-Host ""
    Write-Host "Les equipes pedagogiques ont ete creees dans la base de donnees." -ForegroundColor Green
    Write-Host ""
    
    # Tester l'API
    Write-Host "Test de l'API..." -ForegroundColor Yellow
    
    $apiOk = $false
    try {
        $apiResponse = Invoke-WebRequest -Uri "http://localhost:8080/api/teams" -Method GET -TimeoutSec 5 -ErrorAction Stop
        
        if ($apiResponse.StatusCode -eq 200) {
            Write-Host "API fonctionne correctement !" -ForegroundColor Green
            $apiOk = $true
        }
    }
    catch {
        if ($null -ne $_.Exception.Response -and $_.Exception.Response.StatusCode.value__ -eq 401) {
            Write-Host "API necessite une authentification (c'est normal)" -ForegroundColor Yellow
            $apiOk = $true
        }
        else {
            Write-Host "Impossible de tester l'API - Assurez-vous que le backend est demarre" -ForegroundColor Yellow
        }
    }
    
    Write-Host ""
    Write-Host "Vous pouvez maintenant acceder a la page:" -ForegroundColor Cyan
    Write-Host "   http://localhost:3001/dashboard/equipes" -ForegroundColor White
    Write-Host ""
    
    if ($apiOk) {
        Write-Host "Voulez-vous ouvrir la page maintenant? (O/N): " -NoNewline
        $openPage = Read-Host
        if ($openPage -eq "O" -or $openPage -eq "o") {
            Start-Process "http://localhost:3001/dashboard/equipes"
        }
    }
}
else {
    Write-Host "ERREUR lors de l'initialisation" -ForegroundColor Red
    Write-Host ""
    Write-Host "Consultez les messages d'erreur ci-dessus." -ForegroundColor Yellow
    Write-Host ""
    exit 1
}

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
