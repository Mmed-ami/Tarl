# ================================================================
# DIAGNOSTIC ÉQUIPES PÉDAGOGIQUES
# ================================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🔍 DIAGNOSTIC ÉQUIPES PÉDAGOGIQUES" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$issues = @()
$API_BASE = "http://localhost:8081/api"

# ================================================================
# 1. VÉRIFIER LES SERVEURS
# ================================================================
Write-Host "1️⃣  Vérification des serveurs..." -ForegroundColor Yellow

# Backend
$backendRunning = Test-NetConnection localhost -Port 8081 -InformationLevel Quiet -WarningAction SilentlyContinue
if ($backendRunning) {
    Write-Host "   ✅ Backend DÉMARRÉ (Port 8081)" -ForegroundColor Green
} else {
    Write-Host "   ❌ Backend NON DÉMARRÉ (Port 8081)" -ForegroundColor Red
    $issues += "Backend non démarré"
}

# Frontend
$frontendRunning = Test-NetConnection localhost -Port 3001 -InformationLevel Quiet -WarningAction SilentlyContinue
if ($frontendRunning) {
    Write-Host "   ✅ Frontend DÉMARRÉ (Port 3001)" -ForegroundColor Green
} else {
    Write-Host "   ❌ Frontend NON DÉMARRÉ (Port 3001)" -ForegroundColor Red
    $issues += "Frontend non démarré"
}

# ================================================================
# 2. VÉRIFIER LA TABLE level_teams
# ================================================================
Write-Host ""
Write-Host "2️⃣  Vérification de la table level_teams..." -ForegroundColor Yellow

$env:PGPASSWORD = "password"
$tableExists = psql -h localhost -U tarl_user -d tarl_users -t -c "SELECT EXISTS (SELECT FROM information_schema.tables WHERE table_name = 'level_teams');" 2>$null

if ($tableExists -match "t") {
    Write-Host "   ✅ Table level_teams EXISTE" -ForegroundColor Green
    
    # Compter les enregistrements
    $count = psql -h localhost -U tarl_user -d tarl_users -t -c "SELECT COUNT(*) FROM level_teams;" 2>$null
    if ($count) {
        $count = $count.Trim()
        if ($count -gt 0) {
            Write-Host "   ✅ $count équipe(s) dans la table" -ForegroundColor Green
        } else {
            Write-Host "   ⚠️  Table VIDE (0 équipes)" -ForegroundColor Yellow
            $issues += "Table level_teams vide"
        }
    }
} else {
    Write-Host "   ❌ Table level_teams N'EXISTE PAS" -ForegroundColor Red
    $issues += "Table level_teams manquante"
}

# ================================================================
# 3. TESTER L'ENDPOINT /api/teams (SANS AUTH)
# ================================================================
Write-Host ""
Write-Host "3️⃣  Test de l'endpoint /api/teams (sans auth)..." -ForegroundColor Yellow

try {
    $response = Invoke-WebRequest -Uri "$API_BASE/teams" -Method GET -ErrorAction Stop
    Write-Host "   ✅ Endpoint accessible (pas besoin d'auth ?)" -ForegroundColor Green
} catch {
    if ($_.Exception.Response.StatusCode -eq 401) {
        Write-Host "   ⚠️  Endpoint protégé (401 - Authentification requise)" -ForegroundColor Yellow
        Write-Host "   ℹ️  C'est NORMAL, continuons avec l'auth..." -ForegroundColor Gray
    } elseif ($_.Exception.Response.StatusCode -eq 403) {
        Write-Host "   ⚠️  Endpoint protégé (403 - Accès refusé)" -ForegroundColor Yellow
    } else {
        Write-Host "   ❌ Erreur: $($_.Exception.Message)" -ForegroundColor Red
        $issues += "Endpoint /api/teams inaccessible"
    }
}

# ================================================================
# 4. TESTER AVEC AUTHENTIFICATION
# ================================================================
Write-Host ""
Write-Host "4️⃣  Test avec authentification admin..." -ForegroundColor Yellow

$loginData = @{
    email = "admin@tarl.ma"
    password = "admin123"
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Uri "$API_BASE/auth/login" -Method POST -Body $loginData -ContentType "application/json" -ErrorAction Stop
    $token = $loginResponse.token
    Write-Host "   ✅ Connexion admin réussie" -ForegroundColor Green
    
    # Tester /api/teams avec le token
    $headers = @{
        "Authorization" = "Bearer $token"
    }
    
    try {
        $teams = Invoke-RestMethod -Uri "$API_BASE/teams" -Method GET -Headers $headers
        Write-Host "   ✅ Endpoint /api/teams accessible avec auth" -ForegroundColor Green
        Write-Host "   📊 Nombre d'équipes retournées: $($teams.Count)" -ForegroundColor Cyan
        
        if ($teams.Count -eq 0) {
            Write-Host "   ⚠️  PROBLÈME: L'API retourne 0 équipes !" -ForegroundColor Yellow
            $issues += "API retourne 0 équipes"
        } else {
            Write-Host ""
            Write-Host "   📋 Équipes retournées:" -ForegroundColor Cyan
            foreach ($team in $teams) {
                Write-Host "      • $($team.level) - $($team.numberOfClasses) classe(s)" -ForegroundColor White
            }
        }
    } catch {
        Write-Host "   ❌ Échec de l'accès à /api/teams avec auth" -ForegroundColor Red
        Write-Host "   Erreur: $($_.Exception.Message)" -ForegroundColor Red
        $issues += "Endpoint /api/teams inaccessible même avec auth"
    }
} catch {
    Write-Host "   ❌ Échec de la connexion admin" -ForegroundColor Red
    Write-Host "   Erreur: $($_.Exception.Message)" -ForegroundColor Red
    $issues += "Impossible de se connecter en admin"
}

