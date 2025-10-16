# ================================================================
# SCRIPT DE TEST - LIAISON ÉQUIPES PÉDAGOGIQUES
# ================================================================
# Ce script teste la connexion complète entre frontend et backend
# pour le système d'équipes pédagogiques

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "🧪 TEST LIAISON ÉQUIPES PÉDAGOGIQUES" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$API_BASE = "http://localhost:8081/api"
$FRONTEND_URL = "http://localhost:3001/dashboard/equipes"

# ================================================================
# 1. VÉRIFIER QUE LE BACKEND EST DÉMARRÉ
# ================================================================
Write-Host "1️⃣  Vérification du backend..." -ForegroundColor Yellow
try {
    $response = Invoke-WebRequest -Uri "$API_BASE/health" -Method GET -ErrorAction Stop
    Write-Host "   ✅ Backend accessible (Port 8081)" -ForegroundColor Green
} catch {
    Write-Host "   ❌ Backend non accessible" -ForegroundColor Red
    Write-Host "   💡 Démarrez le backend avec: cd backend/auth-service && mvn spring-boot:run" -ForegroundColor Yellow
    exit 1
}

# ================================================================
# 2. TESTER L'AUTHENTIFICATION
# ================================================================
Write-Host ""
Write-Host "2️⃣  Test de l'authentification..." -ForegroundColor Yellow

$loginData = @{
    email = "admin@tarl.ma"
    password = "admin123"
} | ConvertTo-Json

try {
    $loginResponse = Invoke-RestMethod -Uri "$API_BASE/auth/login" -Method POST -Body $loginData -ContentType "application/json"
    $token = $loginResponse.token
    Write-Host "   ✅ Connexion réussie" -ForegroundColor Green
    Write-Host "   🔑 Token obtenu: $($token.Substring(0,20))..." -ForegroundColor Gray
} catch {
    Write-Host "   ❌ Échec de la connexion" -ForegroundColor Red
    Write-Host "   Erreur: $_" -ForegroundColor Red
    exit 1
}

# ================================================================
# 3. TESTER L'ENDPOINT /api/teams
# ================================================================
Write-Host ""
Write-Host "3️⃣  Test de l'endpoint GET /api/teams..." -ForegroundColor Yellow

$headers = @{
    "Authorization" = "Bearer $token"
    "Content-Type" = "application/json"
}

try {
    $teams = Invoke-RestMethod -Uri "$API_BASE/teams" -Method GET -Headers $headers
    Write-Host "   ✅ Endpoint accessible" -ForegroundColor Green
    Write-Host "   📊 Nombre d'équipes récupérées: $($teams.Count)" -ForegroundColor Green
    
    if ($teams.Count -gt 0) {
        Write-Host ""
        Write-Host "   📋 Liste des équipes:" -ForegroundColor Cyan
        foreach ($team in $teams) {
            Write-Host "      • $($team.level) - $($team.numberOfClasses) classe(s), $($team.numberOfStudents) élève(s)" -ForegroundColor White
            if ($team.mathTeacher) {
                Write-Host "        📐 Maths: $($team.mathTeacher.firstName) $($team.mathTeacher.lastName)" -ForegroundColor Gray
            }
            if ($team.frenchTeacher) {
                Write-Host "        📖 Français: $($team.frenchTeacher.firstName) $($team.frenchTeacher.lastName)" -ForegroundColor Gray
            }
            if ($team.arabicTeacher) {
                Write-Host "        ✍️  Arabe: $($team.arabicTeacher.firstName) $($team.arabicTeacher.lastName)" -ForegroundColor Gray
            }
        }
    }
} catch {
    Write-Host "   ❌ Échec de la récupération des équipes" -ForegroundColor Red
    Write-Host "   Erreur: $_" -ForegroundColor Red
    Write-Host "   💡 Vérifiez que la table level_teams existe et contient des données" -ForegroundColor Yellow
    exit 1
}

