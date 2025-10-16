# Script PowerShell pour vérifier toutes les fonctionnalités de la page élève
# Usage: .\test-page-eleve.ps1

Write-Host "🔍 VÉRIFICATION DE LA PAGE ÉLÈVE" -ForegroundColor Cyan
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

$errorsFound = $false

# 1. Vérifier les services backend
Write-Host "1️⃣  Vérification des services backend..." -ForegroundColor Yellow
Write-Host ""

# Auth Service (Port 8080)
try {
    $authResponse = Invoke-WebRequest -Uri "http://localhost:8080/actuator/health" -Method Get -TimeoutSec 5 -ErrorAction Stop
    if ($authResponse.StatusCode -eq 200) {
        Write-Host "   ✅ Auth Service (Port 8080): " -NoNewline -ForegroundColor Green
        Write-Host "ACTIF" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ Auth Service (Port 8080): " -NoNewline -ForegroundColor Red
    Write-Host "INACTIF" -ForegroundColor Red
    $errorsFound = $true
}

# Assessment Service (Port 8082)
try {
    $assessResponse = Invoke-WebRequest -Uri "http://localhost:8082/actuator/health" -Method Get -TimeoutSec 5 -ErrorAction Stop
    if ($assessResponse.StatusCode -eq 200) {
        Write-Host "   ✅ Assessment Service (Port 8082): " -NoNewline -ForegroundColor Green
        Write-Host "ACTIF" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ Assessment Service (Port 8082): " -NoNewline -ForegroundColor Red
    Write-Host "INACTIF" -ForegroundColor Red
    $errorsFound = $true
}

# Gateway Service (Port 8888)
try {
    $gatewayResponse = Invoke-WebRequest -Uri "http://localhost:8888/actuator/health" -Method Get -TimeoutSec 5 -ErrorAction Stop
    if ($gatewayResponse.StatusCode -eq 200) {
        Write-Host "   ✅ Gateway Service (Port 8888): " -NoNewline -ForegroundColor Green
        Write-Host "ACTIF" -ForegroundColor Green
    }
} catch {
    Write-Host "   ⚠️  Gateway Service (Port 8888): " -NoNewline -ForegroundColor Yellow
    Write-Host "INACTIF (Optionnel)" -ForegroundColor Yellow
}

Write-Host ""

# 2. Vérifier le frontend
Write-Host "2️⃣  Vérification du frontend..." -ForegroundColor Yellow
Write-Host ""

try {
    $frontendResponse = Invoke-WebRequest -Uri "http://localhost:5173" -Method Get -TimeoutSec 5 -ErrorAction Stop
    if ($frontendResponse.StatusCode -eq 200) {
        Write-Host "   ✅ Frontend React (Port 5173): " -NoNewline -ForegroundColor Green
        Write-Host "ACTIF" -ForegroundColor Green
    }
} catch {
    Write-Host "   ❌ Frontend React (Port 5173): " -NoNewline -ForegroundColor Red
    Write-Host "INACTIF" -ForegroundColor Red
    Write-Host "      Exécutez: cd frontend && npm run dev" -ForegroundColor Gray
    $errorsFound = $true
}

Write-Host ""

# 3. Vérifier la base de données PostgreSQL
Write-Host "3️⃣  Vérification de la base de données..." -ForegroundColor Yellow
Write-Host ""

try {
    # Vérifier si PostgreSQL est en cours d'exécution
    $pgService = Get-Service -Name "postgresql*" -ErrorAction SilentlyContinue
    if ($pgService -and $pgService.Status -eq "Running") {
        Write-Host "   ✅ PostgreSQL: " -NoNewline -ForegroundColor Green
        Write-Host "ACTIF" -ForegroundColor Green
        
        # Tenter de se connecter et vérifier les bases
        $env:PGPASSWORD = "SecureP@ssw0rd2023"
        
        # Vérifier base tarl_assessments
        $assessDb = psql -U postgres -d tarl_assessments -c "SELECT 1" -t 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "   ✅ Base 'tarl_assessments': " -NoNewline -ForegroundColor Green
            Write-Host "EXISTE" -ForegroundColor Green
            
            # Vérifier les tests
            $testCount = psql -U postgres -d tarl_assessments -c "SELECT COUNT(*) FROM placement_tests WHERE subject='maths' AND level='ce6';" -t 2>$null
            if ($testCount -and $testCount.Trim() -gt 0) {
                Write-Host "   ✅ Test CE6 Maths en BD: " -NoNewline -ForegroundColor Green
                Write-Host "PRÉSENT" -ForegroundColor Green
            } else {
                Write-Host "   ⚠️  Test CE6 Maths en BD: " -NoNewline -ForegroundColor Yellow
                Write-Host "ABSENT" -ForegroundColor Yellow
                Write-Host "      Exécutez: psql -U postgres -d tarl_assessments -f database/import_test_ce6_maths_complete.sql" -ForegroundColor Gray
            }
        } else {
            Write-Host "   ⚠️  Base 'tarl_assessments': " -NoNewline -ForegroundColor Yellow
            Write-Host "N'EXISTE PAS" -ForegroundColor Yellow
        }
        
        # Vérifier base tarl_users
        $usersDb = psql -U postgres -d tarl_users -c "SELECT 1" -t 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host "   ✅ Base 'tarl_users': " -NoNewline -ForegroundColor Green
            Write-Host "EXISTE" -ForegroundColor Green
            
            # Vérifier les équipes pédagogiques
            $teamCount = psql -U postgres -d tarl_users -c "SELECT COUNT(*) FROM level_teams;" -t 2>$null
            if ($teamCount -and $teamCount.Trim() -gt 0) {
                Write-Host "   ✅ Équipes pédagogiques: " -NoNewline -ForegroundColor Green
                Write-Host "CONFIGURÉES ($($teamCount.Trim()) équipes)" -ForegroundColor Green
            } else {
                Write-Host "   ⚠️  Équipes pédagogiques: " -NoNewline -ForegroundColor Yellow
                Write-Host "NON CONFIGURÉES" -ForegroundColor Yellow
                Write-Host "      Exécutez: psql -U postgres -d tarl_users -f initialiser_equipes_pedagogiques.sql" -ForegroundColor Gray
            }
        } else {
            Write-Host "   ⚠️  Base 'tarl_users': " -NoNewline -ForegroundColor Yellow
            Write-Host "N'EXISTE PAS" -ForegroundColor Yellow
        }
        
        Remove-Item Env:\PGPASSWORD
    } else {
        Write-Host "   ❌ PostgreSQL: " -NoNewline -ForegroundColor Red
        Write-Host "INACTIF" -ForegroundColor Red
        $errorsFound = $true
    }
} catch {
    Write-Host "   ⚠️  PostgreSQL: " -NoNewline -ForegroundColor Yellow
    Write-Host "IMPOSSIBLE DE VÉRIFIER" -ForegroundColor Yellow
    Write-Host "      Erreur: $($_.Exception.Message)" -ForegroundColor Gray
}

