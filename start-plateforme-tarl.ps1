# Script de démarrage fiable pour la Plateforme TARL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   Démarrage Plateforme TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérification de Docker
Write-Host "[1/7] Vérification de Docker..." -ForegroundColor Yellow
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
Write-Host "[2/7] Arrêt des conteneurs existants..." -ForegroundColor Yellow
docker-compose down --remove-orphans | Out-Null
Write-Host "✅ Conteneurs arrêtés" -ForegroundColor Green

# Suppression des images obsolètes
Write-Host ""
Write-Host "[3/7] Nettoyage des images..." -ForegroundColor Yellow
docker image prune -f | Out-Null
Write-Host "✅ Images nettoyées" -ForegroundColor Green

# Pré-pull des images de base avec retries
Write-Host "" 
Write-Host "[4/7] Pré-pull des images de base (avec retries)..." -ForegroundColor Yellow

function Invoke-WithRetry {
    param(
        [Parameter(Mandatory=$true)] [scriptblock] $Action,
        [int] $MaxAttempts = 5,
        [int] $DelaySeconds = 5,
        [string] $Description = ""
    )
    $attempt = 0
    while ($attempt -lt $MaxAttempts) {
        $attempt++
        try {
            & $Action
            if ($LASTEXITCODE -eq 0) {
                if ($Description) { Write-Host "   [OK] $Description" -ForegroundColor Green }
                return $true
            }
        } catch {
            # no-op, will retry
        }
        if ($attempt -lt $MaxAttempts) {
            if ($Description) {
                Write-Host ("   Echec: {0} - nouvelle tentative dans {1}s... ({2}/{3})" -f $Description, $DelaySeconds, $attempt, $MaxAttempts) -ForegroundColor Yellow
            } else {
                Write-Host ("   Echec - nouvelle tentative dans {0}s... ({1}/{2})" -f $DelaySeconds, $attempt, $MaxAttempts) -ForegroundColor Yellow
            }
            Start-Sleep -Seconds $DelaySeconds
        }
    }
    return $false
}

function Pull-ImageWithRetry {
    param([Parameter(Mandatory=$true)][string] $Image)
    Write-Host "   Pull $Image" -ForegroundColor Cyan
    $ok = Invoke-WithRetry -Action { docker pull $Image | Out-Null } -MaxAttempts 5 -DelaySeconds 5 -Description "Pull $Image"
    if (-not $ok) { throw "Echec pull $Image apres plusieurs tentatives" }
}

try {
    $mirror = "public.ecr.aws/docker/library"
    Pull-ImageWithRetry -Image "$mirror/node:20.17-alpine3.19"
    Pull-ImageWithRetry -Image "$mirror/python:3.10.14-slim-bullseye"
    Pull-ImageWithRetry -Image "$mirror/eclipse-temurin:17-jre"
    Pull-ImageWithRetry -Image "$mirror/maven:3.8.5-eclipse-temurin-17"
    Pull-ImageWithRetry -Image "$mirror/postgres:15"
    Pull-ImageWithRetry -Image "$mirror/redis:7-alpine"
    Write-Host "✅ Pré-pull terminé" -ForegroundColor Green
} catch {
    Write-Host "❌ $_" -ForegroundColor Red
    Write-Host "   Astuce: réessayez plus tard, Docker Hub peut renvoyer 503 temporairement." -ForegroundColor Yellow
}

# Démarrage des services
Write-Host ""
Write-Host "[5/7] Démarrage des services..." -ForegroundColor Yellow

# Build avec retries et timeout
Write-Host "   Construction des images (peut prendre plusieurs minutes)..." -ForegroundColor Cyan
$buildOk = Invoke-WithRetry -Action { 
    $job = Start-Job -ScriptBlock { docker-compose build --no-cache }
    $timeout = 600 # 10 minutes
    $elapsed = 0
    while ($job.State -eq "Running" -and $elapsed -lt $timeout) {
        Start-Sleep -Seconds 10
        $elapsed += 10
        Write-Host "   Build en cours... ($elapsed s/$timeout s)" -ForegroundColor Yellow
    }
    if ($job.State -eq "Running") {
        Stop-Job $job
        Remove-Job $job
        throw "Timeout du build"
    }
    $result = Receive-Job $job
    Remove-Job $job
    if ($LASTEXITCODE -ne 0) { throw "Build failed" }
} -MaxAttempts 2 -DelaySeconds 15 -Description "docker-compose build"

if (-not $buildOk) {
    Write-Host "❌ Echec du build apres plusieurs tentatives" -ForegroundColor Red
    Write-Host "   Tentative de démarrage avec les images existantes..." -ForegroundColor Yellow
}

# Up avec retries
Write-Host "   Démarrage des conteneurs..." -ForegroundColor Cyan
$upOk = Invoke-WithRetry -Action { docker-compose up -d --remove-orphans } -MaxAttempts 3 -DelaySeconds 5 -Description "docker-compose up -d"
if (-not $upOk) {
    Write-Host "❌ Echec du démarrage des services apres plusieurs tentatives" -ForegroundColor Red
    exit 1
}

# Attente que les services soient prêts
Write-Host ""
Write-Host "[6/7] Attente que les services soient prêts..." -ForegroundColor Yellow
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
    Write-Host "[7/7] ✅ Tous les services sont prêts !" -ForegroundColor Green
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
