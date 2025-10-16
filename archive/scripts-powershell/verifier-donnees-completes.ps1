# Script pour vérifier toutes les données des étudiants
$env:PGPASSWORD = "SecureP@ssw0rd2023"
$dbHost = "localhost"
$dbPort = "5433"
$dbUser = "postgres"

Write-Host "========================================" -ForegroundColor Green
Write-Host "VÉRIFICATION COMPLÈTE DES DONNÉES TARL" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

# Vérifier les bases de données existantes
Write-Host "=== BASES DE DONNÉES EXISTANTES ===" -ForegroundColor Cyan
$dbQuery = "SELECT datname FROM pg_database WHERE datname LIKE 'tarl%';"
psql -h $dbHost -p $dbPort -U $dbUser -d postgres -c $dbQuery

Write-Host ""
Write-Host "=== TABLES DANS tarl_assessments ===" -ForegroundColor Cyan
$tablesQuery = "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' ORDER BY table_name;"
psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $tablesQuery

Write-Host ""
Write-Host "=== COMPTAGE DES DONNÉES ===" -ForegroundColor Yellow
Write-Host ""

# Compter les enregistrements dans chaque table importante
$tables = @(
    @{Name="test_results"; DB="tarl_assessments"},
    @{Name="test_sessions"; DB="tarl_assessments"},
    @{Name="student_levels"; DB="tarl_assessments"},
    @{Name="assessments"; DB="tarl_assessments"},
    @{Name="assessment_questions"; DB="tarl_assessments"}
)

foreach ($table in $tables) {
    Write-Host "Table: $($table.Name) ($($table.DB))" -ForegroundColor White
    $countQuery = "SELECT COUNT(*) as count FROM $($table.Name);"
    try {
        $count = psql -h $dbHost -p $dbPort -U $dbUser -d $($table.DB) -t -c $countQuery
        Write-Host "  → $count enregistrements" -ForegroundColor Gray
    } catch {
        Write-Host "  → Erreur: $_" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "=== STUDENT_LEVELS ===" -ForegroundColor Yellow
$levelsQuery = @"
SELECT 
    sl.id,
    sl.student_id,
    sl.subject,
    sl.level,
    sl.last_updated
FROM student_levels sl
ORDER BY sl.last_updated DESC
LIMIT 20;
"@

psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $levelsQuery

Write-Host ""
Write-Host "=== ASSESSMENTS (ÉVALUATIONS) ===" -ForegroundColor Yellow
$assessmentsQuery = @"
SELECT 
    a.id,
    a.user_id,
    a.subject,
    a.skill_level,
    a.status,
    a.score,
    a.created_at
FROM assessments a
ORDER BY a.created_at DESC
LIMIT 20;
"@

psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $assessmentsQuery

Write-Host ""
Write-Host "=== DONNÉES UTILISATEURS ===" -ForegroundColor Yellow
$usersCountQuery = "SELECT role, COUNT(*) as count FROM users GROUP BY role;"
Write-Host "Comptage par rôle:" -ForegroundColor White
psql -h $dbHost -p $dbPort -U $dbUser -d tarl_users -c $usersCountQuery

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "FIN DE LA VÉRIFICATION" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green