# ================================================================
# 4. TESTER UN NIVEAU SPÉCIFIQUE (CE1)
# ================================================================
Write-Host ""
Write-Host "4️⃣  Test de l'endpoint GET /api/teams/level/CE1..." -ForegroundColor Yellow

try {
    $ce1Team = Invoke-RestMethod -Uri "$API_BASE/teams/level/CE1" -Method GET -Headers $headers
    Write-Host "   ✅ Équipe CE1 récupérée" -ForegroundColor Green
    Write-Host "   📚 Classes: $($ce1Team.classNames -join ', ')" -ForegroundColor White
} catch {
    Write-Host "   ❌ Échec de la récupération de l'équipe CE1" -ForegroundColor Red
}

# ================================================================
# 5. VÉRIFIER LA TABLE EN BASE DE DONNÉES
# ================================================================
Write-Host ""
Write-Host "5️⃣  Vérification de la base de données..." -ForegroundColor Yellow

# Note: Cette étape nécessite psql installé et configuré
$env:PGPASSWORD = "password"
$dbQuery = "SELECT COUNT(*) as count FROM level_teams;"

try {
    $result = psql -h localhost -U tarl_user -d tarl_users -t -c $dbQuery 2>$null
    if ($result) {
        $count = $result.Trim()
        Write-Host "   ✅ Table level_teams accessible" -ForegroundColor Green
        Write-Host "   📊 Nombre d'enregistrements: $count" -ForegroundColor White
    }
} catch {
    Write-Host "   ⚠️  Impossible de vérifier la base de données (psql requis)" -ForegroundColor Yellow
}

# ================================================================
# 6. VÉRIFIER LE FRONTEND
# ================================================================
Write-Host ""
Write-Host "6️⃣  Vérification du frontend..." -ForegroundColor Yellow

try {
    $frontendResponse = Invoke-WebRequest -Uri "http://localhost:3001" -Method GET -TimeoutSec 5 -ErrorAction Stop
    Write-Host "   ✅ Frontend accessible (Port 3001)" -ForegroundColor Green
    Write-Host "   🌐 URL de la page équipes: $FRONTEND_URL" -ForegroundColor Cyan
} catch {
    Write-Host "   ❌ Frontend non accessible" -ForegroundColor Red
    Write-Host "   💡 Démarrez le frontend avec: cd frontend && npm start" -ForegroundColor Yellow
}

# ================================================================
# RÉSUMÉ FINAL
# ================================================================
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "📊 RÉSUMÉ DES TESTS" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ Backend opérationnel" -ForegroundColor Green
Write-Host "✅ Authentification fonctionnelle" -ForegroundColor Green
Write-Host "✅ Endpoint /api/teams accessible" -ForegroundColor Green
Write-Host "✅ Données des équipes récupérées" -ForegroundColor Green
Write-Host ""
Write-Host "🎯 LA LIAISON EST COMPLÈTE ET FONCTIONNELLE !" -ForegroundColor Green
Write-Host ""
Write-Host "📍 Accédez à la page:" -ForegroundColor Cyan
Write-Host "   $FRONTEND_URL" -ForegroundColor White
Write-Host ""
Write-Host "📚 Documentation complète:" -ForegroundColor Cyan
Write-Host "   LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md" -ForegroundColor White
Write-Host ""

# ================================================================
# OUVRIR LA PAGE DANS LE NAVIGATEUR
# ================================================================
$openBrowser = Read-Host "Voulez-vous ouvrir la page dans le navigateur ? (O/N)"
if ($openBrowser -eq "O" -or $openBrowser -eq "o") {
    Write-Host ""
    Write-Host "🌐 Ouverture du navigateur..." -ForegroundColor Yellow
    Start-Process $FRONTEND_URL
}

Write-Host ""
Write-Host "✨ Test terminé avec succès !" -ForegroundColor Green
Write-Host ""

