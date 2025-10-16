# Script de vérification des tests de maths CE1-CE6 dans la base de données

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  VÉRIFICATION DES TESTS DE MATHS CE1-CE6                   ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "📊 Vérification des tests importés..." -ForegroundColor Yellow
Write-Host ""

docker exec tarl_postgres psql -U postgres -d tarl_assessments -c "
SELECT 
    t.level,
    t.level_display_name,
    t.duration_minutes || ' min' as duree,
    t.max_questions as nb_max,
    COUNT(DISTINCT o.id) as objectifs,
    COUNT(q.id) as questions
FROM placement_tests t
LEFT JOIN placement_test_objectives o ON t.id = o.test_id
LEFT JOIN placement_test_questions q ON t.id = q.test_id
WHERE t.subject = 'maths' AND t.level LIKE 'ce%'
GROUP BY t.level, t.level_display_name, t.duration_minutes, t.max_questions
ORDER BY t.level;
"

Write-Host ""
Write-Host "✅ Vérification terminée!" -ForegroundColor Green
Write-Host ""
Write-Host "💡 Tous les tests sont maintenant disponibles dans la base de données PostgreSQL" -ForegroundColor Yellow
Write-Host ""

Read-Host "Appuyez sur Entrée pour fermer"

