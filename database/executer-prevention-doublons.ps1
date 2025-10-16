# =====================================================
# Script PowerShell pour éviter les doublons d'élèves
# =====================================================

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "PRÉVENTION DES DOUBLONS D'ÉLÈVES" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Docker est en cours d'exécution
Write-Host "1. Vérification de Docker..." -ForegroundColor Yellow
$dockerRunning = docker ps 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Docker n'est pas en cours d'exécution." -ForegroundColor Red
    Write-Host "Veuillez démarrer Docker Desktop et réessayer." -ForegroundColor Red
    exit 1
}
Write-Host "✓ Docker est en cours d'exécution" -ForegroundColor Green
Write-Host ""

# Vérifier si le conteneur PostgreSQL est actif
Write-Host "2. Vérification du conteneur PostgreSQL..." -ForegroundColor Yellow
$postgresContainer = docker ps --filter "name=postgres" --format "{{.Names}}" 2>$null
if ([string]::IsNullOrEmpty($postgresContainer)) {
    Write-Host "✗ Le conteneur PostgreSQL n'est pas actif." -ForegroundColor Red
    Write-Host "Démarrage du conteneur PostgreSQL..." -ForegroundColor Yellow
    docker-compose up -d postgres
    Start-Sleep -Seconds 5
    $postgresContainer = docker ps --filter "name=postgres" --format "{{.Names}}" 2>$null
    if ([string]::IsNullOrEmpty($postgresContainer)) {
        Write-Host "✗ Impossible de démarrer le conteneur PostgreSQL." -ForegroundColor Red
        exit 1
    }
}
Write-Host "✓ Conteneur PostgreSQL actif: $postgresContainer" -ForegroundColor Green
Write-Host ""

# Demander confirmation à l'utilisateur
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "ATTENTION:" -ForegroundColor Yellow
Write-Host "Ce script va:" -ForegroundColor White
Write-Host "  1. Détecter les élèves en double" -ForegroundColor White
Write-Host "  2. Sauvegarder les doublons dans une table de backup" -ForegroundColor White
Write-Host "  3. Supprimer les doublons (en gardant le plus récent)" -ForegroundColor White
Write-Host "  4. Ajouter des contraintes pour empêcher les futures duplications" -ForegroundColor White
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$confirmation = Read-Host "Voulez-vous continuer? (O/N)"
if ($confirmation -ne 'O' -and $confirmation -ne 'o') {
    Write-Host "Opération annulée." -ForegroundColor Yellow
    exit 0
}
Write-Host ""

# Exécuter le script SQL
Write-Host "3. Exécution du script de prévention des doublons..." -ForegroundColor Yellow
Write-Host ""

$scriptPath = "database/prevent-duplicate-students.sql"
if (-not (Test-Path $scriptPath)) {
    Write-Host "✗ Fichier SQL introuvable: $scriptPath" -ForegroundColor Red
    exit 1
}

# Exécuter le script SQL via Docker
try {
    Get-Content $scriptPath | docker exec -i $postgresContainer psql -U postgres -d tarl_users 2>&1 | Out-Host
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "========================================" -ForegroundColor Green
        Write-Host "✓ OPÉRATION TERMINÉE AVEC SUCCÈS" -ForegroundColor Green
        Write-Host "========================================" -ForegroundColor Green
        Write-Host ""
        Write-Host "Les contraintes d'unicité ont été ajoutées." -ForegroundColor Green
        Write-Host "Les doublons ont été nettoyés et sauvegardés." -ForegroundColor Green
        Write-Host ""
        Write-Host "Pour voir les doublons sauvegardés, exécutez:" -ForegroundColor Cyan
        Write-Host "  docker exec -it $postgresContainer psql -U postgres -d tarl_users -c 'SELECT * FROM students_duplicates_backup;'" -ForegroundColor White
        Write-Host ""
    } else {
        Write-Host ""
        Write-Host "✗ Erreur lors de l'exécution du script SQL" -ForegroundColor Red
        exit 1
    }
} catch {
    Write-Host ""
    Write-Host "✗ Erreur: $_" -ForegroundColor Red
    exit 1
}

# Vérification finale
Write-Host "4. Vérification finale..." -ForegroundColor Yellow
Write-Host ""

$verifyQuery = "SELECT COUNT(DISTINCT user_id) as eleves_uniques, COUNT(*) as total_enregistrements FROM students;"
$result = docker exec -i $postgresContainer psql -U postgres -d tarl_users -t -c $verifyQuery 2>$null

Write-Host "Résultat de la vérification:" -ForegroundColor Cyan
Write-Host $result -ForegroundColor White
Write-Host ""

Write-Host "========================================" -ForegroundColor Green
Write-Host "PRÉVENTION DES DOUBLONS ACTIVÉE" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Les élèves ne peuvent plus être dupliqués dans la base de données." -ForegroundColor Green
Write-Host "Toute tentative de création d'un doublon sera automatiquement rejetée." -ForegroundColor Green
Write-Host ""

# Pause pour permettre à l'utilisateur de lire les résultats
Write-Host "Appuyez sur une touche pour continuer..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

