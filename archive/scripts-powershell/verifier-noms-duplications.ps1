# Script pour vérifier les duplications de noms dans la base de données
# Vérifie combien de fois chaque nom de famille apparaît

Write-Host "=== Vérification des duplications de noms dans la base de données ===" -ForegroundColor Cyan
Write-Host ""

# Configuration de la base de données
$dbHost = "localhost"
$dbPort = "5433"
$dbName = "tarl_users"
$dbUser = "postgres"
$env:PGPASSWORD = "SecureP@ssw0rd2023"

Write-Host "Connexion à la base de données..." -ForegroundColor Yellow

# Requête SQL pour vérifier les duplications de noms
$query = @"
SELECT 
    last_name,
    COUNT(*) as nombre_occurrences,
    STRING_AGG(first_name, ', ') as prenoms
FROM students
GROUP BY last_name
ORDER BY nombre_occurrences DESC, last_name;
"@

Write-Host "Analyse des noms de famille..." -ForegroundColor Yellow
Write-Host ""

# Exécuter la requête
$result = & psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -c $query

if ($LASTEXITCODE -eq 0) {
    Write-Host $result -ForegroundColor White
    Write-Host ""
    
    # Statistiques
    Write-Host "=== Statistiques des duplications ===" -ForegroundColor Cyan
    
    $statsQuery = @"
SELECT 
    'Total étudiants' as statistique,
    COUNT(*) as valeur
FROM students
UNION ALL
SELECT 
    'Noms uniques' as statistique,
    COUNT(DISTINCT last_name) as valeur
FROM students
UNION ALL
SELECT 
    'Noms avec 1 occurrence' as statistique,
    COUNT(*) as valeur
FROM (
    SELECT last_name, COUNT(*) as cnt
    FROM students
    GROUP BY last_name
    HAVING COUNT(*) = 1
) sub
UNION ALL
SELECT 
    'Noms avec 2 occurrences' as statistique,
    COUNT(*) as valeur
FROM (
    SELECT last_name, COUNT(*) as cnt
    FROM students
    GROUP BY last_name
    HAVING COUNT(*) = 2
) sub
UNION ALL
SELECT 
    'Noms avec 3+ occurrences' as statistique,
    COUNT(*) as valeur
FROM (
    SELECT last_name, COUNT(*) as cnt
    FROM students
    GROUP BY last_name
    HAVING COUNT(*) >= 3
) sub
UNION ALL
SELECT 
    'Max occurrences d''un nom' as statistique,
    MAX(cnt) as valeur
FROM (
    SELECT last_name, COUNT(*) as cnt
    FROM students
    GROUP BY last_name
) sub;
"@
    
    $stats = & psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -c $statsQuery
    Write-Host $stats -ForegroundColor Green
    
    Write-Host ""
    Write-Host "=== Noms qui dépassent 2 occurrences ===" -ForegroundColor Red
    
    $tooManyQuery = @"
SELECT 
    last_name,
    COUNT(*) as nombre_occurrences
FROM students
GROUP BY last_name
HAVING COUNT(*) > 2
ORDER BY nombre_occurrences DESC;
"@
    
    $tooMany = & psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -c $tooManyQuery
    Write-Host $tooMany -ForegroundColor Red
    
} else {
    Write-Host "Erreur lors de la connexion à la base de données" -ForegroundColor Red
}

Write-Host ""
Write-Host "Analyse terminée!" -ForegroundColor Green

