# Script pour preparer la table students avant d'executer create-600-students.sql
Write-Host "Preparation de la table students" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan

# Configuration de la base de donnees
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$env:PGPASSWORD = $DB_PASSWORD

# Verifier si la table students existe
Write-Host "`nVerification de l'existence de la table students..." -ForegroundColor Yellow
$checkTable = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'students');" 2>&1

if ($checkTable.Trim() -eq "t") {
    Write-Host "Table students existe deja" -ForegroundColor Green
} else {
    Write-Host "Table students n'existe pas - Creation en cours..." -ForegroundColor Yellow
    
    # Executer le schema user-service pour creer la table students
    Write-Host "Execution du schema user-service-schema.sql..." -ForegroundColor Yellow
    $schemaResult = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "database/user-service-schema.sql" 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Schema execute avec succes" -ForegroundColor Green
        
        # Verifier que la table a ete creee
        $checkTable2 = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'students');" 2>&1
        
        if ($checkTable2.Trim() -eq "t") {
            Write-Host "Table students creee avec succes" -ForegroundColor Green
        } else {
            Write-Host "Erreur: Table students n'a pas ete creee" -ForegroundColor Red
        }
    } else {
        Write-Host "Erreur lors de l'execution du schema:" -ForegroundColor Red
        Write-Host $schemaResult -ForegroundColor Red
    }
}

# Afficher la structure de la table students si elle existe
Write-Host "`nStructure de la table students:" -ForegroundColor Yellow
$structure = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "\d students" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $structure -ForegroundColor White
} else {
    Write-Host "Impossible d'afficher la structure de la table students" -ForegroundColor Red
}

Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
Write-Host "`nPreparation terminee!" -ForegroundColor Green
