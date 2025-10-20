# ============================================================================
# Script d'initialisation de la base de données tarl_assessments
# ============================================================================

Write-Host "=================================" -ForegroundColor Cyan
Write-Host "  INITIALISATION BASE TARL" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si PostgreSQL est installé
$psqlPath = "C:\Program Files\PostgreSQL\16\bin\psql.exe"
if (-Not (Test-Path $psqlPath)) {
    $psqlPath = "C:\Program Files\PostgreSQL\15\bin\psql.exe"
}
if (-Not (Test-Path $psqlPath)) {
    Write-Host "❌ PostgreSQL n'est pas trouvé!" -ForegroundColor Red
    Write-Host "Veuillez installer PostgreSQL ou ajuster le chemin dans le script" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ PostgreSQL trouvé : $psqlPath" -ForegroundColor Green
Write-Host ""

# Configuration
$dbName = "tarl_assessments"
$dbUser = "postgres"
$dbHost = "localhost"
$dbPort = "5432"

Write-Host "Configuration:" -ForegroundColor Cyan
Write-Host "  - Base de données : $dbName" -ForegroundColor White
Write-Host "  - Utilisateur     : $dbUser" -ForegroundColor White
Write-Host "  - Hôte            : $dbHost" -ForegroundColor White
Write-Host "  - Port            : $dbPort" -ForegroundColor White
Write-Host ""

# Demander le mot de passe
$password = Read-Host "Mot de passe PostgreSQL" -AsSecureString
$BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($password)
$passwordPlain = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)

# Définir la variable d'environnement
$env:PGPASSWORD = $passwordPlain

Write-Host ""
Write-Host "📊 Exécution du script SQL..." -ForegroundColor Cyan
Write-Host ""

# Exécuter le script SQL
& $psqlPath -h $dbHost -p $dbPort -U $dbUser -d $dbName -f "init_placement_tests_FULL.sql"

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=================================" -ForegroundColor Green
    Write-Host "  ✅ INITIALISATION RÉUSSIE!" -ForegroundColor Green
    Write-Host "=================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 Données insérées :" -ForegroundColor Cyan
    Write-Host "  - 18 tests (3 matières × 6 niveaux)" -ForegroundColor White
    Write-Host "  - 180 objectifs pédagogiques" -ForegroundColor White
    Write-Host "  - 540 questions (facile, moyenne, difficile)" -ForegroundColor White
    Write-Host ""
    Write-Host "🚀 Vous pouvez maintenant démarrer l'assessment-service!" -ForegroundColor Green
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "❌ Erreur lors de l'initialisation" -ForegroundColor Red
    Write-Host "Vérifiez les messages d'erreur ci-dessus" -ForegroundColor Yellow
}

# Nettoyer le mot de passe
$env:PGPASSWORD = $null

Write-Host "Appuyez sur une touche pour continuer..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

