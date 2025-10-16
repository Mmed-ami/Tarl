# Script pour executer create-600-students-docker.sql sur la base Docker
Write-Host "Execution du script create-600-students-docker.sql sur la base Docker" -ForegroundColor Cyan
Write-Host "======================================================================" -ForegroundColor Cyan

# Configuration de la base de donnees DOCKER (port 5433)
$DB_HOST = "localhost"
$DB_PORT = "5433"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$env:PGPASSWORD = $DB_PASSWORD

Write-Host "`nLancement de la creation de 600 etudiants dans la base Docker..." -ForegroundColor Yellow
Write-Host "Cela peut prendre quelques minutes..." -ForegroundColor Yellow

# Executer le script SQL corrige
$startTime = Get-Date
$result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "create-600-students-docker.sql" 2>&1
$endTime = Get-Date
$duration = $endTime - $startTime

Write-Host "`nTemps d'execution: $($duration.TotalSeconds.ToString('F2')) secondes" -ForegroundColor White

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nScript execute avec succes!" -ForegroundColor Green
    
    # Afficher la sortie du script (les statistiques)
    Write-Host "`nResultats de la creation:" -ForegroundColor Cyan
    Write-Host $result -ForegroundColor White
    
    # Verifier le nombre d'etudiants crees
    Write-Host "`nVerification du nombre d'etudiants dans la base Docker..." -ForegroundColor Yellow
    $count = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM users WHERE role = 'STUDENT';" 2>&1
    Write-Host "Nombre total d'etudiants: $($count.Trim())" -ForegroundColor Green
    
} else {
    Write-Host "`nErreur lors de l'execution du script:" -ForegroundColor Red
    Write-Host $result -ForegroundColor Red
}

Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
Write-Host "`nExecution terminee!" -ForegroundColor Green

