# Script de test du statut du service
Write-Host "🔍 Test du statut du service Assessment" -ForegroundColor Cyan

# Test de connectivité
Write-Host "🔄 Test de connectivité..." -ForegroundColor Yellow
$response = curl -s http://localhost:8082/ 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Service accessible sur le port 8082" -ForegroundColor Green
} else {
    Write-Host "❌ Service non accessible" -ForegroundColor Red
    Write-Host "Erreur: $response" -ForegroundColor Red
    exit 1
}

# Test des endpoints
Write-Host "`n🔄 Test des endpoints..." -ForegroundColor Yellow

$endpoints = @(
    @{Path="/api/placement-tests"; Description="Endpoint principal"},
    @{Path="/api/placement-tests/subject/maths"; Description="Tests de mathématiques"},
    @{Path="/api/placement-tests/subject/francais"; Description="Tests de français"},
    @{Path="/api/placement-tests/subject/arabe"; Description="Tests d'arabe"}
)

foreach ($endpoint in $endpoints) {
    $response = curl -s "http://localhost:8082$($endpoint.Path)" 2>&1
    if ($LASTEXITCODE -eq 0) {
        if ($response -eq "[]") {
            Write-Host "⚠️ $($endpoint.Description) : Répond mais tableau vide" -ForegroundColor Yellow
        } elseif ($response -match "404") {
            Write-Host "❌ $($endpoint.Description) : Endpoint non trouvé" -ForegroundColor Red
        } else {
            Write-Host "✅ $($endpoint.Description) : Fonctionne" -ForegroundColor Green
        }
    } else {
        Write-Host "❌ $($endpoint.Description) : Erreur de connexion" -ForegroundColor Red
    }
}

# Test de l'endpoint de base
Write-Host "`n🔄 Test de l'endpoint de base..." -ForegroundColor Yellow
$baseResponse = curl -s http://localhost:8082/ 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Réponse de base: $baseResponse" -ForegroundColor White
} else {
    Write-Host "Erreur de base: $baseResponse" -ForegroundColor Red
}

Write-Host "`n🎯 Test terminé !" -ForegroundColor Cyan


