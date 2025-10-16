# ============================================
# SCRIPT D'IMPORT RAPIDE - TESTS CE6
# ============================================
# Ce script importe tous les tests CE6 dans PostgreSQL
# Usage : .\import-all-tests-ce6.ps1
# ============================================

Write-Host ""
Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   IMPORT DES TESTS DE POSITIONNEMENT CE6      ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier que PostgreSQL est accessible
Write-Host "🔍 Vérification de PostgreSQL..." -ForegroundColor Yellow
try {
    $result = & psql -U postgres -c "SELECT 1;" 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ PostgreSQL n'est pas accessible!" -ForegroundColor Red
        Write-Host "   Vérifiez que PostgreSQL est démarré." -ForegroundColor Red
        exit 1
    }
    Write-Host "✅ PostgreSQL est accessible" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur lors de la vérification de PostgreSQL" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Vérifier que la base de données existe
Write-Host "🔍 Vérification de la base de données..." -ForegroundColor Yellow
$dbCheck = & psql -U postgres -lqt 2>&1 | Select-String -Pattern "tarl_assessments"
if (-not $dbCheck) {
    Write-Host "❌ La base de données 'tarl_assessments' n'existe pas!" -ForegroundColor Red
    Write-Host "   Créez-la d'abord avec : createdb -U postgres tarl_assessments" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Base de données 'tarl_assessments' existe" -ForegroundColor Green

Write-Host ""

# Se déplacer vers le dossier database
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location "$scriptPath\database"

# Importer tous les tests
Write-Host "📥 Import des tests en cours..." -ForegroundColor Yellow
Write-Host ""

try {
    $result = & psql -U postgres -d tarl_assessments -f import_all_ce6_tests.sql
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "╔════════════════════════════════════════════════╗" -ForegroundColor Green
        Write-Host "║              ✅ IMPORT RÉUSSI!                 ║" -ForegroundColor Green
        Write-Host "╚════════════════════════════════════════════════╝" -ForegroundColor Green
        Write-Host ""
        Write-Host "🎉 Tous les tests CE6 ont été importés:" -ForegroundColor Green
        Write-Host "   • 📐 Mathématiques (6 objectifs, 20 questions)" -ForegroundColor White
        Write-Host "   • 📝 Français (6 objectifs, 20 questions)" -ForegroundColor White
        Write-Host "   • 📖 Arabe (6 objectifs, 20 questions)" -ForegroundColor White
        Write-Host ""
        Write-Host "📌 Prochaines étapes:" -ForegroundColor Cyan
        Write-Host "   1. Démarrer le backend:" -ForegroundColor White
        Write-Host "      cd backend\assessment-service" -ForegroundColor Gray
        Write-Host "      mvn spring-boot:run" -ForegroundColor Gray
        Write-Host ""
        Write-Host "   2. Démarrer le frontend:" -ForegroundColor White
        Write-Host "      cd frontend" -ForegroundColor Gray
        Write-Host "      npm start" -ForegroundColor Gray
        Write-Host ""
        Write-Host "   3. Tester la plateforme:" -ForegroundColor White
        Write-Host "      http://localhost:3001/dashboard/tests" -ForegroundColor Gray
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "❌ Erreur lors de l'import!" -ForegroundColor Red
        Write-Host "   Consultez les messages ci-dessus pour plus de détails" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host ""
    Write-Host "❌ Erreur lors de l'exécution du script" -ForegroundColor Red
    Write-Host "   Détails: $_" -ForegroundColor Red
    exit 1
}

# Retourner au dossier racine
Set-Location $scriptPath

