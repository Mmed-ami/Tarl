# =====================================================
# BACKUP DE L'ÉTAT ACTUEL CE6
# Crée un fichier SQL de sauvegarde complet
# =====================================================

$DB_HOST = "localhost"
$DB_PORT = "5433"
$DB_NAME = "tarl_users"
$DB_USER = "postgres"
$DB_PASSWORD = "SecureP@ssw0rd2023"

$BACKUP_FILE = "BACKUP_CE6_$(Get-Date -Format 'yyyy-MM-dd_HHmmss').sql"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "   BACKUP ÉTAT CE6" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "📦 Création du backup..." -ForegroundColor Yellow
Write-Host "   Fichier: $BACKUP_FILE" -ForegroundColor Gray
Write-Host ""

$env:PGPASSWORD = $DB_PASSWORD

# Backup des tables concernées
& pg_dump -h $DB_HOST -p $DB_PORT -U $DB_USER -d $DB_NAME `
    -t classes -t class_students -t students `
    --data-only `
    --column-inserts `
    --file=$BACKUP_FILE

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Backup créé avec succès !" -ForegroundColor Green
    Write-Host ""
    Write-Host "Fichier: $BACKUP_FILE" -ForegroundColor White
    Write-Host "Taille: $((Get-Item $BACKUP_FILE).Length / 1KB) KB" -ForegroundColor Gray
} else {
    Write-Host "❌ Erreur lors de la création du backup" -ForegroundColor Red
}

Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan

