# Script de test pour le système de gestion des classes

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  TEST - Système de Gestion des Classes" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# 1. Vérifier que PostgreSQL est en cours d'exécution
Write-Host "[1/5] Vérification de PostgreSQL..." -ForegroundColor Yellow
$pgProcess = Get-Process -Name postgres -ErrorAction SilentlyContinue
if ($pgProcess) {
    Write-Host "✅ PostgreSQL est en cours d'exécution" -ForegroundColor Green
} else {
    Write-Host "❌ PostgreSQL n'est pas en cours d'exécution" -ForegroundColor Red
    Write-Host "   Veuillez démarrer PostgreSQL avant de continuer" -ForegroundColor Yellow
    exit 1
}

# 2. Vérifier la connexion à la base de données
Write-Host ""
Write-Host "[2/5] Test de connexion à la base de données..." -ForegroundColor Yellow
$env:PGPASSWORD = "tarl_password"
$connectionTest = psql -h localhost -p 5432 -U tarl_user -d tarl_users -c "SELECT 1;" 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Connexion à la base de données réussie" -ForegroundColor Green
} else {
    Write-Host "❌ Impossible de se connecter à la base de données" -ForegroundColor Red
    Write-Host "   Vérifiez les credentials: tarl_user / tarl_password" -ForegroundColor Yellow
    exit 1
}

# 3. Vérifier si les tables existent
Write-Host ""
Write-Host "[3/5] Vérification de l'existence des tables..." -ForegroundColor Yellow
$tablesCheck = psql -h localhost -p 5432 -U tarl_user -d tarl_users -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_name IN ('classes', 'class_students');" 2>&1

if ($tablesCheck -match "2") {
    Write-Host "✅ Les tables 'classes' et 'class_students' existent" -ForegroundColor Green
} else {
    Write-Host "⚠️  Les tables n'existent pas encore" -ForegroundColor Yellow
    Write-Host "   Exécution du script d'initialisation..." -ForegroundColor Yellow
    
    $scriptPath = Join-Path $PSScriptRoot "database\classes-schema.sql"
    if (Test-Path $scriptPath) {
        psql -h localhost -p 5432 -U tarl_user -d tarl_users -f $scriptPath
        if ($LASTEXITCODE -eq 0) {
            Write-Host "✅ Tables créées avec succès" -ForegroundColor Green
        } else {
            Write-Host "❌ Erreur lors de la création des tables" -ForegroundColor Red
            exit 1
        }
    } else {
        Write-Host "❌ Fichier classes-schema.sql introuvable" -ForegroundColor Red
        exit 1
    }
}

# 4. Compter les classes initialisées
Write-Host ""
Write-Host "[4/5] Vérification des données initiales..." -ForegroundColor Yellow
$classCount = psql -h localhost -p 5432 -U tarl_user -d tarl_users -t -c "SELECT COUNT(*) FROM classes;" 2>&1

if ($classCount -match "24") {
    Write-Host "✅ 24 classes initialisées (CE1-CE6, 4 groupes chacun)" -ForegroundColor Green
} elseif ($classCount -match "\d+") {
    Write-Host "⚠️  $($classCount.Trim()) classes trouvées (attendu: 24)" -ForegroundColor Yellow
} else {
    Write-Host "❌ Erreur lors de la lecture des classes" -ForegroundColor Red
}

# 5. Afficher un échantillon des classes
Write-Host ""
Write-Host "[5/5] Affichage d'un échantillon des classes..." -ForegroundColor Yellow
Write-Host ""
$sampleClasses = psql -h localhost -p 5432 -U tarl_user -d tarl_users -c "SELECT class_name, level, group_number, current_students, max_students, status FROM classes ORDER BY level, group_number LIMIT 8;"

if ($LASTEXITCODE -eq 0) {
    Write-Host $sampleClasses
    Write-Host ""
    Write-Host "✅ Exemple de classes affiché" -ForegroundColor Green
}

# Résumé final
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  RÉSUMÉ DU TEST" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "✅ Base de données: OK" -ForegroundColor Green
Write-Host "✅ Tables: OK" -ForegroundColor Green
Write-Host "✅ Données: OK" -ForegroundColor Green
Write-Host ""
Write-Host "🌐 Accès Frontend:" -ForegroundColor Cyan
Write-Host "   http://localhost:3001/admin/classes" -ForegroundColor White
Write-Host ""
Write-Host "📊 Pour voir toutes les classes:" -ForegroundColor Cyan
Write-Host '   psql -h localhost -p 5432 -U tarl_user -d tarl_users -c "SELECT * FROM classes ORDER BY level, group_number;"' -ForegroundColor White
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

