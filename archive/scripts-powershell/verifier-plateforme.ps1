# Script de vérification de la Plateforme TARL
# Vérifie que tous les services fonctionnent correctement

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "║        🔍 VÉRIFICATION DE LA PLATEFORME TARL 🔍           ║" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$allGood = $true

# Test 1 : Docker est en cours d'exécution
Write-Host "1️⃣  Vérification de Docker..." -ForegroundColor Yellow
try {
    docker ps | Out-Null
    Write-Host "   ✅ Docker est en cours d'exécution" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Docker n'est pas démarré !" -ForegroundColor Red
    $allGood = $false
}

# Test 2 : Nombre de conteneurs en cours d'exécution
Write-Host ""
Write-Host "2️⃣  Vérification des conteneurs..." -ForegroundColor Yellow
$containers = docker ps --filter "name=tarl_" --format "{{.Names}}" | Measure-Object -Line
$containerCount = $containers.Lines

if ($containerCount -ge 8) {
    Write-Host "   ✅ $containerCount conteneurs en cours d'exécution" -ForegroundColor Green
    docker ps --filter "name=tarl_" --format "   - {{.Names}} ({{.Status}})"
} else {
    Write-Host "   ❌ Seulement $containerCount conteneurs en cours d'exécution (8 attendus)" -ForegroundColor Red
    $allGood = $false
}

# Test 3 : Frontend accessible
Write-Host ""
Write-Host "3️⃣  Vérification du Frontend..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "http://localhost:3001/" -UseBasicParsing -TimeoutSec 5
    if ($response.StatusCode -eq 200) {
        Write-Host "   ✅ Frontend accessible sur http://localhost:3001" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ Frontend non accessible" -ForegroundColor Red
    $allGood = $false
}

# Test 4 : API Gateway accessible
Write-Host ""
Write-Host "4️⃣  Vérification de l'API Gateway..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/health" -TimeoutSec 5
    if ($response.status -eq "OK") {
        Write-Host "   ✅ API Gateway fonctionnel" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ API Gateway non accessible" -ForegroundColor Red
    $allGood = $false
}

# Test 5 : Proxy Nginx fonctionnel
Write-Host ""
Write-Host "5️⃣  Vérification du Proxy Nginx..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:3001/api/health" -TimeoutSec 5
    if ($response.status -eq "OK") {
        Write-Host "   ✅ Proxy Nginx fonctionnel" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ Proxy Nginx non fonctionnel" -ForegroundColor Red
    $allGood = $false
}

# Test 6 : Authentification
Write-Host ""
Write-Host "6️⃣  Test d'authentification..." -ForegroundColor Yellow
$body = @{
    email = "hakimi.othmane1-eleve@tarl.ma"
    password = "hakimi2025!"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:3001/api/auth/login" `
        -Method Post `
        -ContentType "application/json" `
        -Body $body `
        -TimeoutSec 5
    
    if ($response.token) {
        Write-Host "   ✅ Authentification fonctionnelle" -ForegroundColor Green
        Write-Host "      User ID: $($response.userId), Role: $($response.role)" -ForegroundColor Gray
    }
} catch {
    Write-Host "   ❌ Authentification échouée" -ForegroundColor Red
    Write-Host "      Erreur: $($_.Exception.Message)" -ForegroundColor Gray
    $allGood = $false
}

# Résultat final
Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan

if ($allGood) {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "║            ✅ TOUS LES TESTS SONT RÉUSSIS ✅               ║" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "║        La plateforme fonctionne parfaitement ! 🎉         ║" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "🌐 Ouvrez votre navigateur sur : " -NoNewline -ForegroundColor Cyan
    Write-Host "http://localhost:3001" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "👤 Identifiants de test :" -ForegroundColor Cyan
    Write-Host "   Email : hakimi.othmane1-eleve@tarl.ma" -ForegroundColor White
    Write-Host "   Mot de passe : hakimi2025!" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Red
    Write-Host "║                                                            ║" -ForegroundColor Red
    Write-Host "║            ⚠️  CERTAINS TESTS ONT ÉCHOUÉ ⚠️               ║" -ForegroundColor Red
    Write-Host "║                                                            ║" -ForegroundColor Red
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Red
    Write-Host ""
    Write-Host "🔧 Actions recommandées :" -ForegroundColor Yellow
    Write-Host "   1. Redémarrez les services : docker-compose restart" -ForegroundColor White
    Write-Host "   2. Vérifiez les logs : docker logs tarl_frontend" -ForegroundColor White
    Write-Host "   3. Consultez : SOLUTION_FAILED_TO_FETCH_FINAL.md" -ForegroundColor White
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Read-Host "Appuyez sur Entrée pour quitter"

