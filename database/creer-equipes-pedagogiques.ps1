# ================================================================
# SCRIPT DE CRÉATION DES ÉQUIPES PÉDAGOGIQUES
# Crée la table level_teams et affecte les 18 enseignants
# ================================================================

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "CREATION DES EQUIPES PEDAGOGIQUES" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si PostgreSQL est démarré
$postgresRunning = docker ps --filter "name=tarl_postgres" --format "{{.Names}}" | Select-String "tarl_postgres"

if (-not $postgresRunning) {
    Write-Host "[AVERTISSEMENT] Le conteneur PostgreSQL n'est pas demarré" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Demarrage du conteneur PostgreSQL..." -ForegroundColor Yellow
    docker-compose up -d postgres
    Start-Sleep -Seconds 5
    Write-Host "PostgreSQL demarre !" -ForegroundColor Green
    Write-Host ""
}

Write-Host "[INFO] Connexion a la base de donnees tarl_users..." -ForegroundColor Cyan
Write-Host ""

# Exécuter le script SQL
$scriptPath = Join-Path $PSScriptRoot "add-level-teams-table.sql"

if (-not (Test-Path $scriptPath)) {
    Write-Host "[ERREUR] Fichier introuvable: $scriptPath" -ForegroundColor Red
    Write-Host ""
    Read-Host "Appuyez sur Entree pour quitter"
    exit 1
}

# Exécuter via Docker
Get-Content $scriptPath | docker exec -i tarl_postgres psql -U postgres -d tarl_users

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✓ CREATION REUSSIE !" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Les equipes pedagogiques ont ete creees :" -ForegroundColor Green
    Write-Host "- 6 equipes (CE1 a CE6)" -ForegroundColor White
    Write-Host "- 3 enseignants par equipe (Maths, Francais, Arabe)" -ForegroundColor White
    Write-Host "- 2 vues SQL pour consultation" -ForegroundColor White
    Write-Host ""
    Write-Host "Pour consulter les equipes :" -ForegroundColor Yellow
    Write-Host "  docker exec -it tarl_postgres psql -U postgres -d tarl_users -c 'SELECT * FROM view_team_summary;'" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "✗ ERREUR LORS DE LA CREATION" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Verifiez les logs ci-dessus pour plus de details" -ForegroundColor Yellow
    Write-Host ""
}

Read-Host "Appuyez sur Entree pour continuer"

