# Script PowerShell pour initialiser la table des classes dans PostgreSQL

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Initialisation de la table classes" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration de la connexion PostgreSQL
$env:PGHOST = "localhost"
$env:PGPORT = "5432"
$env:PGUSER = "tarl_user"
$env:PGPASSWORD = "tarl_password"
$env:PGDATABASE = "tarl_users"

Write-Host "Connexion à la base de données tarl_users..." -ForegroundColor Yellow
Write-Host ""

# Exécuter le script SQL pour créer les tables des classes
$scriptPath = Join-Path $PSScriptRoot "classes-schema.sql"

if (Test-Path $scriptPath) {
    try {
        psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -f $scriptPath
        
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  Tables créées avec succès!" -ForegroundColor Green
        Write-Host "  - classes" -ForegroundColor Green
        Write-Host "  - class_students" -ForegroundColor Green
        Write-Host "  - 24 classes initialisées (CE1-CE6)" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
    }
    catch {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Red
        Write-Host "  ERREUR lors de la création des tables" -ForegroundColor Red
        Write-Host "  $_" -ForegroundColor Red
        Write-Host "========================================" -ForegroundColor Red
    }
}
else {
    Write-Host "ERREUR: Le fichier classes-schema.sql est introuvable!" -ForegroundColor Red
}

Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

