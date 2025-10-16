# Script PowerShell pour remplir les réponses des élèves CE6
# Exécute le script SQL pour générer des réponses variées

$env:PGPASSWORD = "SecureP@ssw0rd2023"
$dbHost = "localhost"
$dbPort = "5433"
$dbUser = "postgres"
$dbName = "tarl_assessments"

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "REMPLISSAGE DES RÉPONSES ÉLÈVES CE6" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Exécution du script SQL..." -ForegroundColor Yellow
Write-Host ""

# Exécuter le script SQL
psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -f "remplir-reponses-ce6.sql"

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "REMPLISSAGE TERMINÉ" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Vérification des données..." -ForegroundColor Yellow
Write-Host ""

# Afficher un résumé final
psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -c "SELECT COUNT(DISTINCT student_id) as total_etudiants_ce6, COUNT(*) as total_reponses FROM student_responses WHERE level = 'CE6';"

Write-Host ""
Write-Host "✓ Script exécuté avec succès!" -ForegroundColor Green
Write-Host ""
Write-Host "Pour voir les résultats détaillés:" -ForegroundColor Cyan
Write-Host "  pwsh -File .\afficher-reponses-etudiants.ps1" -ForegroundColor Gray

