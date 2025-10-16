# =====================================================
# VÉRIFICATION DU FORMAT DES IDENTIFIANTS ENSEIGNANTS
# =====================================================

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   VÉRIFICATION FORMAT ENSEIGNANTS" -ForegroundColor Cyan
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
Write-Host "   EXÉCUTION DE LA VÉRIFICATION" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

# Exécuter le script SQL
$result = psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "verifier-format-enseignants.sql" 2>&1

# Afficher le résultat
Write-Host $result

# Vérifier si l'exécution a réussi
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host "✅ VÉRIFICATION TERMINÉE" -ForegroundColor Green
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Red
    Write-Host "❌ ERREUR LORS DE LA VÉRIFICATION" -ForegroundColor Red
    Write-Host "=========================================" -ForegroundColor Red
    Write-Host ""
    exit 1
}

# Nettoyer la variable d'environnement
Remove-Item Env:\PGPASSWORD

Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")


