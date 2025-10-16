# Script de test pour vérifier l'enregistrement des réponses des étudiants
# Vérifie que les réponses sont bien enregistrées dans student_responses après un test

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "TEST ENREGISTREMENT DES RÉPONSES ÉTUDIANTS" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

# Configuration de la connexion PostgreSQL
$env:PGPASSWORD = "SecureP@ssw0rd2023"
$dbHost = "localhost"
$dbPort = "5433"
$dbUser = "postgres"
$dbName = "tarl_assessments"

# Fonction pour exécuter une requête SQL
function Invoke-SqlQuery {
    param(
        [string]$Query,
        [string]$Description
    )
    
    Write-Host "📊 $Description" -ForegroundColor Yellow
    Write-Host ""
    
    try {
        $result = psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -c $Query
        if ($result) {
            Write-Host $result
        } else {
            Write-Host "Aucun résultat" -ForegroundColor Gray
        }
        Write-Host ""
        return $result
    } catch {
        Write-Host "❌ Erreur: $_" -ForegroundColor Red
        Write-Host ""
        return $null
    }
}

# 1. Vérifier que la table existe
Write-Host "=== 1. VÉRIFICATION DE LA TABLE student_responses ===" -ForegroundColor Cyan
Write-Host ""

$tableCheck = @"
SELECT EXISTS (
    SELECT FROM information_schema.tables 
    WHERE table_schema = 'public' 
    AND table_name = 'student_responses'
);
"@

$exists = psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -t -c $tableCheck
$exists = $exists.Trim()

