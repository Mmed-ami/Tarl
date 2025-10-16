# =====================================================
# SCRIPT D EXECUTION - CREATION DES 3 ENSEIGNANTS CE6
# =====================================================

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "CREATION DES 3 ENSEIGNANTS POUR CE6" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

# Verifier si Docker est en cours d execution
Write-Host "Verification de Docker..." -ForegroundColor Yellow
$dockerRunning = docker ps 2>$null
if (-not $dockerRunning) {
    Write-Host "Docker n est pas en cours d execution!" -ForegroundColor Red
    Write-Host "Veuillez demarrer Docker Desktop et reessayer." -ForegroundColor Yellow
    exit 1
}
Write-Host "Docker est en cours d execution" -ForegroundColor Green
Write-Host ""

# Verifier si le conteneur PostgreSQL est actif
Write-Host "Verification du conteneur PostgreSQL..." -ForegroundColor Yellow
$postgresContainer = docker ps --filter "name=postgres" --format "{{.Names}}" 2>$null
if (-not $postgresContainer) {
    Write-Host "Le conteneur PostgreSQL n est pas demarre!" -ForegroundColor Red
    Write-Host "Veuillez demarrer les services avec docker-compose up -d" -ForegroundColor Yellow
    exit 1
}
Write-Host "Conteneur PostgreSQL actif: $postgresContainer" -ForegroundColor Green
Write-Host ""

# Chemin du fichier SQL
$sqlFile = Join-Path $PSScriptRoot "create-3-teachers-ce6.sql"

if (-not (Test-Path $sqlFile)) {
    Write-Host "Fichier SQL introuvable: $sqlFile" -ForegroundColor Red
    exit 1
}

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "ENSEIGNANTS A CREER:" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "1. Jalila Dib (Francais)" -ForegroundColor White
Write-Host "   Email: dib.jalila-enseignant@tarl.ma" -ForegroundColor Gray
Write-Host "   Password: dib2025!" -ForegroundColor Gray
Write-Host "   Nee le 24/10/1979 a Ouazzan" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Salima Bougar (Mathematiques)" -ForegroundColor White
Write-Host "   Email: bougar.salima-enseignant@tarl.ma" -ForegroundColor Gray
Write-Host "   Password: bougar2025!" -ForegroundColor Gray
Write-Host "   Nee le 06/05/1990 a Fes" -ForegroundColor Gray
Write-Host ""
Write-Host "3. Hassan Errachidi (Arabe)" -ForegroundColor White
Write-Host "   Email: errachidi.hassan-enseignant@tarl.ma" -ForegroundColor Gray
Write-Host "   Password: errachidi2025!" -ForegroundColor Gray
Write-Host "   Ne le 31/12/1965" -ForegroundColor Gray
Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Execution du script SQL..." -ForegroundColor Yellow
Write-Host ""

# Copier le fichier SQL dans le conteneur
docker cp $sqlFile tarl_postgres:/tmp/create-3-teachers-ce6.sql | Out-Null

# Executer le fichier SQL via Docker
$result = docker exec -i tarl_postgres psql -U postgres -f /tmp/create-3-teachers-ce6.sql 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host "ENSEIGNANTS CREES AVEC SUCCES!" -ForegroundColor Green
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "INFORMATIONS DE CONNEXION:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Jalila Dib (Professeur de Francais):" -ForegroundColor White
    Write-Host "   Email: dib.jalila-enseignant@tarl.ma" -ForegroundColor Yellow
    Write-Host "   Mot de passe: dib2025!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Salima Bougar (Professeur de Mathematiques):" -ForegroundColor White
    Write-Host "   Email: bougar.salima-enseignant@tarl.ma" -ForegroundColor Yellow
    Write-Host "   Mot de passe: bougar2025!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Hassan Errachidi (Professeur d Arabe):" -ForegroundColor White
    Write-Host "   Email: errachidi.hassan-enseignant@tarl.ma" -ForegroundColor Yellow
    Write-Host "   Mot de passe: errachidi2025!" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Green
    Write-Host "Les 3 enseignants peuvent maintenant se connecter!" -ForegroundColor Green
    Write-Host "=========================================" -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "=========================================" -ForegroundColor Red
    Write-Host "ERREUR LORS DE LA CREATION" -ForegroundColor Red
    Write-Host "=========================================" -ForegroundColor Red
    Write-Host $result -ForegroundColor Red
    Write-Host ""
    Write-Host "Details de l erreur ci-dessus." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "Appuyez sur une touche pour continuer..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
