# Script de test de connexion à la base de données
Write-Host "🔍 Test de connexion à la base de données TARL" -ForegroundColor Cyan

# Configuration de la base de données
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_assessments"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

# Test de connexion
Write-Host "🔄 Test de connexion..." -ForegroundColor Yellow
$env:PGPASSWORD = $DB_PASSWORD
$result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT version();" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Connexion réussie" -ForegroundColor Green
} else {
    Write-Host "❌ Échec de la connexion" -ForegroundColor Red
    Write-Host "Erreur: $result" -ForegroundColor Red
    exit 1
}

# Test des tables
Write-Host "`n🔄 Test des tables..." -ForegroundColor Yellow
$tables = @("placement_tests", "placement_test_objectives", "placement_test_questions")

foreach ($table in $tables) {
    $query = "SELECT COUNT(*) FROM $table;"
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c $query 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        $count = $result.Trim()
        Write-Host "✅ Table $table : $count enregistrements" -ForegroundColor Green
    } else {
        Write-Host "❌ Erreur table $table : $result" -ForegroundColor Red
    }
}

# Test des données de mathématiques
Write-Host "`n🔄 Test des données de mathématiques..." -ForegroundColor Yellow
$query = "SELECT COUNT(*) FROM placement_tests WHERE subject = 'maths' AND is_active = true;"
$result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c $query 2>&1

if ($LASTEXITCODE -eq 0) {
    $count = $result.Trim()
    Write-Host "✅ Tests de mathématiques actifs : $count" -ForegroundColor Green
} else {
    Write-Host "❌ Erreur : $result" -ForegroundColor Red
}

# Test de l'API
Write-Host "`n🔄 Test de l'API..." -ForegroundColor Yellow
$apiResult = curl -s http://localhost:8082/api/placement-tests/subject/maths 2>&1

if ($LASTEXITCODE -eq 0) {
    if ($apiResult -eq "[]") {
        Write-Host "⚠️ API répond mais retourne un tableau vide" -ForegroundColor Yellow
    } else {
        Write-Host "✅ API répond avec des données" -ForegroundColor Green
    }
    Write-Host "Réponse API: $apiResult" -ForegroundColor White
} else {
    Write-Host "❌ Erreur API : $apiResult" -ForegroundColor Red
}

Write-Host "`n🎯 Test terminé !" -ForegroundColor Cyan

# Nettoyer la variable d'environnement
Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue


