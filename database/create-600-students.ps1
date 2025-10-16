# Script PowerShell pour créer 600 élèves dans la base de données PostgreSQL

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  CRÉATION DE 600 ÉLÈVES - TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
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
    Write-Host "Vérifiez que:" -ForegroundColor Yellow
    Write-Host "  - PostgreSQL est démarré" -ForegroundColor White
    Write-Host "  - Les credentials sont corrects" -ForegroundColor White
    Write-Host "  - La base de données tarl_users existe" -ForegroundColor White
    Write-Host ""
    Write-Host "Appuyez sur une touche pour quitter..." -ForegroundColor Gray
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
}

Write-Host "✓ Connexion réussie" -ForegroundColor Green
Write-Host ""

Write-Host "[2/3] Création de 600 élèves en cours..." -ForegroundColor Yellow
Write-Host "⏳ Cela peut prendre 30-60 secondes..." -ForegroundColor Gray
Write-Host ""

# Chemin du script SQL
$scriptPath = Join-Path $PSScriptRoot "create-600-students.sql"

if (-not (Test-Path $scriptPath)) {
    Write-Host "❌ ERREUR: Le fichier create-600-students.sql est introuvable!" -ForegroundColor Red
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
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "  ✅ SUCCÈS!" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "600 élèves ont été créés avec succès!" -ForegroundColor White
        Write-Host ""
        
        # Afficher les statistiques
        Write-Host "[3/3] Statistiques:" -ForegroundColor Yellow
        Write-Host ""
        
        $stats = psql -h $env:PGHOST -p $env:PGPORT -U $env:PGUSER -d $env:PGDATABASE -t -c "SELECT class_level, COUNT(*) FROM students GROUP BY class_level ORDER BY class_level;"
        
        Write-Host $stats -ForegroundColor Cyan
        Write-Host ""
        
        Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
        Write-Host "  PROCHAINES ÉTAPES" -ForegroundColor Cyan
        Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "1. Ouvrir: http://localhost:3001/admin/classes" -ForegroundColor White
        Write-Host "2. Cliquer sur le bouton vert 'Répartir les élèves'" -ForegroundColor White
        Write-Host "3. Confirmer la répartition" -ForegroundColor White
        Write-Host "4. Vérifier les élèves dans chaque classe" -ForegroundColor White
        Write-Host ""
        Write-Host "════════════════════════════════════════" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "💡 Astuce: Les élèves seront automatiquement" -ForegroundColor Gray
        Write-Host "   répartis en 24 groupes (4 par niveau)" -ForegroundColor Gray
        Write-Host "   100 élèves par niveau = ~25 élèves/groupe" -ForegroundColor Gray
        
    } else {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Red
        Write-Host "  ❌ ERREUR" -ForegroundColor Red
        Write-Host "========================================" -ForegroundColor Red
        Write-Host ""
        Write-Host "Une erreur s'est produite lors de la création" -ForegroundColor White
        Write-Host ""
        Write-Host "Détails de l'erreur:" -ForegroundColor Yellow
        Write-Host $output -ForegroundColor Red
    }
    
} catch {
    Write-Host ""
    Write-Host "❌ Exception: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

