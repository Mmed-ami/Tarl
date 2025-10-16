# Script de Vérification de Connectivité Frontend-Backend
# Plateforme TARL - Octobre 2025

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   VÉRIFICATION CONNEXION FRONTEND-BACKEND - PLATEFORME TARL ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Fonction pour tester un endpoint
function Test-Endpoint {
    param(
        [string]$Name,
        [string]$Url,
        [string]$Method = "GET",
        [hashtable]$Headers = @{}
    )
    
    Write-Host "Testing $Name..." -NoNewline
    
    try {
        $response = Invoke-WebRequest -Uri $Url -Method $Method -Headers $Headers -TimeoutSec 5 -UseBasicParsing -ErrorAction Stop
        
        if ($response.StatusCode -eq 200 -or $response.StatusCode -eq 201) {
            Write-Host " ✅ OK ($($response.StatusCode))" -ForegroundColor Green
            return $true
        } else {
            Write-Host " ⚠️  WARNING ($($response.StatusCode))" -ForegroundColor Yellow
            return $false
        }
    }
    catch {
        Write-Host " ❌ FAILED" -ForegroundColor Red
        Write-Host "   Error: $($_.Exception.Message)" -ForegroundColor DarkRed
        return $false
    }
}

# Compteurs
$totalTests = 0
$passedTests = 0

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "1. FRONTEND" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan

