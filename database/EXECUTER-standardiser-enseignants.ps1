# =====================================================
# SCRIPT D'EXÉCUTION - STANDARDISATION DES EMAILS ENSEIGNANTS
# =====================================================

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   STANDARDISATION DES EMAILS ENSEIGNANTS" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration de la base de données
$DB_HOST = "localhost"
$DB_PORT = "5432"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"

Write-Host "Configuration:" -ForegroundColor Yellow
Write-Host "  - Hôte: $DB_HOST" -ForegroundColor White
Write-Host "  - Port: $DB_PORT" -ForegroundColor White
Write-Host "  - Base de données: $DB_NAME" -ForegroundColor White
Write-Host "  - Utilisateur: $DB_USER" -ForegroundColor White
Write-Host ""

# Demander le mot de passe
$env:PGPASSWORD = Read-Host "Entrez le mot de passe PostgreSQL" -AsSecureString | ConvertFrom-SecureString -AsPlainText

Write-Host ""
Write-Host "=========================================" -ForegroundColor Green
Write-Host "   EXÉCUTION DU SCRIPT" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

# Exécuter le script SQL
$result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "standardiser-emails-enseignants.sql" 2>&1

# Afficher le résultat
Write-Host $result

# Vérifier si l'exécution a réussi
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host "✅ STANDARDISATION RÉUSSIE!" -ForegroundColor Green
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "Tous les enseignants ont maintenant:" -ForegroundColor Cyan
    Write-Host "  - Email: nom.prenom-enseignant@tarl.ma" -ForegroundColor White
    Write-Host "  - Mot de passe: nom2025!" -ForegroundColor White
    Write-Host ""
    Write-Host "Exemples:" -ForegroundColor Yellow
    Write-Host "  - dib.jalila-enseignant@tarl.ma / dib2025!" -ForegroundColor White
    Write-Host "  - bougar.salima-enseignant@tarl.ma / bougar2025!" -ForegroundColor White
    Write-Host "  - errachidi.hassan-enseignant@tarl.ma / errachidi2025!" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Red
    Write-Host "❌ ERREUR LORS DE LA STANDARDISATION" -ForegroundColor Red
    Write-Host "=========================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Détails de l'erreur ci-dessus." -ForegroundColor Yellow
    exit 1
}

# Nettoyer la variable d'environnement
Remove-Item Env:\PGPASSWORD

Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")


