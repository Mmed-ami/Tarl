# =====================================================
# SCRIPT POUR AFFICHER LES ÉLÈVES CE6
# =====================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AFFICHAGE DES ÉLÈVES CE6" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration de la base de données
$DB_HOST = "localhost"
$DB_PORT = "5433"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

# Variable d'environnement pour le mot de passe PostgreSQL
$env:PGPASSWORD = $DB_PASSWORD

Write-Host "📊 Connexion à la base de données..." -ForegroundColor Yellow
Write-Host "   Base de données: $DB_NAME" -ForegroundColor Gray
Write-Host ""

# Vérifier si PostgreSQL est accessible
$testConnection = & psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -c "SELECT 1" 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ ERREUR: Impossible de se connecter à PostgreSQL" -ForegroundColor Red
    Write-Host "   Assurez-vous que PostgreSQL est démarré et accessible." -ForegroundColor Red
    exit 1
}

Write-Host "✅ Connexion réussie!" -ForegroundColor Green
Write-Host ""

# Exécuter la requête SQL
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  LISTE DES ÉLÈVES CE6" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

& psql -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME -f "database/afficher-eleves-ce6.sql"

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "✅ Affichage terminé avec succès!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Red
    Write-Host "❌ Erreur lors de l'exécution" -ForegroundColor Red
    Write-Host "========================================" -ForegroundColor Red
}

# Nettoyer la variable d'environnement
Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue

