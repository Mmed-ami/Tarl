# Script de diagnostic pour les tests de positionnement
# Ce script vérifie la configuration et les données

Write-Host "🔍 Diagnostic des Tests TARL" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

# Configuration de la base de données
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_assessments"
$DB_USER = "postgres"
$DB_PASSWORD = "password"

# Fonction pour exécuter une requête SQL
function Invoke-SQL {
    param(
        [string]$Query,
        [string]$Description
    )
    
    Write-Host "🔄 $Description..." -ForegroundColor Yellow
    
    $env:PGPASSWORD = $DB_PASSWORD
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c $Query 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ $Description - Succès" -ForegroundColor Green
        return $result.Trim()
    } else {
        Write-Host "❌ $Description - Échec" -ForegroundColor Red
        Write-Host "Erreur: $result" -ForegroundColor Red
        return $null
    }
}

# 1. Vérifier la connexion à PostgreSQL
Write-Host "`n1️⃣ Vérification de PostgreSQL..." -ForegroundColor Cyan
try {
    $psqlVersion = psql --version 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ PostgreSQL détecté: $psqlVersion" -ForegroundColor Green
    } else {
        throw "PostgreSQL non trouvé"
    }
} catch {
    Write-Host "❌ PostgreSQL n'est pas installé ou pas dans le PATH" -ForegroundColor Red
    Write-Host "Veuillez installer PostgreSQL et l'ajouter au PATH" -ForegroundColor Yellow
    exit 1
}

# 2. Vérifier la connexion à la base de données
Write-Host "`n2️⃣ Vérification de la connexion à la base de données..." -ForegroundColor Cyan
$connectionTest = Invoke-SQL "SELECT version();" "Test de connexion"
if (-not $connectionTest) {
    Write-Host "❌ Impossible de se connecter à la base de données" -ForegroundColor Red
    Write-Host "Vérifiez que:" -ForegroundColor Yellow
    Write-Host "  - PostgreSQL est démarré" -ForegroundColor Yellow
    Write-Host "  - La base de données '$DB_NAME' existe" -ForegroundColor Yellow
    Write-Host "  - Les paramètres de connexion sont corrects" -ForegroundColor Yellow
    exit 1
}

# 3. Vérifier l'existence des tables
Write-Host "`n3️⃣ Vérification des tables..." -ForegroundColor Cyan
$tables = @(
    "placement_tests",
    "placement_test_objectives", 
    "placement_test_questions",
    "placement_test_sessions",
    "placement_test_results",
    "student_placement_levels"
)

foreach ($table in $tables) {
    $exists = Invoke-SQL "SELECT EXISTS (SELECT FROM information_schema.tables WHERE table_name = '$table');" "Vérification table $table"
    if ($exists -eq "t") {
        Write-Host "✅ Table '$table' existe" -ForegroundColor Green
    } else {
        Write-Host "❌ Table '$table' n'existe pas" -ForegroundColor Red
    }
}

# 4. Vérifier les données dans les tables
Write-Host "`n4️⃣ Vérification des données..." -ForegroundColor Cyan

$dataChecks = @(
    @{Table="placement_tests"; Query="SELECT COUNT(*) FROM placement_tests WHERE subject = 'maths';"; Description="Tests de mathématiques"},
    @{Table="placement_test_objectives"; Query="SELECT COUNT(*) FROM placement_test_objectives;"; Description="Objectifs d'apprentissage"},
    @{Table="placement_test_questions"; Query="SELECT COUNT(*) FROM placement_test_questions;"; Description="Questions de test"}
)

foreach ($check in $dataChecks) {
    $count = Invoke-SQL $check.Query "Vérification $($check.Description)"
    if ($count -and $count -gt 0) {
        Write-Host "✅ $($check.Description): $count enregistrements" -ForegroundColor Green
    } else {
        Write-Host "❌ $($check.Description): Aucune donnée trouvée" -ForegroundColor Red
    }
}

# 5. Afficher les tests disponibles
Write-Host "`n5️⃣ Tests disponibles dans la base de données..." -ForegroundColor Cyan
$testsQuery = @"
SELECT 
    level_display_name as "Niveau",
    max_questions as "Questions",
    duration_minutes as "Durée",
    is_active as "Actif"
FROM placement_tests 
WHERE subject = 'maths' 
ORDER BY 
    CASE level 
        WHEN 'pre_bases' THEN 1
        WHEN 'debutant' THEN 2
        WHEN 'intermediaire' THEN 3
        WHEN 'avance' THEN 4
        WHEN 'excellent' THEN 5
    END;
"@

$env:PGPASSWORD = $DB_PASSWORD
$tests = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $testsQuery
if ($LASTEXITCODE -eq 0) {
    Write-Host $tests -ForegroundColor White
} else {
    Write-Host "❌ Erreur lors de la récupération des tests" -ForegroundColor Red
}

# 6. Vérifier les services
Write-Host "`n6️⃣ Vérification des services..." -ForegroundColor Cyan

# Vérifier le backend
try {
    $backendResponse = Invoke-WebRequest -Uri "http://localhost:8080/api/placement-tests/subject/maths" -Method GET -TimeoutSec 5 2>$null
    if ($backendResponse.StatusCode -eq 200) {
        Write-Host "✅ Backend API accessible" -ForegroundColor Green
    } else {
        Write-Host "❌ Backend API répond avec le code: $($backendResponse.StatusCode)" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ Backend API non accessible: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Vérifiez que le service backend est démarré sur le port 8080" -ForegroundColor Yellow
}

# Vérifier le frontend
try {
    $frontendResponse = Invoke-WebRequest -Uri "http://localhost:3001" -Method GET -TimeoutSec 5 2>$null
    if ($frontendResponse.StatusCode -eq 200) {
        Write-Host "✅ Frontend accessible" -ForegroundColor Green
    } else {
        Write-Host "❌ Frontend répond avec le code: $($frontendResponse.StatusCode)" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ Frontend non accessible: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "Vérifiez que le service frontend est démarré sur le port 3001" -ForegroundColor Yellow
}

# 7. Recommandations
Write-Host "`n7️⃣ Recommandations..." -ForegroundColor Cyan

$testsCount = Invoke-SQL "SELECT COUNT(*) FROM placement_tests WHERE subject = 'maths';" "Compter les tests"
if (-not $testsCount -or $testsCount -eq "0") {
    Write-Host "🔧 Solution recommandée:" -ForegroundColor Yellow
    Write-Host "  Exécutez le script d'initialisation:" -ForegroundColor White
    Write-Host "  .\init-placement-tests.ps1" -ForegroundColor Cyan
} else {
    Write-Host "✅ Les données semblent correctes" -ForegroundColor Green
    Write-Host "Si l'interface affiche encore une erreur, vérifiez:" -ForegroundColor Yellow
    Write-Host "  - Que le backend est démarré" -ForegroundColor White
    Write-Host "  - Que l'API répond correctement" -ForegroundColor White
    Write-Host "  - Les logs du navigateur (F12 > Console)" -ForegroundColor White
}

# Nettoyer la variable d'environnement
Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue

Write-Host "`n🎯 Diagnostic terminé !" -ForegroundColor Green