Write-Host ""

# 4. Vérifier les fichiers clés du projet
Write-Host "4️⃣  Vérification des fichiers clés..." -ForegroundColor Yellow
Write-Host ""

$files = @(
    "frontend/src/pages/StudentHomePage.jsx",
    "frontend/src/services/studentDashboardService.js",
    "frontend/src/services/teamService.js",
    "frontend/src/services/tarlTestService.js",
    "frontend/src/components/student/NextStepCard.jsx",
    "frontend/src/components/team/TeacherCard.jsx",
    "backend/assessment-service/src/main/java/com/tarl/assessmentservice/controller/AssessmentController.java",
    "backend/auth-service/src/main/java/com/tarl/authservice/controller/TeamController.java"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "   ✅ $file" -ForegroundColor Green
    } else {
        Write-Host "   ❌ $file" -ForegroundColor Red
        $errorsFound = $true
    }
}

Write-Host ""

# 5. Résumé
Write-Host "=================================" -ForegroundColor Cyan
Write-Host ""

if ($errorsFound) {
    Write-Host "⚠️  ATTENTION: Certains éléments ne sont pas actifs" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "📋 Actions recommandées:" -ForegroundColor Cyan
    Write-Host "   1. Démarrer les services manquants" -ForegroundColor White
    Write-Host "   2. Vérifier que PostgreSQL est en cours d'exécution" -ForegroundColor White
    Write-Host "   3. Importer les données de test si nécessaire" -ForegroundColor White
    Write-Host ""
    Write-Host "📚 Consultez VERIFICATION_FONCTIONNALITES_PAGE_ELEVE.md pour plus de détails" -ForegroundColor Cyan
} else {
    Write-Host "✅ TOUT EST OPÉRATIONNEL !" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎉 La page élève est prête à être testée !" -ForegroundColor Green
    Write-Host ""
    Write-Host "🔗 Accès:" -ForegroundColor Cyan
    Write-Host "   - Frontend: http://localhost:5173" -ForegroundColor White
    Write-Host "   - Page Élève: http://localhost:5173/student-home" -ForegroundColor White
    Write-Host "   - Login: http://localhost:5173/login" -ForegroundColor White
    Write-Host ""
    Write-Host "👤 Connexion test:" -ForegroundColor Cyan
    Write-Host "   - Format mot de passe: nomfamille2025! (ex: alami2025!)" -ForegroundColor White
}

Write-Host ""

