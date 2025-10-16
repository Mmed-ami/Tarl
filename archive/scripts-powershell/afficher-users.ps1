# Script pour afficher les utilisateurs dans la table users
Write-Host "Affichage des utilisateurs dans la base de donnees TARL" -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan

# Configuration de la base de donnees
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$env:PGPASSWORD = $DB_PASSWORD

# Afficher tous les utilisateurs
Write-Host "`nTous les utilisateurs:" -ForegroundColor Yellow
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT id, email, role, is_active, created_at FROM users ORDER BY id;"

# Afficher les statistiques par role
Write-Host "`nStatistiques par role:" -ForegroundColor Yellow
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT role, COUNT(*) as nombre FROM users GROUP BY role ORDER BY role;"

# Afficher les etudiants (role = STUDENT)
Write-Host "`nEtudiants (role = STUDENT):" -ForegroundColor Yellow
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT id, email, is_active, created_at FROM users WHERE role = 'STUDENT' ORDER BY id LIMIT 10;"

# Compter le nombre total d'etudiants
$studentCount = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM users WHERE role = 'STUDENT';" 2>&1
$studentCount = $studentCount.Trim()
Write-Host "`nNombre total d'etudiants: $studentCount" -ForegroundColor Green

Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
Write-Host "`nAffichage termine!" -ForegroundColor Green
