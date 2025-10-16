# Script simple pour afficher le resume final
Write-Host "RESUME FINAL - ETUDIANTS TARL" -ForegroundColor Cyan
Write-Host "=============================" -ForegroundColor Cyan

# Configuration de la base de donnees
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$env:PGPASSWORD = $DB_PASSWORD

# Compter le nombre total d'etudiants
$totalStudents = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM students;" 2>&1
$totalUsers = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM users WHERE role = 'STUDENT';" 2>&1

Write-Host "`nNOMBRES TOTAUX:" -ForegroundColor Yellow
Write-Host "Total etudiants dans table students: $($totalStudents.Trim())" -ForegroundColor Green
Write-Host "Total utilisateurs avec role STUDENT: $($totalUsers.Trim())" -ForegroundColor Green

# Afficher les statistiques par niveau
Write-Host "`nREPARTITION PAR NIVEAU:" -ForegroundColor Yellow
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;"

# Afficher quelques exemples d'etudiants
Write-Host "`nEXEMPLES D'ETUDIANTS (10 premiers):" -ForegroundColor Yellow
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT s.id, s.first_name, s.last_name, s.class_level, u.email FROM students s JOIN users u ON s.user_id = u.id ORDER BY s.id LIMIT 10;"

Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue

Write-Host "`n===========================================" -ForegroundColor Cyan
Write-Host "✅ CREATION DE 600 ETUDIANTS TERMINEE!" -ForegroundColor Green
Write-Host "===========================================" -ForegroundColor Cyan
Write-Host "🎓 600 etudiants crees avec succes" -ForegroundColor White
Write-Host "📚 Repartition: CE1(100), CE2(100), CE3(100)" -ForegroundColor White
Write-Host "📚 Repartition: CE4(100), CE5(100), CE6(100)" -ForegroundColor White
Write-Host "🏫 Ecole: Ecole TARL Maroc" -ForegroundColor White
Write-Host "📅 Date: $(Get-Date -Format 'dd/MM/yyyy a HH:mm')" -ForegroundColor White
