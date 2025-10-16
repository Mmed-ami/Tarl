# Script PowerShell pour mettre à jour les emails des élèves

Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  MISE À JOUR DES EMAILS DES ÉLÈVES" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Configuration PostgreSQL
$env:PGHOST = "localhost"
$env:PGPORT = "5432"
$env:PGUSER = "tarl_user"
$env:PGPASSWORD = "tarl_password"
$env:PGDATABASE = "tarl_users"

Write-Host "[1/3] Connexion à la base de données..." -ForegroundColor Yellow
Write-Host ""

# Vérifier la connexion
$testConnection = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -c "SELECT 1;" 2>&1

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ ERREUR: Impossible de se connecter à PostgreSQL" -ForegroundColor Red
    Write-Host ""
    Write-Host "Vérifiez que PostgreSQL est démarré et que les credentials sont corrects" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Appuyez sur une touche pour quitter..." -ForegroundColor Gray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

Write-Host "✓ Connexion réussie" -ForegroundColor Green
Write-Host ""

Write-Host "[2/3] Vérification du nombre d'élèves..." -ForegroundColor Yellow
$studentCount = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT COUNT(*) FROM students;" 2>&1

if ($studentCount -match "(\d+)") {
    $count = [int]$Matches[1]
    Write-Host "   Élèves trouvés: $count" -ForegroundColor Cyan
    Write-Host ""
    
    if ($count -eq 0) {
        Write-Host "⚠️  Aucun élève trouvé dans la base de données" -ForegroundColor Yellow
        Write-Host "   Créez d'abord des élèves avec le script create-600-students.ps1" -ForegroundColor White
        Write-Host ""
        Write-Host "Appuyez sur une touche pour quitter..." -ForegroundColor Gray
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 0
    }
} else {
    Write-Host "❌ Impossible de compter les élèves" -ForegroundColor Red
    exit 1
}

Write-Host "[3/3] Mise à jour des emails au format nom-prenom.student@tarl.ma..." -ForegroundColor Yellow
Write-Host ""

# Chemin du script SQL
$scriptPath = Join-Path $PSScriptRoot "update-emails-format.sql"

if (-not (Test-Path $scriptPath)) {
    Write-Host "❌ ERREUR: Le fichier update-emails-format.sql est introuvable!" -ForegroundColor Red
    Write-Host "Chemin attendu: $scriptPath" -ForegroundColor Gray
    Write-Host ""
    Write-Host "Appuyez sur une touche pour quitter..." -ForegroundColor Gray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

# Exécuter le script SQL
try {
    $output = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -f $scriptPath 2>&1
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "═══════════════════════════════════════════════" -ForegroundColor Green
        Write-Host "  ✅ SUCCÈS!" -ForegroundColor Green
        Write-Host "═══════════════════════════════════════════════" -ForegroundColor Green
        Write-Host ""
        Write-Host "Tous les emails des élèves ont été mis à jour!" -ForegroundColor White
        Write-Host ""
        Write-Host "Format utilisé: " -ForegroundColor Cyan -NoNewline
        Write-Host "nom-prenom.studentID@tarl.ma" -ForegroundColor White
        Write-Host ""
        
        # Afficher quelques exemples
        Write-Host "Exemples d'emails générés:" -ForegroundColor Yellow
        Write-Host ""
        
        $examples = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT s.first_name || ' ' || s.last_name || ' → ' || u.email FROM students s JOIN users u ON s.user_id = u.id WHERE u.role = 'STUDENT' ORDER BY s.id LIMIT 5;"
        
        Write-Host $examples -ForegroundColor Cyan
        Write-Host ""
        
        Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
        Write-Host "  PROCHAINES ÉTAPES" -ForegroundColor Cyan
        Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "1. Accédez à: http://localhost:3001/admin/classes" -ForegroundColor White
        Write-Host "2. Cliquez sur 'Répartir les élèves'" -ForegroundColor White
        Write-Host "3. Les élèves avec leurs nouveaux emails seront affichés" -ForegroundColor White
        Write-Host ""
        
    } else {
        Write-Host ""
        Write-Host "═══════════════════════════════════════════════" -ForegroundColor Red
        Write-Host "  ❌ ERREUR" -ForegroundColor Red
        Write-Host "═══════════════════════════════════════════════" -ForegroundColor Red
        Write-Host ""
        Write-Host "Une erreur s'est produite lors de la mise à jour" -ForegroundColor White
        Write-Host ""
        Write-Host "Détails:" -ForegroundColor Yellow
        Write-Host $output -ForegroundColor Red
    }
    
} catch {
    Write-Host ""
    Write-Host "❌ Exception: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

