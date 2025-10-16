# Script de diagnostic pour les problèmes de connexion TARL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Diagnostic Connexion TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérification de l'état des conteneurs
Write-Host "[1/5] Vérification de l'état des conteneurs..." -ForegroundColor Yellow
$containers = docker-compose ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}"
Write-Host $containers -ForegroundColor White

# Test de connectivité réseau
Write-Host ""
Write-Host "[2/5] Test de connectivité réseau..." -ForegroundColor Yellow

# Test du gateway
Write-Host "🔍 Test du Gateway (localhost:8080)..." -ForegroundColor White
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop
    Write-Host "✅ Gateway accessible - Status: $($response.StatusCode)" -ForegroundColor Green
    Write-Host "   Réponse: $($response.Content)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Gateway non accessible: $($_.Exception.Message)" -ForegroundColor Red
}

# Test du frontend
Write-Host "🔍 Test du Frontend (localhost:3001)..." -ForegroundColor White
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3001" -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop
    Write-Host "✅ Frontend accessible - Status: $($response.StatusCode)" -ForegroundColor Green
} catch {
    Write-Host "❌ Frontend non accessible: $($_.Exception.Message)" -ForegroundColor Red
}

# Test du proxy API
Write-Host "🔍 Test du Proxy API (localhost:3001/api/health)..." -ForegroundColor White
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3001/api/health" -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop
    Write-Host "✅ Proxy API accessible - Status: $($response.StatusCode)" -ForegroundColor Green
    Write-Host "   Réponse: $($response.Content)" -ForegroundColor Gray
} catch {
    Write-Host "❌ Proxy API non accessible: $($_.Exception.Message)" -ForegroundColor Red
}

# Vérification des logs
Write-Host ""
Write-Host "[3/5] Vérification des logs..." -ForegroundColor Yellow

Write-Host "📋 Logs du Gateway (dernières 10 lignes):" -ForegroundColor White
try {
    $gatewayLogs = docker logs --tail 10 tarl_gateway_service 2>&1
    Write-Host $gatewayLogs -ForegroundColor Gray
} catch {
    Write-Host "❌ Impossible de récupérer les logs du gateway" -ForegroundColor Red
}

Write-Host ""
Write-Host "📋 Logs du Frontend (dernières 10 lignes):" -ForegroundColor White
try {
    $frontendLogs = docker logs --tail 10 tarl_frontend 2>&1
    Write-Host $frontendLogs -ForegroundColor Gray
} catch {
    Write-Host "❌ Impossible de récupérer les logs du frontend" -ForegroundColor Red
}

# Vérification de la configuration réseau Docker
Write-Host ""
Write-Host "[4/5] Vérification de la configuration réseau..." -ForegroundColor Yellow

Write-Host "🌐 Réseaux Docker:" -ForegroundColor White
docker network ls --format "table {{.Name}}\t{{.Driver}}\t{{.Scope}}" | Out-String

Write-Host "🔗 Conteneurs dans le réseau tarl_network:" -ForegroundColor White
try {
    docker network inspect tarl_network --format "{{range .Containers}}{{.Name}} ({{.IPv4Address}}){{end}}" 2>&1
} catch {
    Write-Host "❌ Réseau tarl_network non trouvé" -ForegroundColor Red
}

# Test de connectivité interne
Write-Host ""
Write-Host "[5/5] Test de connectivité interne..." -ForegroundColor Yellow

Write-Host "🔍 Test de connectivité entre conteneurs..." -ForegroundColor White
try {
    $result = docker exec tarl_frontend curl -s http://gateway-service:8080/api/health --connect-timeout 5
    if ($result) {
        Write-Host "✅ Connectivité interne OK" -ForegroundColor Green
        Write-Host "   Réponse: $result" -ForegroundColor Gray
    } else {
        Write-Host "❌ Connectivité interne échouée" -ForegroundColor Red
    }
} catch {
    Write-Host "❌ Impossible de tester la connectivité interne" -ForegroundColor Red
}

# Recommandations
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Recommandations" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

Write-Host "🔧 Si le gateway n'est pas accessible:" -ForegroundColor Yellow
Write-Host "   1. Vérifiez que Docker Desktop est démarré" -ForegroundColor White
Write-Host "   2. Redémarrez les conteneurs: docker-compose restart" -ForegroundColor White
Write-Host "   3. Vérifiez les logs: docker logs tarl_gateway_service" -ForegroundColor White

Write-Host ""
Write-Host "Si le frontend n'est pas accessible:" -ForegroundColor Yellow
Write-Host "   1. Vérifiez les logs: docker logs tarl_frontend" -ForegroundColor White
Write-Host "   2. Redémarrez le frontend: docker-compose restart frontend" -ForegroundColor White
Write-Host "   3. Vérifiez la configuration nginx" -ForegroundColor White

Write-Host ""
Write-Host "Si le proxy API ne fonctionne pas:" -ForegroundColor Yellow
Write-Host "   1. Vérifiez que le gateway est accessible" -ForegroundColor White
Write-Host "   2. Vérifiez la configuration nginx dans le frontend" -ForegroundColor White
Write-Host "   3. Testez directement: curl http://localhost:8080/api/health" -ForegroundColor White

Write-Host ""
Write-Host "Solution generale:" -ForegroundColor Yellow
Write-Host "   1. Arrêtez tout: docker-compose down" -ForegroundColor White
Write-Host "   2. Nettoyez: docker system prune -f" -ForegroundColor White
Write-Host "   3. Redémarrez: docker-compose up -d --build" -ForegroundColor White

Write-Host ""
Read-Host "Appuyez sur Entrée pour fermer"
