# Script PowerShell pour initialiser les tables des groupes TARL
# Author: TARL Platform Team
# Date: 2025-10-09

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Initialisation des Groupes TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration de la base de données
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "tarl_user"
$PSQL_PATH = "psql"

# Variables d'environnement PostgreSQL
$env:PGPASSWORD = "tarl_password"

Write-Host "Configuration:" -ForegroundColor Yellow
Write-Host "  Host: $DB_HOST" -ForegroundColor White
Write-Host "  Port: $DB_PORT" -ForegroundColor White
Write-Host "  Database: $DB_NAME" -ForegroundColor White
Write-Host "  User: $DB_USER" -ForegroundColor White
Write-Host ""

# Vérifier la connexion à PostgreSQL
Write-Host "1. Vérification de la connexion à PostgreSQL..." -ForegroundColor Yellow
try {
    & $PSQL_PATH -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT version();" | Out-Null
    Write-Host "   ✓ Connexion réussie" -ForegroundColor Green
} catch {
    Write-Host "   ✗ Erreur de connexion" -ForegroundColor Red
    Write-Host "   Assurez-vous que PostgreSQL est démarré et accessible" -ForegroundColor Red
    exit 1
}

Write-Host ""

# Exécuter le script SQL
Write-Host "2. Création des tables des groupes TARL..." -ForegroundColor Yellow
try {
    & $PSQL_PATH -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "tarl-groups-schema.sql"
    Write-Host "   ✓ Tables créées avec succès" -ForegroundColor Green
} catch {
    Write-Host "   ✗ Erreur lors de la création des tables" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}

Write-Host ""

# Vérifier les tables créées
Write-Host "3. Vérification des tables créées..." -ForegroundColor Yellow
$tables = @("tarl_groups", "tarl_group_students")
foreach ($table in $tables) {
    try {
        $result = & $PSQL_PATH -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name = '$table';"
        if ($result.Trim() -eq "1") {
            Write-Host "   ✓ Table $table existe" -ForegroundColor Green
        } else {
            Write-Host "   ✗ Table $table n'existe pas" -ForegroundColor Red
        }
    } catch {
        Write-Host "   ✗ Erreur lors de la vérification de $table" -ForegroundColor Red
    }
}

Write-Host ""

# Afficher les statistiques
Write-Host "4. Statistiques des groupes TARL:" -ForegroundColor Yellow
try {
    $count = & $PSQL_PATH -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM tarl_groups;"
    Write-Host "   Groupes TARL: $($count.Trim())" -ForegroundColor White
    
    $studentCount = & $PSQL_PATH -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM tarl_group_students;"
    Write-Host "   Élèves assignés: $($studentCount.Trim())" -ForegroundColor White
} catch {
    Write-Host "   ⚠ Impossible de récupérer les statistiques" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  ✓ Initialisation terminée!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Prochaines étapes:" -ForegroundColor Yellow
Write-Host "1. Les groupes TARL seront créés automatiquement après les tests de positionnement" -ForegroundColor White
Write-Host "2. Les enseignants pourront voir leurs groupes dans leur tableau de bord" -ForegroundColor White
Write-Host "3. Les élèves seront assignés automatiquement selon leur niveau" -ForegroundColor White
Write-Host ""

# Nettoyer la variable d'environnement
Remove-Item Env:\PGPASSWORD

