# Script complet pour diversifier les noms ET mettre à jour les mots de passe
Write-Host "=== Diversification Complète des Noms d'Étudiants ===" -ForegroundColor Cyan
Write-Host ""

# Configuration
$dbHost = "localhost"
$dbPort = "5433"
$dbName = "tarl_users"
$dbUser = "postgres"
$env:PGPASSWORD = "SecureP@ssw0rd2023"

Write-Host "ÉTAPE 1: Analyse de l'état actuel" -ForegroundColor Yellow
Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Yellow
Write-Host ""

# Vérifier l'état actuel
.\verifier-noms-duplications.ps1

Write-Host ""
Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "Ce script va:" -ForegroundColor White
Write-Host "  1. Diversifier les noms de famille (max 2 occurrences par nom)" -ForegroundColor White
Write-Host "  2. Mettre à jour les mots de passe selon le format: nom2025!" -ForegroundColor White
Write-Host ""
$response = Read-Host "Voulez-vous continuer? (O/N)"

if ($response -eq "O" -or $response -eq "o") {
    Write-Host ""
    Write-Host "ÉTAPE 2: Diversification des noms" -ForegroundColor Yellow
    Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Yellow
    Write-Host ""
    
    # Exécuter le script de diversification
    $result = Get-Content "diversifier-noms-etudiants.sql" | & psql -h $dbHost -p $dbPort -U $dbUser -d $dbName
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host $result -ForegroundColor Green
        Write-Host ""
        Write-Host "✓ Diversification des noms terminée" -ForegroundColor Green
        Write-Host ""
        
        Write-Host "ÉTAPE 3: Mise à jour des mots de passe" -ForegroundColor Yellow
        Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Yellow
        Write-Host ""
        
        # Mettre à jour les mots de passe
        $pwdResult = Get-Content "mettre-a-jour-mots-de-passe.sql" | & psql -h $dbHost -p $dbPort -U $dbUser -d $dbName
        
        if ($LASTEXITCODE -eq 0) {
            Write-Host $pwdResult -ForegroundColor Green
            Write-Host ""
            Write-Host "✓ Mots de passe mis à jour" -ForegroundColor Green
            Write-Host ""
            
            Write-Host "ÉTAPE 4: Vérification finale" -ForegroundColor Yellow
            Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Yellow
            Write-Host ""
            
            # Vérifier à nouveau
            .\verifier-noms-duplications.ps1
            
            Write-Host ""
            Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Green
            Write-Host "      DIVERSIFICATION COMPLÈTE RÉUSSIE! ✓" -ForegroundColor Green
            Write-Host "═══════════════════════════════════════════════════" -ForegroundColor Green
            Write-Host ""
            Write-Host "Résumé:" -ForegroundColor Cyan
            Write-Host "  ✓ Chaque nom apparaît maintenant au maximum 2 fois" -ForegroundColor White
            Write-Host "  ✓ Mots de passe mis à jour au format: nom2025!" -ForegroundColor White
            Write-Host "  ✓ Base de données diversifiée et cohérente" -ForegroundColor White
            Write-Host ""
            Write-Host "Exemples de connexion:" -ForegroundColor Cyan
            Write-Host "  - Email: fatima.alami.1@tarl.ma" -ForegroundColor White
            Write-Host "    Mot de passe: alami2025!" -ForegroundColor White
            Write-Host ""
            Write-Host "  - Email: ahmed.guessous.150@tarl.ma" -ForegroundColor White
            Write-Host "    Mot de passe: guessous2025!" -ForegroundColor White
            Write-Host ""
        } else {
            Write-Host "✗ Erreur lors de la mise à jour des mots de passe" -ForegroundColor Red
        }
    } else {
        Write-Host "✗ Erreur lors de la diversification des noms" -ForegroundColor Red
    }
} else {
    Write-Host "Opération annulée." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Script terminé." -ForegroundColor Cyan
Write-Host ""
pause

