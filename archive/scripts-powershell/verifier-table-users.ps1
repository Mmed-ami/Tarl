# Script pour verifier la structure de la table users
Write-Host "Verification de la structure de la table users" -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan

# Configuration de la base de donnees
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$env:PGPASSWORD = $DB_PASSWORD

# Afficher la structure de la table users
Write-Host "`nStructure de la table users:" -ForegroundColor Yellow
$structure = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "\d users" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $structure -ForegroundColor White
} else {
    Write-Host "Erreur lors de l'affichage de la structure" -ForegroundColor Red
}

# Compter les utilisateurs actuels
Write-Host "`nNombre d'utilisateurs actuels:" -ForegroundColor Yellow
$userCount = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM users;" 2>&1
Write-Host "Total utilisateurs: $($userCount.Trim())" -ForegroundColor White

# Compter les etudiants actuels
Write-Host "`nNombre d'etudiants actuels:" -ForegroundColor Yellow
$studentCount = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM users WHERE role = 'STUDENT';" 2>&1
Write-Host "Total etudiants: $($studentCount.Trim())" -ForegroundColor White

# Compter les etudiants dans la table students
Write-Host "`nNombre d'etudiants dans la table students:" -ForegroundColor Yellow
$studentsTableCount = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM students;" 2>&1
Write-Host "Total dans table students: $($studentsTableCount.Trim())" -ForegroundColor White

Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
Write-Host "`nVerification terminee!" -ForegroundColor Green
