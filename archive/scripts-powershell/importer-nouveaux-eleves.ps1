# Script PowerShell pour remplacer les 600 élèves

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Remplacement des 600 élèves" -ForegroundColor Cyan
Write-Host "  École: FAKIH ABDESSALAM EZZAHRAOUI" -ForegroundColor Yellow
Write-Host "  Ville: Salé" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "⚠️  ATTENTION: Cette opération va :" -ForegroundColor Red
Write-Host "   1. Supprimer TOUS les élèves actuels" -ForegroundColor Red
Write-Host "   2. Créer 600 nouveaux élèves" -ForegroundColor Red
Write-Host ""
Read-Host "Appuyez sur Entrée pour continuer ou Ctrl+C pour annuler"

Write-Host ""
Write-Host "[1/2] Copie du fichier SQL..." -ForegroundColor Yellow
docker cp remplacer_600_eleves.sql tarl_postgres:/tmp/

Write-Host ""
Write-Host "[2/2] Remplacement des élèves en cours..." -ForegroundColor Yellow
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/remplacer_600_eleves.sql

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Remplacement terminé avec succès !" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "📊 Nouveaux élèves créés :" -ForegroundColor Cyan
Write-Host "   • 600 élèves (100 par niveau CE1-CE6)" -ForegroundColor White
Write-Host "   • École: FAKIH ABDESSALAM EZZAHRAOUI" -ForegroundColor White
Write-Host "   • Ville: Salé" -ForegroundColor White
Write-Host ""
Write-Host "📧 Format email: nom.prenom-eleve@tarl.ma" -ForegroundColor Cyan
Write-Host "🔑 Format mot de passe: nom2025!" -ForegroundColor Cyan
Write-Host ""
Write-Host "Exemples de connexion :" -ForegroundColor Yellow
Write-Host "   Email: elfassi.youssef-eleve@tarl.ma" -ForegroundColor Gray
Write-Host "   Mot de passe: elfassi2025!" -ForegroundColor Gray
Write-Host ""
Write-Host "   Email: bennani.imane-eleve@tarl.ma" -ForegroundColor Gray
Write-Host "   Mot de passe: bennani2025!" -ForegroundColor Gray
Write-Host ""

Read-Host "Appuyez sur Entrée pour continuer"

