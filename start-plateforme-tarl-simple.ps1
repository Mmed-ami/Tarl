# Script de démarrage simplifié pour la Plateforme TARL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Démarrage Plateforme TARL (Simple)" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérification de Docker
Write-Host "[1/5] Vérification de Docker..." -ForegroundColor Yellow
try {
    $dockerVersion = docker --version
    Write-Host "   Docker est installé: $dockerVersion" -ForegroundColor Cyan
} catch {
    Write-Host "❌ Docker n'est pas installé" -ForegroundColor Red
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
    Write-Host "❌ Docker Desktop n'est pas démarré !" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

# Arrêt des conteneurs existants
Write-Host ""
Write-Host "[2/5] Arrêt des conteneurs existants..." -ForegroundColor Yellow
docker-compose down --remove-orphans | Out-Null
Write-Host "✅ Conteneurs arrêtés" -ForegroundColor Green

# Vérification des images
Write-Host ""
Write-Host "[3/5] Vérification des images..." -ForegroundColor Yellow
$images = docker images --format "{{.Repository}}:{{.Tag}}" | Where-Object { $_ -like "plateforme_tarl-*" }
if ($images.Count -lt 8) {
    Write-Host "⚠️  Certaines images manquent, construction rapide..." -ForegroundColor Yellow
    docker-compose build --parallel --no-cache 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Echec du build" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "✅ Images disponibles" -ForegroundColor Green
}

# Démarrage des services
Write-Host ""
Write-Host "[4/5] Démarrage des services..." -ForegroundColor Yellow
docker-compose up -d --remove-orphans
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Echec du démarrage" -ForegroundColor Red
    exit 1
}
Write-Host "✅ Services démarrés" -ForegroundColor Green

# Attente que les services soient prêts
Write-Host ""
Write-Host "[5/5] Attente que les services soient prêts..." -ForegroundColor Yellow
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
Write-Host "👨‍🎓 COMPTE ÉTUDIANT:" -ForegroundColor Yellow
Write-Host "   📧 Email:     " -NoNewline -ForegroundColor White
Write-Host "test@tarl.com" -ForegroundColor Green
Write-Host "   🔑 Password:  " -NoNewline -ForegroundColor White
Write-Host "password123" -ForegroundColor Green
Write-Host ""

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Instructions" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "1. Ouvrez votre navigateur" -ForegroundColor White
Write-Host "2. Allez sur " -NoNewline -ForegroundColor White
Write-Host "http://localhost:3001" -ForegroundColor Blue
Write-Host "3. Connectez-vous avec le compte de test ci-dessus" -ForegroundColor White
Write-Host ""
Write-Host "Pour arrêter l'application, appuyez sur Entrée..." -ForegroundColor Gray
Read-Host

Write-Host ""
Write-Host "Arrêt de l'application..." -ForegroundColor Yellow
docker-compose down | Out-Null
Write-Host "Application arrêtée." -ForegroundColor Green
Read-Host "Appuyez sur Entrée pour fermer"
