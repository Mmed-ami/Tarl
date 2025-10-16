# Script de démarrage fiable pour la Plateforme TARL - Version Corrigée
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Démarrage Plateforme TARL - FIXED" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérification de Docker
Write-Host "[1/7] Vérification de Docker..." -ForegroundColor Yellow
try {
    $dockerVersion = docker --version
    Write-Host "✅ Docker est disponible: $dockerVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker n'est pas installé ou n'est pas démarré" -ForegroundColor Red
    Write-Host "   Veuillez installer Docker Desktop et le démarrer" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Vérification de Docker Compose
Write-Host ""
Write-Host "[2/7] Vérification de Docker Compose..." -ForegroundColor Yellow
try {
    $composeVersion = docker-compose --version
    Write-Host "✅ Docker Compose est disponible: $composeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker Compose n'est pas disponible" -ForegroundColor Red
    Write-Host "   Veuillez installer Docker Compose" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Arrêt complet des conteneurs existants
Write-Host ""
Write-Host "[3/7] Arrêt complet des conteneurs existants..." -ForegroundColor Yellow
docker-compose down --remove-orphans --volumes | Out-Null
Write-Host "✅ Conteneurs et volumes arrêtés" -ForegroundColor Green

# Nettoyage complet
Write-Host ""
Write-Host "[4/7] Nettoyage complet des ressources..." -ForegroundColor Yellow
docker system prune -f | Out-Null
docker volume prune -f | Out-Null
Write-Host "✅ Ressources nettoyées" -ForegroundColor Green

# Démarrage des services avec rebuild complet
Write-Host ""
Write-Host "[5/7] Démarrage des services avec rebuild complet..." -ForegroundColor Yellow
docker-compose up -d --build --force-recreate

# Attente que les services soient prêts avec timeout plus long
Write-Host ""
Write-Host "[6/7] Attente que les services soient prêts..." -ForegroundColor Yellow
$timeout = 120  # 2 minutes de timeout
$elapsed = 0
$gatewayReady = $false
$frontendReady = $false

Write-Host "⏳ Attente du démarrage des conteneurs..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# Attendre le gateway avec plusieurs tentatives
Write-Host "🔍 Test du gateway..." -ForegroundColor Yellow
for ($i = 1; $i -le 20; $i++) {
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop
        if ($response.StatusCode -eq 200) {
            Write-Host "✅ Gateway prêt (tentative $i)" -ForegroundColor Green
            $gatewayReady = $true
            break
        }
    } catch {
        Write-Host "⏳ Tentative $i/20 - Gateway pas encore prêt..." -ForegroundColor Yellow
        Start-Sleep -Seconds 6
        $elapsed += 6
    }
}

# Attendre le frontend
if ($gatewayReady) {
    Write-Host "🔍 Test du frontend..." -ForegroundColor Yellow
    for ($i = 1; $i -le 15; $i++) {
        try {
            $response = Invoke-WebRequest -Uri "http://localhost:3001" -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop
            if ($response.StatusCode -eq 200) {
                Write-Host "✅ Frontend prêt (tentative $i)" -ForegroundColor Green
                $frontendReady = $true
                break
            }
        } catch {
            Write-Host "⏳ Tentative $i/15 - Frontend pas encore prêt..." -ForegroundColor Yellow
            Start-Sleep -Seconds 4
            $elapsed += 4
        }
    }
}

# Test du proxy API
if ($gatewayReady -and $frontendReady) {
    Write-Host "🔍 Test du proxy API..." -ForegroundColor Yellow
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:3001/api/health" -UseBasicParsing -TimeoutSec 5 -ErrorAction Stop
        if ($response.StatusCode -eq 200) {
            Write-Host "✅ Proxy API fonctionnel" -ForegroundColor Green
        } else {
            Write-Host "⚠️  Proxy API répond mais avec un statut inattendu: $($response.StatusCode)" -ForegroundColor Yellow
        }
    } catch {
        Write-Host "⚠️  Proxy API non accessible, mais les services sont prêts" -ForegroundColor Yellow
    }
}

# Vérification finale
Write-Host ""
Write-Host "[7/7] Vérification finale..." -ForegroundColor Yellow
if ($gatewayReady -and $frontendReady) {
    Write-Host "✅ Tous les services sont prêts !" -ForegroundColor Green
} else {
    Write-Host "⚠️  Certains services peuvent ne pas être complètement prêts" -ForegroundColor Yellow
    if (-not $gatewayReady) {
        Write-Host "❌ Gateway non accessible" -ForegroundColor Red
    }
    if (-not $frontendReady) {
        Write-Host "❌ Frontend non accessible" -ForegroundColor Red
    }
}

# Affichage du statut des conteneurs
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   État des Services" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
docker-compose ps

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   URLs d'Accès" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🌐 Application Web:  " -NoNewline -ForegroundColor White
Write-Host "http://localhost:3001" -ForegroundColor Blue
Write-Host "🔧 API Gateway:     " -NoNewline -ForegroundColor White
Write-Host "http://localhost:8080" -ForegroundColor Blue
Write-Host "🩺 Test de Santé:   " -NoNewline -ForegroundColor White
Write-Host "http://localhost:8080/api/health" -ForegroundColor Blue
Write-Host "💾 Base de Données: " -NoNewline -ForegroundColor White
Write-Host "localhost:5433 (PostgreSQL)" -ForegroundColor Blue
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Compte de Test Disponible" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "📧 Email:     " -NoNewline -ForegroundColor White
Write-Host "test@tarl.com" -ForegroundColor Green
Write-Host "🔑 Password:  " -NoNewline -ForegroundColor White
Write-Host "password123" -ForegroundColor Green
Write-Host "👤 Rôle:      " -NoNewline -ForegroundColor White
Write-Host "Student" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Instructions de Résolution" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Ouvrez votre navigateur" -ForegroundColor White
Write-Host "2. Allez sur " -NoNewline -ForegroundColor White
Write-Host "http://localhost:3001" -ForegroundColor Blue
Write-Host "3. Si vous voyez 'Failed to fetch':" -ForegroundColor Yellow
Write-Host "   - Attendez 30 secondes supplémentaires" -ForegroundColor Yellow
Write-Host "   - Rafraîchissez la page (F5)" -ForegroundColor Yellow
Write-Host "   - Vérifiez que Docker Desktop est bien démarré" -ForegroundColor Yellow
Write-Host "4. Connectez-vous avec le compte de test ci-dessus" -ForegroundColor White
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Commandes de Diagnostic" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🔍 Voir les logs du gateway:" -ForegroundColor White
Write-Host "   docker logs tarl_gateway_service" -ForegroundColor Gray
Write-Host "🔍 Voir les logs du frontend:" -ForegroundColor White
Write-Host "   docker logs tarl_frontend" -ForegroundColor Gray
Write-Host "🔍 Voir les logs de la base de données:" -ForegroundColor White
Write-Host "   docker logs tarl_postgres" -ForegroundColor Gray
Write-Host ""

Write-Host "Pour arrêter l'application, fermez cette fenêtre ou appuyez Ctrl+C" -ForegroundColor Gray
Write-Host ""

# Attendre que l'utilisateur ferme la fenêtre
Write-Host "Appuyez sur Entrée pour arrêter l'application..." -ForegroundColor Yellow
Read-Host

Write-Host ""
Write-Host "Arrêt de l'application..." -ForegroundColor Yellow
docker-compose down | Out-Null
Write-Host "Application arrêtée." -ForegroundColor Green
Read-Host "Appuyez sur Entrée pour fermer"

