# Script PowerShell pour migrer les mots de passe vers le format nom2025!
# Plateforme TARL - Migration des Mots de Passe

Write-Host ""
Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  MIGRATION DES MOTS DE PASSE VERS nom2025!" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Paramètres de connexion PostgreSQL
$env:PGPASSWORD = "tarl2024"
$PGHOST = "localhost"
$PGPORT = "5432"
$PGUSER = "tarl_user"
$PGDATABASE = "tarl_users"

Write-Host "⚙️  Connexion à PostgreSQL..." -ForegroundColor Yellow
Write-Host ""

# Vérifier la connexion
try {
    $result = & psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -c "SELECT 1;" 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Erreur: Impossible de se connecter à PostgreSQL" -ForegroundColor Red
        Write-Host "   Vérifiez que PostgreSQL est démarré et que les credentials sont corrects." -ForegroundColor Yellow
        exit 1
    }
} catch {
    Write-Host "❌ Erreur de connexion: $_" -ForegroundColor Red
    exit 1
}

Write-Host "✓ Connexion réussie!" -ForegroundColor Green
Write-Host ""

# Exécuter le script de migration
Write-Host "🔄 Exécution de la migration..." -ForegroundColor Yellow
Write-Host ""

$scriptPath = Join-Path $PSScriptRoot "migrate-password-format.sql"

if (Test-Path $scriptPath) {
    & psql -h $PGHOST -p $PGPORT -U $PGUSER -d $PGDATABASE -f $scriptPath
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Migration terminée avec succès!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Les mots de passe suivent maintenant le format: nom2025!" -ForegroundColor Cyan
        Write-Host "Exemples:" -ForegroundColor White
        Write-Host "  - alami2025!" -ForegroundColor White
        Write-Host "  - bennani2025!" -ForegroundColor White
        Write-Host "  - elamrani2025!" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host "❌ Erreur lors de la migration" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "❌ Fichier SQL introuvable: $scriptPath" -ForegroundColor Red
    exit 1
}

# Nettoyer la variable d'environnement du mot de passe
Remove-Item Env:PGPASSWORD

Write-Host "Appuyez sur une touche pour continuer..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

