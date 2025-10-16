#!/usr/bin/env pwsh
# Script de test pour la page Équipes Pédagogiques
# Vérifie que tous les services sont démarrés et accessibles

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "🎓 TEST DE LA PAGE ÉQUIPES PÉDAGOGIQUES" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Fonction pour tester un service
function Test-Service {
    param(
        [string]$Name,
        [string]$Url,
        [string]$Icon
    )
    
    Write-Host "$Icon Test de $Name..." -NoNewline
    
    try {
        $response = Invoke-WebRequest -Uri $Url -Method GET -TimeoutSec 5 -ErrorAction Stop
        if ($response.StatusCode -eq 200) {
            Write-Host " ✅ OK" -ForegroundColor Green
            return $true
        } else {
            Write-Host " ❌ ERREUR (Status: $($response.StatusCode))" -ForegroundColor Red
            return $false
        }
    } catch {
        Write-Host " ❌ NON ACCESSIBLE" -ForegroundColor Red
        Write-Host "   └─ Erreur: $($_.Exception.Message)" -ForegroundColor Yellow
        return $false
    }
}

Write-Host "📋 Vérification des services..." -ForegroundColor Yellow
Write-Host ""

# Test 1 : Frontend
Write-Host "1️⃣  FRONTEND (Port 3001)" -ForegroundColor Cyan
$frontendOk = Test-Service -Name "Frontend React" -Url "http://localhost:3001" -Icon "   🌐"
Write-Host ""

# Test 2 : Backend Auth Service
Write-Host "2️⃣  BACKEND - AUTH SERVICE (Port 8080)" -ForegroundColor Cyan
$backendOk = Test-Service -Name "Auth Service" -Url "http://localhost:8080/api/actuator/health" -Icon "   🔧"
Write-Host ""

# Test 3 : API Équipes (sans auth pour tester connectivité)
Write-Host "3️⃣  API ÉQUIPES" -ForegroundColor Cyan
Write-Host "   🎓 Test de l'API équipes..." -NoNewline

try {
    # Note: Cet appel échouera si non authentifié (401), mais ça prouve que l'endpoint existe
    $response = Invoke-WebRequest -Uri "http://localhost:8080/api/teams" -Method GET -TimeoutSec 5 -ErrorAction SilentlyContinue
    
    if ($response.StatusCode -eq 200) {
        Write-Host " ✅ OK (authentifié)" -ForegroundColor Green
        $apiOk = $true
    } elseif ($response.StatusCode -eq 401) {
        Write-Host " ⚠️  Endpoint accessible (nécessite authentification)" -ForegroundColor Yellow
        $apiOk = $true
    }
} catch {
    if ($_.Exception.Response.StatusCode -eq 401) {
        Write-Host " ⚠️  Endpoint accessible (nécessite authentification)" -ForegroundColor Yellow
        $apiOk = $true
    } else {
        Write-Host " ❌ NON ACCESSIBLE" -ForegroundColor Red
        $apiOk = $false
    }
}
Write-Host ""

# Résumé
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "📊 RÉSUMÉ DES TESTS" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

if ($frontendOk) {
    Write-Host "✅ Frontend:        Accessible" -ForegroundColor Green
} else {
    Write-Host "❌ Frontend:        Non accessible" -ForegroundColor Red
}

if ($backendOk) {
    Write-Host "✅ Backend:         Accessible" -ForegroundColor Green
} else {
    Write-Host "❌ Backend:         Non accessible" -ForegroundColor Red
}

if ($apiOk) {
    Write-Host "✅ API Équipes:     Accessible" -ForegroundColor Green
} else {
    Write-Host "❌ API Équipes:     Non accessible" -ForegroundColor Red
}

Write-Host ""

# Instructions
if ($frontendOk -and $backendOk -and $apiOk) {
    Write-Host "🎉 TOUS LES SERVICES SONT OPÉRATIONNELS !" -ForegroundColor Green
    Write-Host ""
    Write-Host "➡️  Accédez à la page équipes :" -ForegroundColor Cyan
    Write-Host "   http://localhost:3001/dashboard/equipes" -ForegroundColor White
    Write-Host ""
    Write-Host "📖 Consultez le guide complet dans : GUIDE_PAGE_EQUIPES.md" -ForegroundColor Yellow
} else {
    Write-Host "⚠️  CERTAINS SERVICES NE SONT PAS DISPONIBLES" -ForegroundColor Yellow
    Write-Host ""
    
    if (-not $backendOk) {
        Write-Host "🔧 Pour démarrer le backend :" -ForegroundColor Cyan
        Write-Host "   cd backend/auth-service" -ForegroundColor White
        Write-Host "   mvn spring-boot:run" -ForegroundColor White
        Write-Host ""
    }
    
    if (-not $frontendOk) {
        Write-Host "🌐 Pour démarrer le frontend :" -ForegroundColor Cyan
        Write-Host "   cd frontend" -ForegroundColor White
        Write-Host "   npm run dev" -ForegroundColor White
        Write-Host ""
    }
    
    Write-Host "💡 Ou utilisez le script complet :" -ForegroundColor Cyan
    Write-Host "   ./demarrer-plateforme.bat" -ForegroundColor White
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Retourner le code de sortie approprié
if ($frontendOk -and $backendOk -and $apiOk) {
    exit 0
} else {
    exit 1
}

