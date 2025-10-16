# Script pour appliquer les corrections des comptes utilisateurs
# Ce script corrige les problèmes de comptes (déverrouillage admin, création compte test)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Correction des Comptes Utilisateurs" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier que Docker est en cours d'exécution
try {
    $dockerStatus = docker ps 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Docker n'est pas en cours d'exécution"
    }
} catch {
    Write-Host "❌ Erreur: Docker n'est pas démarré" -ForegroundColor Red
    Write-Host "   Veuillez démarrer Docker Desktop puis relancer ce script" -ForegroundColor Yellow
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Vérifier que le conteneur PostgreSQL existe et est en cours d'exécution
$postgresRunning = docker ps --filter "name=tarl_postgres" --format "{{.Names}}" 2>&1
if ($postgresRunning -ne "tarl_postgres") {
    Write-Host "❌ Erreur: Le conteneur PostgreSQL n'est pas démarré" -ForegroundColor Red
    Write-Host "   Veuillez démarrer la plateforme avec start-plateforme-tarl.ps1" -ForegroundColor Yellow
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host "✅ Docker et PostgreSQL sont opérationnels" -ForegroundColor Green
Write-Host ""

# Exécuter le script SQL
Write-Host "⏳ Application des corrections..." -ForegroundColor Yellow
Write-Host ""

$scriptPath = Join-Path $PSScriptRoot "fix-user-accounts.sql"

try {
    # Copier le script dans le conteneur
    docker cp $scriptPath tarl_postgres:/tmp/fix-user-accounts.sql | Out-Null
    
    # Exécuter le script
    $result = docker exec -i tarl_postgres psql -U postgres -d tarl_users -f /tmp/fix-user-accounts.sql 2>&1
    
    # Afficher le résultat
    Write-Host $result
    Write-Host ""
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Corrections appliquées avec succès!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Les comptes suivants sont maintenant disponibles:" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "👨‍💼 Admin:" -ForegroundColor Yellow
        Write-Host "   Email: admin@tarl.ma" -ForegroundColor White
        Write-Host "   Password: admin2025!" -ForegroundColor White
        Write-Host ""
        Write-Host "👨‍🎓 Étudiant:" -ForegroundColor Yellow
        Write-Host "   Email: test@tarl.com" -ForegroundColor White
        Write-Host "   Password: password123" -ForegroundColor White
    } else {
        throw "Erreur lors de l'exécution du script SQL"
    }
} catch {
    Write-Host "❌ Erreur lors de l'application des corrections: $_" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Read-Host "Appuyez sur Entrée pour fermer"


