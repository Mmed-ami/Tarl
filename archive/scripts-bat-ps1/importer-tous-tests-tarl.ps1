# =====================================================
# SCRIPT D'IMPORTATION COMPLÈTE DES TESTS TARL
# =====================================================
# Importe tous les tests de positionnement CE1-CE6
# =====================================================

Write-Host ""
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "   IMPORTATION DES TESTS TARL - MATHÉMATIQUES UNIQUEMENT" -ForegroundColor Cyan
Write-Host "   Niveaux CE1 à CE6" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "⚠️  NOTE : Ce script importe UNIQUEMENT les tests de MATHS" -ForegroundColor Yellow
Write-Host "   Pour Français et Arabe, utilisez les scripts spécifiques" -ForegroundColor Yellow
Write-Host ""

# Vérifier que PostgreSQL est accessible
$pgAvailable = psql --version 2>$null
if (-not $pgAvailable) {
    Write-Host "❌ ERREUR : PostgreSQL (psql) n'est pas accessible" -ForegroundColor Red
    Write-Host "   Assurez-vous que PostgreSQL 15 est installé et dans le PATH" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ PostgreSQL détecté" -ForegroundColor Green
Write-Host ""

# Paramètres de connexion
$DB_HOST = "localhost"
$DB_PORT = "5433"
$DB_NAME = "tarl_assessments"
$DB_USER = "tarl_user"

Write-Host "📋 Paramètres de connexion :" -ForegroundColor Cyan
Write-Host "   Host     : $DB_HOST"
Write-Host "   Port     : $DB_PORT"
Write-Host "   Database : $DB_NAME"
Write-Host "   User     : $DB_USER"
Write-Host ""

# Demander le mot de passe
$env:PGPASSWORD = Read-Host "🔑 Entrez le mot de passe pour $DB_USER" -AsSecureString | ConvertFrom-SecureString -AsPlainText

# Tester la connexion
Write-Host "🔍 Test de connexion..." -ForegroundColor Yellow
$testQuery = "SELECT 1;"
$testResult = echo $testQuery | psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Erreur de connexion à la base de données" -ForegroundColor Red
    Write-Host $testResult -ForegroundColor Red
    exit 1
}

Write-Host "✅ Connexion réussie !" -ForegroundColor Green
Write-Host ""

# Fonction pour exécuter un fichier SQL
function Execute-SQLFile {
    param(
        [string]$FilePath,
        [string]$Description
    )
    
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    Write-Host "📝 $Description" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    Write-Host ""
    
    if (-not (Test-Path $FilePath)) {
        Write-Host "❌ Fichier introuvable : $FilePath" -ForegroundColor Red
        return $false
    }
    
    Write-Host "📂 Fichier : $FilePath" -ForegroundColor Gray
    Write-Host "⏳ Exécution en cours..." -ForegroundColor Yellow
    Write-Host ""
    
    $result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f $FilePath 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ Importation réussie !" -ForegroundColor Green
        Write-Host ""
        return $true
    } else {
        Write-Host "❌ Erreur lors de l'importation" -ForegroundColor Red
        Write-Host $result -ForegroundColor Red
        Write-Host ""
        return $false
    }
}

# =====================================================
# IMPORTATION SÉQUENTIELLE
# =====================================================

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║          DÉBUT DE L'IMPORTATION DES TESTS                 ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$startTime = Get-Date
$successCount = 0
$totalFiles = 3

# Étape 1 : Tests CE1-CE2
$file1 = "database/tests-tarl-complets-ce1-ce6.sql"
if (Execute-SQLFile -FilePath $file1 -Description "ÉTAPE 1/3 : Importation CE1-CE2") {
    $successCount++
}

Start-Sleep -Seconds 2

# Étape 2 : Tests CE3-CE4
$file2 = "database/tests-tarl-ce3-ce6.sql"
if (Execute-SQLFile -FilePath $file2 -Description "ÉTAPE 2/3 : Importation CE3-CE4") {
    $successCount++
}

Start-Sleep -Seconds 2

# Étape 3 : Tests CE5-CE6
$file3 = "database/tests-tarl-ce5-ce6-final.sql"
if (Execute-SQLFile -FilePath $file3 -Description "ÉTAPE 3/3 : Importation CE5-CE6") {
    $successCount++
}

# =====================================================
# RÉSULTATS FINAUX
# =====================================================

$endTime = Get-Date
$duration = $endTime - $startTime

Write-Host ""
Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                   RÉSULTATS FINAUX                         ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

if ($successCount -eq $totalFiles) {
    Write-Host "🎉 SUCCÈS COMPLET ! 🎉" -ForegroundColor Green
    Write-Host ""
    Write-Host "✅ $successCount/$totalFiles fichiers importés avec succès" -ForegroundColor Green
    Write-Host "⏱️  Durée totale : $($duration.TotalSeconds.ToString('F2')) secondes" -ForegroundColor Cyan
    Write-Host ""
    
    # Afficher les statistiques
    Write-Host "📊 STATISTIQUES DES TESTS IMPORTÉS :" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    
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
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    Write-Host ""
    Write-Host "✨ Les tests TARL de MATHÉMATIQUES sont maintenant disponibles !" -ForegroundColor Green
    Write-Host ""
    Write-Host "📌 Prochaines étapes :" -ForegroundColor Yellow
    Write-Host "   1. Importer les tests de Français (database\import_test_ce6_francais_complete.sql)" -ForegroundColor White
    Write-Host "   2. Importer les tests d'Arabe (database\import_test_ce6_arabe_complete.sql)" -ForegroundColor White
    Write-Host "   3. Tester les endpoints API" -ForegroundColor White
    Write-Host "   4. Valider avec les 18 professeurs (6 maths, 6 français, 6 arabe)" -ForegroundColor White
    Write-Host ""
    
} else {
    Write-Host "⚠️  IMPORTATION PARTIELLE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "✅ $successCount/$totalFiles fichiers importés" -ForegroundColor Yellow
    Write-Host "❌ $($totalFiles - $successCount) fichier(s) en erreur" -ForegroundColor Red
    Write-Host ""
    Write-Host "Consultez les messages d'erreur ci-dessus pour plus de détails." -ForegroundColor Gray
    Write-Host ""
}

Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Nettoyer le mot de passe de l'environnement
$env:PGPASSWORD = $null