if ($exists -eq "f") {
    Write-Host "❌ ERREUR: La table student_responses n'existe pas!" -ForegroundColor Red
    Write-Host "Veuillez exécuter les migrations de base de données." -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ La table student_responses existe" -ForegroundColor Green
Write-Host ""

# 2. Compter le nombre total de réponses
Write-Host "=== 2. NOMBRE TOTAL DE RÉPONSES ===" -ForegroundColor Cyan
Write-Host ""

$countQuery = "SELECT COUNT(*) as total_reponses FROM student_responses;"
Invoke-SqlQuery -Query $countQuery -Description "Comptage des réponses enregistrées"

# 3. Afficher les dernières réponses enregistrées
Write-Host "=== 3. DERNIÈRES RÉPONSES ENREGISTRÉES ===" -ForegroundColor Cyan
Write-Host ""

$latestQuery = @"
SELECT 
    sr.id,
    sr.student_id,
    sr.subject,
    sr.level,
    sr.question_number,
    sr.is_correct,
    sr.created_at
FROM student_responses sr
ORDER BY sr.created_at DESC
LIMIT 20;
"@

Invoke-SqlQuery -Query $latestQuery -Description "Dernières réponses (20 plus récentes)"

# 4. Statistiques par étudiant
Write-Host "=== 4. STATISTIQUES PAR ÉTUDIANT ===" -ForegroundColor Cyan
Write-Host ""

$statsQuery = @"
SELECT 
    sr.student_id,
    COUNT(*) as total_questions,
    COUNT(CASE WHEN sr.is_correct = true THEN 1 END) as correct_answers,
    COUNT(CASE WHEN sr.is_correct = false THEN 1 END) as incorrect_answers,
    ROUND(COUNT(CASE WHEN sr.is_correct = true THEN 1 END)::numeric / COUNT(*)::numeric * 100, 2) as success_rate,
    MAX(sr.created_at) as last_test_date
FROM student_responses sr
GROUP BY sr.student_id
ORDER BY last_test_date DESC;
"@

Invoke-SqlQuery -Query $statsQuery -Description "Performance par étudiant"

# 5. Statistiques par matière et niveau
Write-Host "=== 5. STATISTIQUES PAR MATIÈRE ET NIVEAU ===" -ForegroundColor Cyan
Write-Host ""

$subjectStatsQuery = @"
SELECT 
    sr.subject,
    sr.level,
    COUNT(DISTINCT sr.student_id) as nb_students,
    COUNT(*) as total_questions,
    COUNT(CASE WHEN sr.is_correct = true THEN 1 END) as correct_answers,
    ROUND(COUNT(CASE WHEN sr.is_correct = true THEN 1 END)::numeric / COUNT(*)::numeric * 100, 2) as success_rate
FROM student_responses sr
GROUP BY sr.subject, sr.level
ORDER BY sr.subject, sr.level;
"@

Invoke-SqlQuery -Query $subjectStatsQuery -Description "Performance par matière et niveau"

# 6. Vérifier les réponses des dernières 24 heures
Write-Host "=== 6. RÉPONSES DES DERNIÈRES 24 HEURES ===" -ForegroundColor Cyan
Write-Host ""

$recentQuery = @"
SELECT 
    COUNT(*) as reponses_24h,
    COUNT(DISTINCT student_id) as students_actifs_24h,
    MIN(created_at) as premiere_reponse,
    MAX(created_at) as derniere_reponse
FROM student_responses
WHERE created_at > NOW() - INTERVAL '24 hours';
"@

Invoke-SqlQuery -Query $recentQuery -Description "Activité des dernières 24 heures"

# 7. Vérifier l'intégrité des données
Write-Host "=== 7. VÉRIFICATION D'INTÉGRITÉ ===" -ForegroundColor Cyan
Write-Host ""

$integrityQuery = @"
SELECT 
    COUNT(*) as total_rows,
    COUNT(CASE WHEN student_id IS NULL THEN 1 END) as null_student_ids,
    COUNT(CASE WHEN subject IS NULL THEN 1 END) as null_subjects,
    COUNT(CASE WHEN level IS NULL THEN 1 END) as null_levels,
    COUNT(CASE WHEN question_number IS NULL THEN 1 END) as null_question_numbers,
    COUNT(CASE WHEN is_correct IS NULL THEN 1 END) as null_is_correct
FROM student_responses;
"@

Invoke-SqlQuery -Query $integrityQuery -Description "Vérification des valeurs NULL"

# 8. Tester la connexion au gateway
Write-Host "=== 8. TEST DE CONNECTIVITÉ ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "📡 Test du Gateway (port 8080)..." -ForegroundColor Yellow
try {
    $gatewayResponse = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -UseBasicParsing -TimeoutSec 5
    if ($gatewayResponse.StatusCode -eq 200) {
        Write-Host "✅ Gateway accessible" -ForegroundColor Green
    }
} catch {
    Write-Host "❌ Gateway non accessible: $_" -ForegroundColor Red
}
Write-Host ""

Write-Host "📡 Test de l'Assessment Service (via Gateway)..." -ForegroundColor Yellow
try {
    # Note: Cet endpoint nécessite une authentification
    $assessmentResponse = Invoke-WebRequest -Uri "http://localhost:8080/api/student-responses/health" -UseBasicParsing -TimeoutSec 5 -ErrorAction SilentlyContinue
    Write-Host "✅ Endpoint student-responses accessible via Gateway" -ForegroundColor Green
} catch {
    if ($_.Exception.Response.StatusCode -eq 401) {
        Write-Host "✅ Endpoint student-responses existe (nécessite authentification)" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Endpoint student-responses: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}
Write-Host ""

# 9. Vérifier les services Docker
Write-Host "=== 9. ÉTAT DES SERVICES DOCKER ===" -ForegroundColor Cyan
Write-Host ""

Write-Host "📦 Services Docker actifs:" -ForegroundColor Yellow
docker-compose ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
Write-Host ""

# Résumé final
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "RÉSUMÉ DU TEST" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host ""

try {
    $finalCount = psql -h $dbHost -p $dbPort -U $dbUser -d $dbName -t -c "SELECT COUNT(*) FROM student_responses;" 2>$null
    if ($finalCount -is [array]) {
        $finalCount = $finalCount[0]
    }
    $finalCount = [string]$finalCount
    $finalCount = $finalCount.Trim()
    $countNum = [int]$finalCount

    if ($countNum -gt 0) {
        Write-Host "✅ SUCCÈS: $countNum réponse(s) enregistrée(s)" -ForegroundColor Green
        Write-Host ""
        Write-Host "Le système d'enregistrement des réponses fonctionne correctement!" -ForegroundColor Green
    } else {
        Write-Host "⚠️  ATTENTION: Aucune réponse enregistrée" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Actions recommandées:" -ForegroundColor Yellow
        Write-Host "1. Connectez-vous à la plateforme (http://localhost:3001)" -ForegroundColor White
        Write-Host "2. Passez un test de positionnement" -ForegroundColor White
        Write-Host "3. Réexécutez ce script pour vérifier l'enregistrement" -ForegroundColor White
    }
} catch {
    Write-Host "⚠️  Erreur lors du comptage final: $_" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "Fin du test" -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

