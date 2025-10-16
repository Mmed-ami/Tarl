# Script de test de la connexion base de données du service
Write-Host "🔍 Test de la connexion base de données du service" -ForegroundColor Cyan

# Test de l'API avec différents paramètres
Write-Host "🔄 Test de l'API avec différents paramètres..." -ForegroundColor Yellow

$testCases = @(
    @{Subject="maths"; Description="Mathématiques"},
    @{Subject="francais"; Description="Français"},
    @{Subject="arabe"; Description="Arabe"},
    @{Subject="MATHS"; Description="Mathématiques (majuscules)"},
    @{Subject="Maths"; Description="Mathématiques (première lettre majuscule)"}
)

foreach ($testCase in $testCases) {
    $url = "http://localhost:8082/api/placement-tests/subject/$($testCase.Subject)"
    $response = curl -s $url 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        if ($response -eq "[]") {
            Write-Host "⚠️ $($testCase.Description) : Tableau vide" -ForegroundColor Yellow
        } elseif ($response -match "404") {
            Write-Host "❌ $($testCase.Description) : Non trouvé" -ForegroundColor Red
        } else {
            Write-Host "✅ $($testCase.Description) : Données trouvées" -ForegroundColor Green
            Write-Host "Réponse: $response" -ForegroundColor White
        }
    } else {
        Write-Host "❌ $($testCase.Description) : Erreur de connexion" -ForegroundColor Red
    }
}

# Test de l'endpoint de base
Write-Host "`n🔄 Test de l'endpoint de base..." -ForegroundColor Yellow
$baseResponse = curl -s http://localhost:8082/api/placement-tests 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Réponse de base: $baseResponse" -ForegroundColor White
} else {
    Write-Host "Erreur de base: $baseResponse" -ForegroundColor Red
}

Write-Host "`n🎯 Test terminé !" -ForegroundColor Cyan


