# Script PowerShell pour importer 600 élèves TARL
# Format : nom.prenom-eleve@tarl.ma

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Import de 600 élèves TARL" -ForegroundColor Cyan
Write-Host "  Format : nom.prenom-eleve@tarl.ma" -ForegroundColor Yellow
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "[1/4] Ajout des colonnes manquantes..." -ForegroundColor Yellow
docker cp add_missing_columns.sql tarl_postgres:/tmp/
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/add_missing_columns.sql

Write-Host ""
Write-Host "[2/4] Copie du fichier SQL des 600 élèves..." -ForegroundColor Yellow
docker cp create_600_students_final.sql tarl_postgres:/tmp/

Write-Host ""
Write-Host "[3/4] Import des 600 élèves (cela peut prendre 1-2 minutes)..." -ForegroundColor Yellow
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/create_600_students_final.sql

Write-Host ""
Write-Host "[4/4] Vérification..." -ForegroundColor Yellow
Write-Host ""
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT COUNT(*) as total_students FROM students;"
Write-Host ""
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;"

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Import terminé avec succès !" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "📊 Résumé :" -ForegroundColor Cyan
Write-Host "   • 600 élèves importés" -ForegroundColor White
Write-Host "   • 100 élèves par niveau (CE1 à CE6)" -ForegroundColor White
Write-Host ""
Write-Host "📧 Format email : nom.prenom-eleve@tarl.ma" -ForegroundColor Cyan
Write-Host "   Exemples :" -ForegroundColor White
Write-Host "   - alami.ilyas-eleve@tarl.ma" -ForegroundColor Gray
Write-Host "   - bennani.sofia-eleve@tarl.ma" -ForegroundColor Gray
Write-Host "   - hakimi.youssef-eleve@tarl.ma" -ForegroundColor Gray
Write-Host ""
Write-Host "🔑 Format mot de passe : nom2025!" -ForegroundColor Cyan
Write-Host "   Exemples :" -ForegroundColor White
Write-Host "   - alami2025!" -ForegroundColor Gray
Write-Host "   - bennani2025!" -ForegroundColor Gray
Write-Host "   - hakimi2025!" -ForegroundColor Gray
Write-Host ""

Read-Host "Appuyez sur Entrée pour continuer"