$totalTests++
if (Test-Endpoint -Name "Frontend Dev Server" -Url "http://localhost:5173") {
    $passedTests++
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "2. BACKEND SERVICES - HEALTH CHECKS" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan

# Auth Service
Write-Host "`n[AUTH SERVICE - Port 8081]" -ForegroundColor Cyan
$totalTests++
if (Test-Endpoint -Name "  Health Check" -Url "http://localhost:8081/api/auth/health") {
    $passedTests++
}

# Assessment Service
Write-Host "`n[ASSESSMENT SERVICE - Port 8082]" -ForegroundColor Cyan
$totalTests++
if (Test-Endpoint -Name "  Health Check" -Url "http://localhost:8082/api/health") {
    $passedTests++
}

# AI Service
Write-Host "`n[AI SERVICE - Port 8083]" -ForegroundColor Cyan
$totalTests++
if (Test-Endpoint -Name "  Health Check (Learning Paths)" -Url "http://localhost:8083/api/learning-paths/health") {
    $passedTests++
}

# Content Service
Write-Host "`n[CONTENT SERVICE - Port 8084]" -ForegroundColor Cyan
Write-Host "  ⚠️  Service non implémenté" -ForegroundColor DarkYellow

# Analytics Service
Write-Host "`n[ANALYTICS SERVICE - Port 8085]" -ForegroundColor Cyan
Write-Host "  ⚠️  Service non implémenté" -ForegroundColor DarkYellow

# Gateway
Write-Host "`n[GATEWAY SERVICE - Port 8080]" -ForegroundColor Cyan
$totalTests++
if (Test-Endpoint -Name "  Gateway Status" -Url "http://localhost:8080/actuator/health") {
    $passedTests++
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "3. ENDPOINTS CRITIQUES - FONCTIONNALITÉS PRINCIPALES" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan

# Note: Ces tests nécessiteraient un token JWT
Write-Host "`n⚠️  Tests des endpoints authentifiés nécessitent un token JWT" -ForegroundColor Yellow
Write-Host "   Pour tester manuellement:" -ForegroundColor Gray
Write-Host "   1. Se connecter via le frontend" -ForegroundColor Gray
Write-Host "   2. Ouvrir DevTools (F12)" -ForegroundColor Gray
Write-Host "   3. Vérifier Network tab lors de l'utilisation" -ForegroundColor Gray

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "4. BASE DE DONNÉES" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan

# Test connexion PostgreSQL
Write-Host "`nTesting PostgreSQL Connection..." -NoNewline
try {
    # Tenter une connexion psql simple
    $env:PGPASSWORD = "postgres"
    $result = psql -U postgres -d tarl_assessments_db -c "SELECT 1;" 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host " ✅ OK" -ForegroundColor Green
        $totalTests++
        $passedTests++
    } else {
        Write-Host " ❌ FAILED" -ForegroundColor Red
        $totalTests++
    }
}
catch {
    Write-Host " ❌ FAILED (psql non disponible ou DB inaccessible)" -ForegroundColor Red
    $totalTests++
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "5. SERVICES FRONTEND" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan

# Vérifier l'existence des services frontend
$frontendServices = @(
    "frontend/src/services/authService.js",
    "frontend/src/services/assessmentService.js",
    "frontend/src/services/classService.js",
    "frontend/src/services/teamService.js",
    "frontend/src/services/teacherService.js",
    "frontend/src/services/learningGroupService.js",
    "frontend/src/services/analyticsService.js",
    "frontend/src/services/contentService.js",
    "frontend/src/services/systemService.js"
)

Write-Host "`nVérification des fichiers services frontend:" -ForegroundColor Cyan

foreach ($service in $frontendServices) {
    $serviceName = Split-Path $service -Leaf
    Write-Host "  $serviceName..." -NoNewline
    
    if (Test-Path $service) {
        Write-Host " ✅" -ForegroundColor Green
        $totalTests++
        $passedTests++
    } else {
        Write-Host " ❌" -ForegroundColor Red
        $totalTests++
    }
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "RÉSUMÉ" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan

$percentage = [math]::Round(($passedTests / $totalTests) * 100, 2)

Write-Host ""
Write-Host "Tests réussis  : $passedTests / $totalTests" -ForegroundColor $(if ($passedTests -eq $totalTests) { "Green" } else { "Yellow" })
Write-Host "Pourcentage    : $percentage%" -ForegroundColor $(if ($percentage -ge 80) { "Green" } elseif ($percentage -ge 50) { "Yellow" } else { "Red" })

if ($percentage -ge 80) {
    Write-Host "`n✅ EXCELLENTE CONNECTIVITÉ" -ForegroundColor Green
    Write-Host "   La plateforme est opérationnelle!" -ForegroundColor Green
} elseif ($percentage -ge 50) {
    Write-Host "`n⚠️  CONNECTIVITÉ PARTIELLE" -ForegroundColor Yellow
    Write-Host "   Certains services ne sont pas accessibles." -ForegroundColor Yellow
    Write-Host "   Vérifiez que tous les services backend sont démarrés." -ForegroundColor Yellow
} else {
    Write-Host "`n❌ CONNECTIVITÉ FAIBLE" -ForegroundColor Red
    Write-Host "   La plupart des services ne sont pas accessibles." -ForegroundColor Red
    Write-Host "   Veuillez démarrer les services backend et réessayer." -ForegroundColor Red
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "SERVICES NON IMPLÉMENTÉS" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "❌ Analytics Service (Port 8085) - Backend vide" -ForegroundColor DarkYellow
Write-Host "❌ Content Service (Port 8084) - Backend vide" -ForegroundColor DarkYellow
Write-Host "❌ System Service - Inexistant" -ForegroundColor DarkYellow
Write-Host ""
Write-Host "⚠️  Note: Ces services ne bloquent PAS les fonctionnalités principales" -ForegroundColor Gray
Write-Host ""

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "ACTIONS RECOMMANDÉES" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Si le frontend ne répond pas:" -ForegroundColor Cyan
Write-Host "   cd frontend && npm run dev" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Si les services backend ne répondent pas:" -ForegroundColor Cyan
Write-Host "   cd backend && mvn spring-boot:run (pour chaque service)" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Si la base de données est inaccessible:" -ForegroundColor Cyan
Write-Host "   Vérifier que PostgreSQL est démarré" -ForegroundColor Gray
Write-Host "   net start postgresql-x64-XX (Windows)" -ForegroundColor Gray
Write-Host ""
Write-Host "4. Pour les détails de connexion:" -ForegroundColor Cyan
Write-Host "   Lire RAPPORT_CONNEXION_FRONTEND_BACKEND.md" -ForegroundColor Gray
Write-Host ""

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "Vérification terminée!" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Retourner le code de sortie approprié
if ($percentage -ge 80) {
    exit 0
} elseif ($percentage -ge 50) {
    exit 1
} else {
    exit 2
}

