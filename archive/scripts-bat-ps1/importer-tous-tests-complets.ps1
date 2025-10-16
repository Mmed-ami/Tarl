# =====================================================
# SCRIPT D'IMPORTATION COMPLÈTE - TOUTES MATIÈRES
# =====================================================
# Importe les tests de positionnement TARL pour :
# - Mathématiques (CE1-CE6)
# - Français (CE6)
# - Arabe (CE6)
# =====================================================

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "   IMPORTATION COMPLÈTE DES TESTS TARL" -ForegroundColor Cyan
Write-Host "   Toutes Matières - Tous Niveaux" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "📚 Matières concernées :" -ForegroundColor Yellow
Write-Host "   • Mathématiques (CE1 à CE6)" -ForegroundColor White
Write-Host "   • Français (CE6)" -ForegroundColor White
Write-Host "   • Arabe (CE6)" -ForegroundColor White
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
$totalFiles = 6

# =====================================================
# PARTIE 1 : MATHÉMATIQUES CE1-CE6
# =====================================================

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host "   PARTIE 1/3 : MATHÉMATIQUES (CE1-CE6)" -ForegroundColor Magenta
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host ""

$file1 = "database/tests-tarl-complets-ce1-ce6.sql"
if (Execute-SQLFile -FilePath $file1 -Description "MATHS ÉTAPE 1/3 : CE1-CE2") {
    $successCount++
}
Start-Sleep -Seconds 1

$file2 = "database/tests-tarl-ce3-ce6.sql"
if (Execute-SQLFile -FilePath $file2 -Description "MATHS ÉTAPE 2/3 : CE3-CE4") {
    $successCount++
}
Start-Sleep -Seconds 1

$file3 = "database/tests-tarl-ce5-ce6-final.sql"
if (Execute-SQLFile -FilePath $file3 -Description "MATHS ÉTAPE 3/3 : CE5-CE6") {
    $successCount++
}
Start-Sleep -Seconds 1

# =====================================================
# PARTIE 2 : FRANÇAIS CE6
# =====================================================

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host "   PARTIE 2/3 : FRANÇAIS (CE6)" -ForegroundColor Magenta
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host ""

$file4 = "database/import_test_ce6_francais_complete.sql"
if (Test-Path $file4) {
    if (Execute-SQLFile -FilePath $file4 -Description "FRANÇAIS : Test CE6 Complet") {
        $successCount++
    }
} else {
    Write-Host "⚠️  Fichier non trouvé : $file4" -ForegroundColor Yellow
    Write-Host "   Le test de Français CE6 n'a pas été importé" -ForegroundColor Yellow
    Write-Host ""
}
Start-Sleep -Seconds 1

# =====================================================
# PARTIE 3 : ARABE CE6
# =====================================================

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host "   PARTIE 3/3 : ARABE (CE6)" -ForegroundColor Magenta
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Magenta
Write-Host ""

$file5 = "database/import_test_ce6_arabe_complete.sql"
if (Test-Path $file5) {
    if (Execute-SQLFile -FilePath $file5 -Description "ARABE : Test CE6 Complet") {
        $successCount++
    }
} else {
    Write-Host "⚠️  Fichier non trouvé : $file5" -ForegroundColor Yellow
    Write-Host "   Le test d'Arabe CE6 n'a pas été importé" -ForegroundColor Yellow
    Write-Host ""
}
Start-Sleep -Seconds 1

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

if ($successCount -ge 3) {
    Write-Host "🎉 IMPORTATION RÉUSSIE ! 🎉" -ForegroundColor Green
    Write-Host ""
    Write-Host "✅ $successCount fichiers importés avec succès" -ForegroundColor Green
    Write-Host "⏱️  Durée totale : $($duration.TotalSeconds.ToString('F2')) secondes" -ForegroundColor Cyan
    Write-Host ""
    
    # Afficher les statistiques complètes
    Write-Host "📊 STATISTIQUES DES TESTS IMPORTÉS :" -ForegroundColor Cyan
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    
    $statsQuery = @"
SELECT 
    subject AS "Matière",
    level AS "Niveau",
    max_questions AS "Questions",
    objectives_count AS "Objectifs",
    duration_minutes AS "Durée (min)",
    CASE WHEN is_active THEN '✓ Actif' ELSE '✗ Inactif' END AS "Statut"
FROM placement_tests
WHERE is_active = true
ORDER BY 
    subject,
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
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkCyan
    Write-Host ""
    
    # Statistiques par matière
    Write-Host "📈 RÉSUMÉ PAR MATIÈRE :" -ForegroundColor Cyan
    
    $resumeQuery = @"
SELECT 
    subject AS "Matière",
    COUNT(DISTINCT level) AS "Niveaux couverts",
    COUNT(*) AS "Tests totaux",
    SUM(max_questions) AS "Questions totales"
FROM placement_tests
WHERE is_active = true
GROUP BY subject
ORDER BY subject;
"@
    
    psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c $resumeQuery
    
    Write-Host ""
    Write-Host "✨ Les tests TARL sont maintenant disponibles dans la plateforme !" -ForegroundColor Green
    Write-Host ""
    Write-Host "📌 Prochaines étapes :" -ForegroundColor Yellow
    Write-Host "   1. Démarrer les services backend (assessment-service)" -ForegroundColor White
    Write-Host "   2. Démarrer le frontend React" -ForegroundColor White
    Write-Host "   3. Les 18 professeurs peuvent maintenant :" -ForegroundColor White
    Write-Host "      • Consulter les tests de LEUR matière" -ForegroundColor Gray
    Write-Host "      • Consulter les tests de LEUR niveau" -ForegroundColor Gray
    Write-Host "      • Modifier leurs propres tests" -ForegroundColor Gray
    Write-Host "   4. Les élèves peuvent passer leurs tests de positionnement" -ForegroundColor White
    Write-Host ""
    Write-Host "👥 RAPPEL - 18 Professeurs (3 par niveau) :" -ForegroundColor Cyan
    Write-Host "   CE1: Lamia Dreoua (Maths), Loubna Mansouri (Français), Hanane Mani (Arabe)" -ForegroundColor Gray
    Write-Host "   CE2: Fatima Zahra Zouine (Maths), Imane Loghzal (Français), Nadia Hanim (Arabe)" -ForegroundColor Gray
    Write-Host "   CE3: Jalal Harouch (Maths), Imane Mssili (Français), Hanae Kadibouzaid (Arabe)" -ForegroundColor Gray
    Write-Host "   CE4: Rabia Belahcen (Maths), Hajiba Meliani (Français), Mohammed Chahidi (Arabe)" -ForegroundColor Gray
    Write-Host "   CE5: Rachid Mamoun (Maths), Azzedine Alaoui (Français), Abdelali Affane (Arabe)" -ForegroundColor Gray
    Write-Host "   CE6: Salima Bougar (Maths), Jalila Dib (Français), Hassane Errachidi (Arabe)" -ForegroundColor Gray
    Write-Host ""
    
} else {
    Write-Host "⚠️  IMPORTATION PARTIELLE" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "✅ $successCount fichiers importés" -ForegroundColor Yellow
    Write-Host "❌ Certains fichiers n'ont pas été importés" -ForegroundColor Red
    Write-Host ""
    Write-Host "Consultez les messages d'erreur ci-dessus pour plus de détails." -ForegroundColor Gray
    Write-Host ""
}

Write-Host "════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Nettoyer le mot de passe de l'environnement
$env:PGPASSWORD = $null

