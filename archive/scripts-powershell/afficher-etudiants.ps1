# Script pour afficher les etudiants existants dans la base de donnees TARL
Write-Host "Affichage des etudiants existants dans la base de donnees TARL" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan

# Configuration de la base de donnees
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

# Test de connexion
Write-Host "Test de connexion a la base de donnees..." -ForegroundColor Yellow
$env:PGPASSWORD = $DB_PASSWORD
$result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT version();" 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "Echec de la connexion a la base de donnees" -ForegroundColor Red
    Write-Host "Erreur: $result" -ForegroundColor Red
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    exit 1
}

Write-Host "Connexion reussie a la base de donnees" -ForegroundColor Green

# Verifier l'existence de la table students
Write-Host "`nVerification de la table students..." -ForegroundColor Yellow
$checkTable = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'students');" 2>&1

if ($LASTEXITCODE -ne 0 -or $checkTable.Trim() -ne "t") {
    Write-Host "La table 'students' n'existe pas dans la base de donnees" -ForegroundColor Red
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    exit 1
}

Write-Host "Table 'students' trouvee" -ForegroundColor Green

# Compter le nombre total d'etudiants
Write-Host "`nCalcul du nombre total d'etudiants..." -ForegroundColor Yellow
$totalCount = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -t -c "SELECT COUNT(*) FROM students;" 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "Erreur lors du comptage des etudiants" -ForegroundColor Red
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    exit 1
}

$totalStudents = $totalCount.Trim()
Write-Host "Nombre total d'etudiants: $totalStudents" -ForegroundColor Green

if ([int]$totalStudents -eq 0) {
    Write-Host "`nAucun etudiant trouve dans la base de donnees" -ForegroundColor Yellow
    Write-Host "Vous pouvez executer le script create-600-students.sql pour creer des etudiants de test" -ForegroundColor Cyan
    Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue
    exit 0
}

# Afficher les statistiques par niveau
Write-Host "`nSTATISTIQUES PAR NIVEAU:" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan

$statsQuery = @"
SELECT 
    class_level as "Niveau",
    COUNT(*) as "Nombre",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 1) || '%' as "Pourcentage"
FROM students 
GROUP BY class_level 
ORDER BY class_level;
"@

$stats = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $statsQuery 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $stats -ForegroundColor White
} else {
    Write-Host "Erreur lors de la recuperation des statistiques" -ForegroundColor Red
}

# Afficher les statistiques par statut
Write-Host "`nSTATISTIQUES PAR STATUT:" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan

$statusQuery = @"
SELECT 
    status as "Statut",
    COUNT(*) as "Nombre",
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students), 1) || '%' as "Pourcentage"
FROM students 
GROUP BY status 
ORDER BY status;
"@

$statusStats = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $statusQuery 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $statusStats -ForegroundColor White
} else {
    Write-Host "Erreur lors de la recuperation des statistiques de statut" -ForegroundColor Red
}

# Afficher les premiers etudiants (exemples)
Write-Host "`nEXEMPLES D'ETUDIANTS (10 premiers):" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan

$examplesQuery = @"
SELECT 
    s.id as "ID",
    s.first_name || ' ' || s.last_name as "Nom complet",
    s.class_level as "Niveau",
    u.email as "Email",
    TO_CHAR(s.date_of_birth, 'DD/MM/YYYY') as "Date naissance",
    s.status as "Statut",
    TO_CHAR(s.enrollment_date, 'DD/MM/YYYY') as "Date inscription"
FROM students s
JOIN users u ON s.user_id = u.id
ORDER BY s.id
LIMIT 10;
"@

$examples = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $examplesQuery 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $examples -ForegroundColor White
} else {
    Write-Host "Erreur lors de la recuperation des exemples" -ForegroundColor Red
}

# Afficher les derniers etudiants inscrits
Write-Host "`nDERNIERS ETUDIANTS INSCRITS (5 derniers):" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan

$recentQuery = @"
SELECT 
    s.id as "ID",
    s.first_name || ' ' || s.last_name as "Nom complet",
    s.class_level as "Niveau",
    u.email as "Email",
    TO_CHAR(s.enrollment_date, 'DD/MM/YYYY') as "Date inscription"
FROM students s
JOIN users u ON s.user_id = u.id
ORDER BY s.enrollment_date DESC, s.id DESC
LIMIT 5;
"@

$recent = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $recentQuery 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host $recent -ForegroundColor White
} else {
    Write-Host "Erreur lors de la recuperation des derniers etudiants" -ForegroundColor Red
}

# Afficher un resume final
Write-Host "`nRESUME FINAL:" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "Total d'etudiants: $totalStudents" -ForegroundColor Green
Write-Host "Base de donnees: $DB_NAME" -ForegroundColor White
Write-Host "Ecole: Ecole TARL Maroc" -ForegroundColor White
Write-Host "Date de generation: $(Get-Date -Format 'dd/MM/yyyy a HH:mm')" -ForegroundColor White

# Nettoyer la variable d'environnement
Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue

Write-Host "`nAffichage termine avec succes!" -ForegroundColor Green
Write-Host "Pour voir plus de details, vous pouvez executer des requetes SQL directement" -ForegroundColor Cyan