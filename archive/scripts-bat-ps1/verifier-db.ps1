# Verification de tarl_assessments
Write-Host ""
Write-Host "=================================================================="
Write-Host "   VERIFICATION - BASE DE DONNEES tarl_assessments"
Write-Host "=================================================================="
Write-Host ""

# Test connexion
Write-Host "Test de connexion..." -ForegroundColor Yellow
docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "SELECT current_database();" 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host "Connexion reussie" -ForegroundColor Green
} else {
    Write-Host "Erreur de connexion" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "LISTE DES TABLES AVEC NOMBRE DE LIGNES:" -ForegroundColor Yellow
Write-Host "=================================================================="

# Obtenir toutes les tables
$tables = docker exec tarl_postgres psql -U postgres -d tarl_assessments -t -A -c "SELECT table_name FROM information_schema.tables WHERE table_schema = 'public' AND table_type = 'BASE TABLE' ORDER BY table_name;"

$tableData = @()

foreach ($table in $tables) {
    if ($table.Trim()) {
        $tableName = $table.Trim()
        $count = docker exec tarl_postgres psql -U postgres -d tarl_assessments -t -A -c "SELECT COUNT(*) FROM $tableName;"
        $tableData += [PSCustomObject]@{
            Table = $tableName
            Lignes = [int]$count.Trim()
        }
    }
}

# Trier et afficher
$tableData | Sort-Object -Property Lignes -Descending | Format-Table -AutoSize

Write-Host ""
Write-Host "STATISTIQUES:" -ForegroundColor Yellow
$totalRows = ($tableData | Measure-Object -Property Lignes -Sum).Sum
$tablesWithData = ($tableData | Where-Object { $_.Lignes -gt 0 }).Count
$emptyTables = ($tableData | Where-Object { $_.Lignes -eq 0 }).Count

Write-Host "Total lignes: $totalRows"
Write-Host "Tables avec donnees: $tablesWithData" -ForegroundColor Green
Write-Host "Tables vides: $emptyTables" -ForegroundColor Yellow

Write-Host ""
Write-Host "=================================================================="
Write-Host "   VERIFICATION TERMINEE"
Write-Host "=================================================================="
Write-Host ""


