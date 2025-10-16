# Script de démarrage rapide pour tester les corrections
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Test Démarrage Rapide TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Arrêt rapide
Write-Host "[1/4] Arrêt des conteneurs existants..." -ForegroundColor Yellow
docker-compose down --remove-orphans | Out-Null
Write-Host "✅ Conteneurs arrêtés" -ForegroundColor Green

# Démarrage avec rebuild
Write-Host ""
Write-Host "[2/4] Démarrage avec rebuild..." -ForegroundColor Yellow
docker-compose up -d --build --force-recreate

# Attente courte
Write-Host ""
Write-Host "[3/4] Attente du démarrage (30 secondes)..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Tests rapides
Write-Host ""
Write-Host "[4/4] Tests rapides..." -ForegroundColor Yellow

# Test gateway
Write-Host "🔍 Test Gateway..." -ForegroundColor White
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -UseBasicParsing -TimeoutSec 3 -ErrorAction Stop
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Gateway OK" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Gateway répond avec status: $($response.StatusCode)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "❌ Gateway non accessible" -ForegroundColor Red
}

# Test frontend
Write-Host "🔍 Test Frontend..." -ForegroundColor White
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3001" -UseBasicParsing -TimeoutSec 3 -ErrorAction Stop
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Frontend OK" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Frontend répond avec status: $($response.StatusCode)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "❌ Frontend non accessible" -ForegroundColor Red
}

# Test proxy
Write-Host "🔍 Test Proxy API..." -ForegroundColor White
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3001/api/health" -UseBasicParsing -TimeoutSec 3 -ErrorAction Stop
    if ($response.StatusCode -eq 200) {
        Write-Host "✅ Proxy API OK" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Proxy API répond avec status: $($response.StatusCode)" -ForegroundColor Yellow
    }
} catch {
    Write-Host "❌ Proxy API non accessible" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Résultat" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🌐 Application: http://localhost:3001" -ForegroundColor Blue
Write-Host "🔧 API: http://localhost:8080" -ForegroundColor Blue
Write-Host ""

Write-Host "Si tout est vert ✅, l'application devrait fonctionner." -ForegroundColor Green
Write-Host "Si vous voyez des ❌, utilisez le script diagnostic-connexion.ps1" -ForegroundColor Yellow

Write-Host ""
Read-Host "Appuyez sur Entrée pour continuer"

