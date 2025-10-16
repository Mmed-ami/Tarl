# Script de test pour l'API backend des tests de positionnement
# Ce script teste les endpoints de l'API

Write-Host "🧪 Test de l'API Backend - Tests" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan

$BASE_URL = "http://localhost:8080"

# Fonction pour tester un endpoint
function Test-Endpoint {
    param(
        [string]$Url,
        [string]$Method = "GET",
        [string]$Description,
        [object]$Body = $null
    )
    
    Write-Host "🔄 $Description..." -ForegroundColor Yellow
    
    try {
        $headers = @{
            "Content-Type" = "application/json"
            "Accept" = "application/json"
        }
        
        if ($Body) {
            $jsonBody = $Body | ConvertTo-Json -Depth 10
            $response = Invoke-WebRequest -Uri $Url -Method $Method -Headers $headers -Body $jsonBody -TimeoutSec 10
        } else {
            $response = Invoke-WebRequest -Uri $Url -Method $Method -Headers $headers -TimeoutSec 10
        }
        
        if ($response.StatusCode -eq 200) {
            Write-Host "✅ $Description - Succès (Code: $($response.StatusCode))" -ForegroundColor Green
            
            # Afficher un aperçu de la réponse
            $content = $response.Content | ConvertFrom-Json
            if ($content -is [array]) {
                Write-Host "   📊 Nombre d'éléments: $($content.Count)" -ForegroundColor White
                if ($content.Count -gt 0) {
                    Write-Host "   📋 Premier élément: $($content[0] | ConvertTo-Json -Compress)" -ForegroundColor Gray
                }
            } else {
                Write-Host "   📋 Réponse: $($content | ConvertTo-Json -Compress)" -ForegroundColor Gray
            }
            
            return $content
        } else {
            Write-Host "❌ $Description - Échec (Code: $($response.StatusCode))" -ForegroundColor Red
            Write-Host "   Erreur: $($response.Content)" -ForegroundColor Red
            return $null
        }
    } catch {
        Write-Host "❌ $Description - Erreur: $($_.Exception.Message)" -ForegroundColor Red
        return $null
    }
}

# 1. Test de base - Vérifier que l'API répond
Write-Host "`n1️⃣ Test de connectivité..." -ForegroundColor Cyan
$healthCheck = Test-Endpoint -Url "$BASE_URL/actuator/health" -Description "Health Check"

# 2. Test des tests de positionnement par matière
Write-Host "`n2️⃣ Test des endpoints de tests..." -ForegroundColor Cyan

$subjects = @("maths", "francais", "arabe")
foreach ($subject in $subjects) {
    $tests = Test-Endpoint -Url "$BASE_URL/api/placement-tests/subject/$subject" -Description "Tests pour $subject"
    
    if ($tests -and $tests.Count -gt 0) {
        Write-Host "   🎯 Tests trouvés pour $subject :" -ForegroundColor Green
        foreach ($test in $tests) {
            Write-Host "     - $($test.levelDisplayName) ($($test.maxQuestions) questions, $($test.durationMinutes) min)" -ForegroundColor White
        }
    } else {
        Write-Host "   ⚠️ Aucun test trouvé pour $subject" -ForegroundColor Yellow
    }
}

# 3. Test d'obtention d'un test avec questions
Write-Host "`n3️⃣ Test d'obtention d'un test avec questions..." -ForegroundColor Cyan
$mathTests = Test-Endpoint -Url "$BASE_URL/api/placement-tests/subject/maths" -Description "Tests de mathématiques"
if ($mathTests -and $mathTests.Count -gt 0) {
    $firstTest = $mathTests[0]
    $testWithQuestions = Test-Endpoint -Url "$BASE_URL/api/placement-tests/$($firstTest.id)" -Description "Test avec questions pour $($firstTest.levelDisplayName)"
    
    if ($testWithQuestions) {
        Write-Host "   📝 Questions trouvées: $($testWithQuestions.questions.Count)" -ForegroundColor Green
        Write-Host "   🎯 Objectifs trouvés: $($testWithQuestions.objectives.Count)" -ForegroundColor Green
    }
}

# 4. Test de création d'une session
Write-Host "`n4️⃣ Test de création d'une session..." -ForegroundColor Cyan
$sessionData = @{
    studentId = 1
    subject = "maths"
    startingLevel = "debutant"
}

$session = Test-Endpoint -Url "$BASE_URL/api/placement-tests/start" -Method "POST" -Description "Création d'une session de test" -Body $sessionData

# 5. Test de l'endpoint de tous les tests
Write-Host "`n5️⃣ Test de l'endpoint global..." -ForegroundColor Cyan
$allTests = Test-Endpoint -Url "$BASE_URL/api/placement-tests/all" -Description "Tous les tests de positionnement"

# 6. Test des statistiques
Write-Host "`n6️⃣ Test des statistiques..." -ForegroundColor Cyan
$stats = Test-Endpoint -Url "$BASE_URL/api/placement-tests/stats" -Description "Statistiques des tests"

# 7. Résumé des tests
Write-Host "`n7️⃣ Résumé des tests..." -ForegroundColor Cyan
Write-Host "📊 Résultats des tests API:" -ForegroundColor White

$totalTests = 0
foreach ($subject in $subjects) {
    try {
        $response = Invoke-WebRequest -Uri "$BASE_URL/api/placement-tests/subject/$subject" -Method GET -TimeoutSec 5
        if ($response.StatusCode -eq 200) {
            $tests = $response.Content | ConvertFrom-Json
            $totalTests += $tests.Count
            Write-Host "   $subject : $($tests.Count) tests" -ForegroundColor Green
        }
    } catch {
        Write-Host "   $subject : Erreur" -ForegroundColor Red
    }
}

Write-Host "   Total : $totalTests tests" -ForegroundColor Cyan

# 8. Recommandations
Write-Host "`n8️⃣ Recommandations..." -ForegroundColor Cyan

if ($totalTests -eq 0) {
    Write-Host "🔧 Aucun test trouvé. Solutions possibles:" -ForegroundColor Yellow
    Write-Host "   1. Initialiser la base de données:" -ForegroundColor White
    Write-Host "      .\init-placement-tests.ps1" -ForegroundColor Cyan
    Write-Host "   2. Vérifier que le backend est démarré:" -ForegroundColor White
    Write-Host "      cd backend/assessment-service && mvn spring-boot:run" -ForegroundColor Cyan
    Write-Host "   3. Vérifier la configuration de la base de données" -ForegroundColor White
} else {
    Write-Host "✅ L'API backend fonctionne correctement" -ForegroundColor Green
    Write-Host "Si l'interface frontend affiche encore une erreur:" -ForegroundColor Yellow
    Write-Host "   1. Vérifiez les logs du navigateur (F12 > Console)" -ForegroundColor White
    Write-Host "   2. Vérifiez que le frontend est démarré sur le port 3001" -ForegroundColor White
    Write-Host "   3. Vérifiez la configuration de l'API dans le frontend" -ForegroundColor White
}

Write-Host "`n🎯 Test de l'API terminé !" -ForegroundColor Green
