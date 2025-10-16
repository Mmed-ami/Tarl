# Script PowerShell pour initialiser les tests de positionnement
# Ce script crée les tables et insère les données de test

Write-Host "🎯 Initialisation des Tests TARL" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan

# Configuration de la base de données
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_assessments"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

# Vérifier si PostgreSQL est installé
try {
    $psqlVersion = psql --version 2>$null
    if ($LASTEXITCODE -ne 0) {
        throw "PostgreSQL n'est pas installé ou pas dans le PATH"
    }
    Write-Host "✅ PostgreSQL détecté: $psqlVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Erreur: PostgreSQL n'est pas installé ou pas accessible" -ForegroundColor Red
    Write-Host "Veuillez installer PostgreSQL et l'ajouter au PATH" -ForegroundColor Yellow
    exit 1
}

# Fonction pour exécuter une requête SQL
function Invoke-SQL {
    param(
        [string]$Query,
        [string]$Description
    )
    
    Write-Host "🔄 $Description..." -ForegroundColor Yellow
    
    $env:PGPASSWORD = $DB_PASSWORD
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $Query 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ $Description - Succès" -ForegroundColor Green
        return $true
    } else {
        Write-Host "❌ $Description - Échec" -ForegroundColor Red
        Write-Host "Erreur: $result" -ForegroundColor Red
        return $false
    }
}

# Fonction pour exécuter un fichier SQL
function Invoke-SQLFile {
    param(
        [string]$FilePath,
        [string]$Description
    )
    
    if (-not (Test-Path $FilePath)) {
        Write-Host "❌ Fichier non trouvé: $FilePath" -ForegroundColor Red
        return $false
    }
    
    Write-Host "🔄 $Description..." -ForegroundColor Yellow
    
    $env:PGPASSWORD = $DB_PASSWORD
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f $FilePath 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ $Description - Succès" -ForegroundColor Green
        return $true
    } else {
        Write-Host "❌ $Description - Échec" -ForegroundColor Red
        Write-Host "Erreur: $result" -ForegroundColor Red
        return $false
    }
}

# Vérifier la connexion à la base de données
Write-Host "`n🔍 Vérification de la connexion à la base de données..." -ForegroundColor Cyan
$connectionTest = Invoke-SQL "SELECT version();" "Test de connexion"
if (-not $connectionTest) {
    Write-Host "❌ Impossible de se connecter à la base de données" -ForegroundColor Red
    Write-Host "Vérifiez que PostgreSQL est démarré et que les paramètres de connexion sont corrects" -ForegroundColor Yellow
    exit 1
}

# Créer les tables
Write-Host "`n📋 Création des tables..." -ForegroundColor Cyan
$schemaFile = "database\placement-tests-schema.sql"
if (-not (Invoke-SQLFile $schemaFile "Création du schéma des tests de positionnement")) {
    Write-Host "❌ Échec de la création des tables" -ForegroundColor Red
    exit 1
}

# Insérer les données de test
Write-Host "`n📊 Insertion des données de test..." -ForegroundColor Cyan
$dataFile = "database\placement-tests-questions.sql"
if (-not (Invoke-SQLFile $dataFile "Insertion des questions de test")) {
    Write-Host "❌ Échec de l'insertion des données" -ForegroundColor Red
    exit 1
}

# Vérifier les données insérées
Write-Host "`n🔍 Vérification des données..." -ForegroundColor Cyan
$verificationQueries = @(
    @{Query="SELECT COUNT(*) as tests_count FROM placement_tests WHERE subject = 'maths';"; Description="Nombre de tests de mathématiques"},
    @{Query="SELECT COUNT(*) as objectives_count FROM placement_test_objectives;"; Description="Nombre d'objectifs"},
    @{Query="SELECT COUNT(*) as questions_count FROM placement_test_questions;"; Description="Nombre de questions"}
)

foreach ($query in $verificationQueries) {
    $env:PGPASSWORD = $DB_PASSWORD
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c $query.Query
    if ($LASTEXITCODE -eq 0) {
        $count = $result.Trim()
        Write-Host "✅ $($query.Description): $count" -ForegroundColor Green
    } else {
        Write-Host "❌ Erreur lors de la vérification: $($query.Description)" -ForegroundColor Red
    }
}

# Afficher un résumé des tests créés
Write-Host "`n📋 Résumé des tests créés:" -ForegroundColor Cyan
$env:PGPASSWORD = $DB_PASSWORD
$summaryQuery = @"
SELECT 
    level_display_name as "Niveau",
    max_questions as "Questions",
    duration_minutes as "Durée (min)",
    objectives_count as "Objectifs"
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

$summary = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $summaryQuery
if ($LASTEXITCODE -eq 0) {
    Write-Host $summary -ForegroundColor White
} else {
    Write-Host "❌ Erreur lors de l'affichage du résumé" -ForegroundColor Red
}

Write-Host "`n🎉 Initialisation terminée avec succès !" -ForegroundColor Green
Write-Host "Les tests de positionnement sont maintenant disponibles dans l'interface d'administration." -ForegroundColor White
# Interface d'administration supprimée

# Nettoyer la variable d'environnement
Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
