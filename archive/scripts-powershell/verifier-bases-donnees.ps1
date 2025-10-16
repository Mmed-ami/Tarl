# Script pour verifier les bases de donnees et tables existantes
Write-Host "Verification des bases de donnees et tables TARL" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan

# Configuration de la base de donnees
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$env:PGPASSWORD = $DB_PASSWORD

# Lister toutes les bases de donnees
Write-Host "`nBases de donnees disponibles:" -ForegroundColor Yellow
psql -h $DB_HOST -p $DB_PORT -U $DB_USER -l

# Verifier si tarl_users existe
Write-Host "`nVerification de la base tarl_users:" -ForegroundColor Yellow
$checkDB = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -t -c "SELECT 1 FROM pg_database WHERE datname = 'tarl_users';" 2>&1

if ($checkDB.Trim() -eq "1") {
    Write-Host "Base de donnees tarl_users existe" -ForegroundColor Green
    
    # Lister les tables dans tarl_users
    Write-Host "`nTables dans tarl_users:" -ForegroundColor Yellow
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d tarl_users -c "\dt"
    
} else {
    Write-Host "Base de donnees tarl_users n'existe pas" -ForegroundColor Red
}

Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
Write-Host "`nVerification terminee!" -ForegroundColor Green