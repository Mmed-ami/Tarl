# Script de démarrage fiable pour la Plateforme TARL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Démarrage Plateforme TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérification de Docker
Write-Host "[1/6] Vérification de Docker..." -ForegroundColor Yellow
try {
    $dockerVersion = docker --version
    Write-Host "   Docker est installé: $dockerVersion" -ForegroundColor Cyan
} catch {
    Write-Host "❌ Docker n'est pas installé" -ForegroundColor Red
    Write-Host "   Veuillez installer Docker Desktop" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Vérification que Docker Desktop est démarré
Write-Host "   Vérification que Docker Desktop est démarré..." -ForegroundColor Cyan
try {
    $dockerPs = docker ps 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "Docker daemon non disponible"
    }
    Write-Host "✅ Docker Desktop est en cours d'exécution" -ForegroundColor Green
} catch {
    Write-Host ""
    Write-Host "❌ Docker Desktop n'est pas démarré !" -ForegroundColor Red
    Write-Host ""
    Write-Host "   SOLUTION:" -ForegroundColor Yellow
    Write-Host "   1. Ouvrez le menu Démarrer de Windows" -ForegroundColor White
    Write-Host "   2. Cherchez et lancez 'Docker Desktop'" -ForegroundColor White
    Write-Host "   3. Attendez que l'icône Docker dans la barre des tâches" -ForegroundColor White
    Write-Host "      soit stable (pas d'animation)" -ForegroundColor White
    Write-Host "   4. Relancez ce script" -ForegroundColor White
    Write-Host ""
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Arrêt des conteneurs existants
Write-Host ""
Write-Host "[2/6] Arrêt des conteneurs existants..." -ForegroundColor Yellow
docker-compose down --remove-orphans | Out-Null
Write-Host "✅ Conteneurs arrêtés" -ForegroundColor Green

# Suppression des images obsolètes
Write-Host ""
Write-Host "[3/6] Nettoyage des images..." -ForegroundColor Yellow
docker image prune -f | Out-Null
Write-Host "✅ Images nettoyées" -ForegroundColor Green

# Démarrage des services
Write-Host ""
Write-Host "[4/6] Démarrage des services..." -ForegroundColor Yellow
docker-compose up -d --build

# Attente que les services soient prêts
Write-Host ""
Write-Host "[5/6] Attente que les services soient prêts..." -ForegroundColor Yellow
$timeout = 60
$elapsed = 0

# Attendre le gateway
do {
    if ($elapsed -ge $timeout) {
        Write-Host "❌ Timeout atteint. Les services mettent trop de temps à démarrer" -ForegroundColor Red
        break
    }
    
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:8080/api/health" -UseBasicParsing -TimeoutSec 2 -ErrorAction Stop
        if ($response.StatusCode -eq 200) {
            Write-Host "✅ Gateway prêt" -ForegroundColor Green
            break
        }
    } catch {
        # Continue à attendre
    }
    
    Write-Host "⏳ Attente du gateway ($elapsed s/$timeout s)..." -ForegroundColor Yellow
    Start-Sleep -Seconds 3
    $elapsed += 3
} while ($elapsed -lt $timeout)

# Attendre le frontend
if ($elapsed -lt $timeout) {
    do {
        try {
            $response = Invoke-WebRequest -Uri "http://localhost:3001/health" -UseBasicParsing -TimeoutSec 2 -ErrorAction Stop
            if ($response.StatusCode -eq 200) {
                Write-Host "✅ Frontend prêt" -ForegroundColor Green
                break
            }
        } catch {
            # Continue à attendre
        }
        
        Write-Host "⏳ Attente du frontend..." -ForegroundColor Yellow
        Start-Sleep -Seconds 2
        $elapsed += 2
    } while ($elapsed -lt $timeout)
}

# Test du proxy API
if ($elapsed -lt $timeout) {
    do {
        try {
            $response = Invoke-WebRequest -Uri "http://localhost:3001/api/health" -UseBasicParsing -TimeoutSec 2 -ErrorAction Stop
            if ($response.StatusCode -eq 200) {
                Write-Host "✅ Proxy API fonctionnel" -ForegroundColor Green
                break
            }
        } catch {
            # Continue à attendre
        }
        
        Write-Host "⏳ Attente du proxy API..." -ForegroundColor Yellow
        Start-Sleep -Seconds 2
        $elapsed += 2
    } while ($elapsed -lt $timeout)
}

if ($elapsed -lt $timeout) {
    Write-Host ""
    Write-Host "[6/6] ✅ Tous les services sont prêts !" -ForegroundColor Green
}

# Affichage du statut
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
Write-Host "   Comptes de Test Disponibles" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "👨‍💼 COMPTE ADMIN:" -ForegroundColor Yellow
Write-Host "   📧 Email:     " -NoNewline -ForegroundColor White
Write-Host "admin@tarl.ma" -ForegroundColor Green
Write-Host "   🔑 Password:  " -NoNewline -ForegroundColor White
Write-Host "admin2025!" -ForegroundColor Green
Write-Host ""
Write-Host "👨‍🎓 COMPTE ÉTUDIANT (optionnel):" -ForegroundColor Yellow
Write-Host "   📧 Email:     " -NoNewline -ForegroundColor White
Write-Host "test@tarl.com" -ForegroundColor Green
Write-Host "   🔑 Password:  " -NoNewline -ForegroundColor White
Write-Host "password123" -ForegroundColor Green
Write-Host "   ⚠️  Note:     " -NoNewline -ForegroundColor White
Write-Host "Exécutez database/fix-user-accounts.sql si ce compte n'existe pas" -ForegroundColor Yellow
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Instructions" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Ouvrez votre navigateur" -ForegroundColor White
Write-Host "2. Allez sur " -NoNewline -ForegroundColor White
Write-Host "http://localhost:3001" -ForegroundColor Blue
Write-Host "3. Si vous voyez 'Failed to fetch', rafraîchissez la page (F5)" -ForegroundColor Yellow
Write-Host "4. Connectez-vous avec le compte de test ci-dessus" -ForegroundColor White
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
