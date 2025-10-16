# ========================================
# Import des Tests CE6 - Mathématiques
# ========================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Import des Tests CE6 - Mathématiques" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "📦 Cet script va importer:" -ForegroundColor Yellow
Write-Host "  ✓ 1 test de positionnement CE6 Maths" -ForegroundColor White
Write-Host "  ✓ 6 objectifs pédagogiques" -ForegroundColor White
Write-Host "  ✓ 20 questions" -ForegroundColor White
Write-Host ""

# Vérifier si PostgreSQL est accessible
Write-Host "🔍 Vérification de PostgreSQL..." -ForegroundColor Yellow
try {
    $pgTest = & psql -U postgres -d postgres -c "SELECT version();" 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ PostgreSQL est accessible" -ForegroundColor Green
    } else {
        throw "PostgreSQL n'est pas accessible"
    }
} catch {
    Write-Host "✗ PostgreSQL n'est pas accessible" -ForegroundColor Red
    Write-Host ""
    Write-Host "Solutions:" -ForegroundColor Yellow
    Write-Host "  1. Démarrez PostgreSQL" -ForegroundColor White
    Write-Host "  2. Vérifiez que psql est dans le PATH" -ForegroundColor White
    Write-Host "  3. Vérifiez vos identifiants" -ForegroundColor White
    Write-Host ""
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Vérifier si la base de données existe
Write-Host ""
Write-Host "🔍 Vérification de la base tarl_assessments..." -ForegroundColor Yellow
$dbCheck = & psql -U postgres -d postgres -t -c "SELECT 1 FROM pg_database WHERE datname = 'tarl_assessments';" 2>&1
if ($dbCheck -match "1") {
    Write-Host "✓ Base de données tarl_assessments existe" -ForegroundColor Green
} else {
    Write-Host "⚠ Base de données tarl_assessments n'existe pas" -ForegroundColor Yellow
    Write-Host "  Création en cours..." -ForegroundColor White
    & createdb -U postgres tarl_assessments
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Base de données créée avec succès" -ForegroundColor Green
    } else {
        Write-Host "✗ Échec de création de la base" -ForegroundColor Red
        Read-Host "Appuyez sur Entrée pour quitter"
        exit 1
    }
}

Write-Host ""
Write-Host "📥 Import des données..." -ForegroundColor Yellow
Write-Host ""

# Exécuter le script SQL
& psql -U postgres -d tarl_assessments -f import_tests_ce6_maths.sql

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "   ✅ Import terminé avec succès!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 Données importées:" -ForegroundColor Cyan
    Write-Host "  ✓ 1 test de positionnement" -ForegroundColor White
    Write-Host "  ✓ 6 objectifs pédagogiques" -ForegroundColor White
    Write-Host "  ✓ 20 questions" -ForegroundColor White
    Write-Host ""
    Write-Host "🎯 Prochaines étapes:" -ForegroundColor Yellow
    Write-Host "  1. Démarrez le backend: .\start-assessment-service.ps1" -ForegroundColor White
    Write-Host "  2. Testez l'API: http://localhost:8082/api/placement-tests/ce6/maths/objectives" -ForegroundColor White
    Write-Host "  3. Vérifiez le dashboard: http://localhost:3001/teacher-dashboard" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "   ✗ Erreur lors de l'import" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "💡 Solutions possibles:" -ForegroundColor Yellow
    Write-Host "  1. Vérifiez le mot de passe PostgreSQL" -ForegroundColor White
    Write-Host "  2. Vérifiez que le fichier import_tests_ce6_maths.sql existe" -ForegroundColor White
    Write-Host "  3. Consultez les messages d'erreur ci-dessus" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Read-Host "Appuyez sur Entrée pour quitter"

