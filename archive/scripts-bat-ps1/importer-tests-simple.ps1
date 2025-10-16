# Script d'importation simple des tests TARL
# Sans caracteres speciaux pour eviter les problemes d'encodage

Write-Host ""
Write-Host "============================================================"
Write-Host "   IMPORTATION DES TESTS TARL - NIVEAUX CE1 A CE6"
Write-Host "============================================================"
Write-Host ""

# Parametres de connexion
$DB_HOST = "localhost"
$DB_PORT = "5433"
$DB_NAME = "tarl_assessments"
$DB_USER = "tarl_user"

Write-Host "Parametres de connexion :"
Write-Host "  Host     : $DB_HOST"
Write-Host "  Port     : $DB_PORT"
Write-Host "  Database : $DB_NAME"
Write-Host "  User     : $DB_USER"
Write-Host ""

# Demander le mot de passe
$SecurePassword = Read-Host "Entrez le mot de passe pour $DB_USER" -AsSecureString
$BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($SecurePassword)
$env:PGPASSWORD = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)

# Tester la connexion
Write-Host "Test de connexion..."
$testQuery = "SELECT 1;"
$testResult = echo $testQuery | psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "ERREUR : Connexion impossible" -ForegroundColor Red
    Write-Host $testResult -ForegroundColor Red
    exit 1
}

Write-Host "Connexion reussie !" -ForegroundColor Green
Write-Host ""

# Fonction pour executer un fichier SQL
function Execute-SQLFile {
    param(
        [string]$FilePath,
        [string]$Description
    )
    
    Write-Host "========================================================"
    Write-Host "$Description"
    Write-Host "========================================================"
    Write-Host ""
    
    if (-not (Test-Path $FilePath)) {
        Write-Host "ERREUR : Fichier introuvable : $FilePath" -ForegroundColor Red
        return $false
    }
    
    Write-Host "Fichier : $FilePath"
    Write-Host "Execution en cours..."
    Write-Host ""
    
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f $FilePath 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Importation reussie !" -ForegroundColor Green
        Write-Host ""
        return $true
    } else {
        Write-Host "ERREUR lors de l'importation" -ForegroundColor Red
        Write-Host $result -ForegroundColor Red
        Write-Host ""
        return $false
    }
}

# IMPORTATION
Write-Host ""
Write-Host "=========================================="
Write-Host "  DEBUT DE L'IMPORTATION DES TESTS"
Write-Host "=========================================="
Write-Host ""

$startTime = Get-Date
$successCount = 0
$totalFiles = 3

# Etape 1 : Tests CE1-CE2
$file1 = "database/tests-tarl-complets-ce1-ce6.sql"
if (Execute-SQLFile -FilePath $file1 -Description "ETAPE 1/3 : Importation CE1-CE2") {
    $successCount++
}

Start-Sleep -Seconds 2

# Etape 2 : Tests CE3-CE4
$file2 = "database/tests-tarl-ce3-ce6.sql"
if (Execute-SQLFile -FilePath $file2 -Description "ETAPE 2/3 : Importation CE3-CE4") {
    $successCount++
}

Start-Sleep -Seconds 2

# Etape 3 : Tests CE5-CE6
$file3 = "database/tests-tarl-ce5-ce6-final.sql"
if (Execute-SQLFile -FilePath $file3 -Description "ETAPE 3/3 : Importation CE5-CE6") {
    $successCount++
}

# RESULTATS FINAUX
$endTime = Get-Date
$duration = $endTime - $startTime

Write-Host ""
Write-Host "=========================================="
Write-Host "         RESULTATS FINAUX"
Write-Host "=========================================="
Write-Host ""

if ($successCount -eq $totalFiles) {
    Write-Host "SUCCES COMPLET !" -ForegroundColor Green
    Write-Host ""
    Write-Host "$successCount/$totalFiles fichiers importes avec succes" -ForegroundColor Green
    Write-Host "Duree totale : $($duration.TotalSeconds.ToString('F2')) secondes"
    Write-Host ""
    
    # Afficher les statistiques
    Write-Host "STATISTIQUES DES TESTS IMPORTES :"
    Write-Host "=================================="
    
    $statsQuery = @"
SELECT 
    level,
    max_questions,
    objectives_count,
    duration_minutes
FROM placement_tests
WHERE subject = 'maths' AND is_active = true
ORDER BY 
    CASE level
        WHEN 'CE1' THEN 1
        WHEN 'CE2' THEN 2
        WHEN 'CE3' THEN 3
        WHEN 'CE4' THEN 4
        WHEN 'CE5' THEN 5
        WHEN 'CE6' THEN 6
    END;
"@
    
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $statsQuery
    
    Write-Host ""
    Write-Host "=================================="
    Write-Host ""
    Write-Host "Les tests TARL sont maintenant disponibles !" -ForegroundColor Green
    Write-Host ""
    
} else {
    Write-Host "IMPORTATION PARTIELLE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "$successCount/$totalFiles fichiers importes" -ForegroundColor Yellow
    Write-Host "$($totalFiles - $successCount) fichier(s) en erreur" -ForegroundColor Red
    Write-Host ""
}

Write-Host "=========================================="
Write-Host ""

# Nettoyer le mot de passe
$env:PGPASSWORD = $null

