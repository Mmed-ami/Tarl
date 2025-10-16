# Test Final - Vérification de la Résolution du Problème "Failed to fetch"
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   TEST FINAL - Plateforme TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Test 1: Vérification des services
Write-Host "[1/5] Vérification des services..." -ForegroundColor Yellow
$services = docker-compose ps --format json | ConvertFrom-Json
$allRunning = $true

foreach ($service in $services) {
    if ($service.State -eq "running") {
        Write-Host "✅ $($service.Service) : Running sur port(s) $($service.Ports)" -ForegroundColor Green
    } else {
        Write-Host "❌ $($service.Service) : $($service.State)" -ForegroundColor Red
        $allRunning = $false
    }
}

if (-not $allRunning) {
    Write-Host "❌ Certains services ne fonctionnent pas. Arrêt du test." -ForegroundColor Red
    exit 1
}

# Test 2: Test de santé de l'API Gateway
Write-Host ""
Write-Host "[2/5] Test de santé de l'API Gateway..." -ForegroundColor Yellow
try {
    $healthResponse = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -UseBasicParsing -TimeoutSec 10
    if ($healthResponse.StatusCode -eq 200) {
        Write-Host "✅ API Gateway accessible directement" -ForegroundColor Green
    } else {
        throw "Status code: $($healthResponse.StatusCode)"
    }
} catch {
    Write-Host "❌ API Gateway non accessible: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Test 3: Test du proxy nginx
Write-Host ""
Write-Host "[3/5] Test du proxy nginx..." -ForegroundColor Yellow
try {
    $proxyResponse = Invoke-WebRequest -Uri "http://localhost:3001/api/health" -UseBasicParsing -TimeoutSec 10
    if ($proxyResponse.StatusCode -eq 200) {
        Write-Host "✅ Proxy nginx fonctionnel" -ForegroundColor Green
    } else {
        throw "Status code: $($proxyResponse.StatusCode)"
    }
} catch {
    Write-Host "❌ Proxy nginx non accessible: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Test 4: Test CORS
Write-Host ""
Write-Host "[4/5] Test de la configuration CORS..." -ForegroundColor Yellow
try {
    # Test de la requête préflight OPTIONS
    $corsHeaders = @{
        'Origin' = 'http://localhost:3001'
        'Access-Control-Request-Method' = 'POST'
        'Access-Control-Request-Headers' = 'Content-Type'
    }
    
    $corsResponse = Invoke-WebRequest -Uri "http://localhost:3001/api/auth/login" -Method OPTIONS -Headers $corsHeaders -UseBasicParsing -TimeoutSec 10
    
    $allowOrigin = $corsResponse.Headers['Access-Control-Allow-Origin']
    $allowCredentials = $corsResponse.Headers['Access-Control-Allow-Credentials']
    
    if ($allowOrigin -contains "http://localhost:3001" -and $allowCredentials -contains "true") {
        Write-Host "✅ Configuration CORS correcte" -ForegroundColor Green
        Write-Host "   Origin autorisé: $allowOrigin" -ForegroundColor Gray
        Write-Host "   Credentials: $allowCredentials" -ForegroundColor Gray
    } else {
        throw "CORS mal configuré. Origin: $allowOrigin, Credentials: $allowCredentials"
    }
} catch {
    Write-Host "❌ CORS non configuré correctement: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Test 5: Test de l'endpoint de login
Write-Host ""
Write-Host "[5/5] Test de l'endpoint de login..." -ForegroundColor Yellow
try {
    $loginData = @{
        email = "test@tarl.com"
        password = "password123"
    } | ConvertTo-Json
    
    $loginResponse = Invoke-WebRequest -Uri "http://localhost:3001/api/auth/login" -Method POST -Body $loginData -ContentType "application/json" -UseBasicParsing -TimeoutSec 10
    
    if ($loginResponse.StatusCode -eq 200) {
        $responseData = $loginResponse.Content | ConvertFrom-Json
        if ($responseData.token -and $responseData.email -eq "test@tarl.com") {
            Write-Host "✅ Endpoint de login fonctionnel" -ForegroundColor Green
            Write-Host "   Token reçu avec succès" -ForegroundColor Gray
            Write-Host "   Utilisateur: $($responseData.fullName)" -ForegroundColor Gray
        } else {
            throw "Réponse invalide du serveur"
        }
    } else {
        throw "Status code: $($loginResponse.StatusCode)"
    }
} catch {
    Write-Host "❌ Endpoint de login non fonctionnel: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Résultat final
Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "   ✅ TOUS LES TESTS PASSÉS !" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "🎉 Le problème 'Failed to fetch' est RÉSOLU !" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Actions réalisées:" -ForegroundColor White
Write-Host "   • Configuration CORS mise à jour dans le Gateway Service" -ForegroundColor Gray
Write-Host "   • Configuration nginx optimisée dans le conteneur frontend" -ForegroundColor Gray
Write-Host "   • Élimination des conflits de headers CORS" -ForegroundColor Gray
Write-Host "   • Reconstruction complète des conteneurs" -ForegroundColor Gray
Write-Host ""
Write-Host "🌐 Accès à l'application:" -ForegroundColor White
Write-Host "   Frontend: " -NoNewline -ForegroundColor Gray
Write-Host "http://localhost:3001" -ForegroundColor Blue
Write-Host "   API:      " -NoNewline -ForegroundColor Gray
Write-Host "http://localhost:8080" -ForegroundColor Blue
Write-Host ""
Write-Host "👤 Compte de test:" -ForegroundColor White
Write-Host "   Email:    " -NoNewline -ForegroundColor Gray
Write-Host "test@tarl.com" -ForegroundColor Green
Write-Host "   Password: " -NoNewline -ForegroundColor Gray
Write-Host "password123" -ForegroundColor Green
Write-Host ""
Write-Host "💡 Si vous voyez encore 'Failed to fetch' dans le navigateur:" -ForegroundColor Yellow
Write-Host "   1. Videz complètement le cache du navigateur (Ctrl+Shift+Delete)" -ForegroundColor Gray
Write-Host "   2. Fermez et redémarrez le navigateur" -ForegroundColor Gray
Write-Host "   3. Essayez en mode navigation privée/incognito" -ForegroundColor Gray
Write-Host ""