# ================================================================
# 5. VÉRIFIER LE FICHIER TeamsManagementSidebar.jsx
# ================================================================
Write-Host ""
Write-Host "5️⃣  Vérification du composant frontend..." -ForegroundColor Yellow

$componentPath = "frontend\src\components\admin\TeamsManagementSidebar.jsx"
if (Test-Path $componentPath) {
    Write-Host "   ✅ Fichier TeamsManagementSidebar.jsx existe" -ForegroundColor Green
} else {
    Write-Host "   ❌ Fichier TeamsManagementSidebar.jsx MANQUANT" -ForegroundColor Red
    $issues += "Composant TeamsManagementSidebar.jsx manquant"
}

# Vérifier teamService.js
$servicePath = "frontend\src\services\teamService.js"
if (Test-Path $servicePath) {
    Write-Host "   ✅ Fichier teamService.js existe" -ForegroundColor Green
} else {
    Write-Host "   ❌ Fichier teamService.js MANQUANT" -ForegroundColor Red
    $issues += "Service teamService.js manquant"
}

# ================================================================
# 6. VÉRIFIER LA ROUTE DANS DashboardPage.jsx
# ================================================================
Write-Host ""
Write-Host "6️⃣  Vérification de la route /dashboard/equipes..." -ForegroundColor Yellow

$dashboardPath = "frontend\src\pages\DashboardPage.jsx"
if (Test-Path $dashboardPath) {
    $content = Get-Content $dashboardPath -Raw
    
    if ($content -match "TeamsManagementSidebar") {
        Write-Host "   ✅ Composant TeamsManagementSidebar importé" -ForegroundColor Green
    } else {
        Write-Host "   ❌ Composant TeamsManagementSidebar NON importé" -ForegroundColor Red
        $issues += "TeamsManagementSidebar non importé dans DashboardPage"
    }
    
    if ($content -match "activeTab === 'teams'") {
        Write-Host "   ✅ Route 'teams' configurée" -ForegroundColor Green
    } else {
        Write-Host "   ❌ Route 'teams' NON configurée" -ForegroundColor Red
        $issues += "Route 'teams' manquante"
    }
    
    if ($content -match "/dashboard/equipes") {
        Write-Host "   ✅ URL /dashboard/equipes mappée" -ForegroundColor Green
    } else {
        Write-Host "   ⚠️  URL /dashboard/equipes peut-être non mappée" -ForegroundColor Yellow
    }
} else {
    Write-Host "   ❌ Fichier DashboardPage.jsx MANQUANT" -ForegroundColor Red
}

# ================================================================
# RÉSUMÉ
# ================================================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "📊 RÉSUMÉ DU DIAGNOSTIC" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

if ($issues.Count -eq 0) {
    Write-Host "✅ AUCUN PROBLÈME DÉTECTÉ !" -ForegroundColor Green
    Write-Host ""
    Write-Host "Tout semble en ordre. Essayez:" -ForegroundColor White
    Write-Host "1. Ouvrez http://localhost:3001/dashboard/equipes" -ForegroundColor Cyan
    Write-Host "2. Connectez-vous en admin (admin@tarl.ma / admin123)" -ForegroundColor Cyan
    Write-Host "3. Vérifiez la console du navigateur (F12) pour d'éventuelles erreurs" -ForegroundColor Cyan
} else {
    Write-Host "⚠️  $($issues.Count) PROBLÈME(S) DÉTECTÉ(S) :" -ForegroundColor Yellow
    Write-Host ""
    foreach ($issue in $issues) {
        Write-Host "   ❌ $issue" -ForegroundColor Red
    }
    Write-Host ""
    Write-Host "🔧 ACTIONS RECOMMANDÉES :" -ForegroundColor Yellow
    Write-Host ""
    
    if ($issues -contains "Table level_teams manquante" -or $issues -contains "Table level_teams vide") {
        Write-Host "1. Créer/peupler la table:" -ForegroundColor Cyan
        Write-Host "   psql -h localhost -U tarl_user -d tarl_users -f create_level_teams.sql" -ForegroundColor White
        Write-Host ""
    }
    
    if ($issues -contains "Backend non démarré") {
        Write-Host "2. Démarrer le backend:" -ForegroundColor Cyan
        Write-Host "   cd backend\auth-service" -ForegroundColor White
        Write-Host "   mvn spring-boot:run" -ForegroundColor White
        Write-Host ""
    }
    
    if ($issues -contains "Frontend non démarré") {
        Write-Host "3. Démarrer le frontend:" -ForegroundColor Cyan
        Write-Host "   cd frontend" -ForegroundColor White
        Write-Host "   npm start" -ForegroundColor White
        Write-Host ""
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

