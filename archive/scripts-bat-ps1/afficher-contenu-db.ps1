# Script PowerShell pour afficher le contenu de la base de données tarl_assessments
# Date: 12 octobre 2025

# Configuration de l'encodage pour éviter les erreurs UTF-8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$env:PGCLIENTENCODING = 'UTF8'

$env:PGPASSWORD = 'SecureP@ssw0rd2023'
$host_db = 'localhost'
$port_db = '5433'
$user_db = 'postgres'
$db_name = 'tarl_assessments'

Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("=" * 78) -ForegroundColor Cyan
Write-Host "  📊 CONTENU DE LA BASE DE DONNÉES TARL_ASSESSMENTS" -ForegroundColor Yellow
Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("=" * 78) -ForegroundColor Cyan
Write-Host ""

# 1. Statistiques générales
Write-Host "📈 STATISTIQUES GÉNÉRALES" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query1 = @"
SELECT 'Tests de placement' as categorie, COUNT(*) as total FROM placement_tests
UNION ALL SELECT 'Objectifs pédagogiques', COUNT(*) FROM placement_test_objectives
UNION ALL SELECT 'Questions', COUNT(*) FROM placement_test_questions
UNION ALL SELECT 'Sessions complétées', COUNT(*) FROM placement_test_sessions
UNION ALL SELECT 'Résultats', COUNT(*) FROM placement_test_results
UNION ALL SELECT 'Niveaux validés', COUNT(*) FROM student_placement_levels
UNION ALL SELECT 'Tests diagnostiques', COUNT(*) FROM diagnostic_tests
UNION ALL SELECT 'Questions diagnostiques', COUNT(*) FROM diagnostic_questions
UNION ALL SELECT 'Enseignants', COUNT(*) FROM teachers
UNION ALL SELECT 'Tests H5P', COUNT(*) FROM teacher_h5p_tests
ORDER BY categorie;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query1
Write-Host ""

# 2. Tests de placement par matière
Write-Host "📚 TESTS DE PLACEMENT PAR MATIÈRE" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query2 = @"
SELECT 
    subject as "Matière",
    level as "Niveau",
    level_display_name as "Nom affiché",
    max_questions as "Questions",
    CASE WHEN is_active THEN '✅ Actif' ELSE '❌ Inactif' END as "Statut"
FROM placement_tests
ORDER BY subject, level;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query2
Write-Host ""

# 3. Performance par niveau
Write-Host "🎯 PERFORMANCE DES ÉTUDIANTS PAR NIVEAU" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query3 = @"
SELECT 
    pt.subject as "Matière",
    pt.level as "Niveau",
    COUNT(DISTINCT ptr.student_id) as "Étudiants",
    COUNT(ptr.id) as "Tests",
    ROUND(AVG(ptr.score_percentage), 2) as "Score moyen %",
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as "Réussis",
    SUM(CASE WHEN NOT ptr.passed THEN 1 ELSE 0 END) as "Échoués",
    ROUND(100.0 * SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) / COUNT(ptr.id), 2) as "Taux réussite %"
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query3
Write-Host ""

# 4. Objectifs par test
Write-Host "🎯 OBJECTIFS PAR TEST (Premiers tests)" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query4 = @"
SELECT 
    pt.subject as "Matière",
    pt.level as "Niveau",
    COUNT(pto.id) as "Nb objectifs",
    SUM(pto.questions_count) as "Questions prévues"
FROM placement_tests pt
LEFT JOIN placement_test_objectives pto ON pt.id = pto.test_id
GROUP BY pt.id, pt.subject, pt.level
ORDER BY pt.subject, pt.level
LIMIT 10;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query4
Write-Host ""

# 5. Distribution des niveaux validés
Write-Host "🎓 DISTRIBUTION DES NIVEAUX VALIDÉS" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query5 = @"
SELECT 
    subject as "Matière",
    level as "Niveau",
    COUNT(*) as "Nombre d'étudiants",
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM student_placement_levels), 2) as "Pourcentage %"
FROM student_placement_levels
WHERE is_current = true
GROUP BY subject, level
ORDER BY subject, level;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query5
Write-Host ""

# 6. Exemples de questions
Write-Host "❓ EXEMPLES DE QUESTIONS (5 premières)" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query6 = @"
SELECT 
    pt.subject as "Matière",
    pt.level as "Niveau",
    ptq.question_number as "N°",
    LEFT(ptq.question_text, 50) as "Question (extrait)",
    ptq.correct_answer as "Réponse"
FROM placement_test_questions ptq
JOIN placement_tests pt ON ptq.test_id = pt.id
ORDER BY ptq.test_id, ptq.question_number
LIMIT 5;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query6
Write-Host ""

# 7. Test diagnostique
Write-Host "🔍 TEST DIAGNOSTIQUE" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query7 = @"
SELECT 
    name as "Nom du test",
    target_level as "Niveau cible",
    total_questions as "Questions",
    duration_minutes as "Durée (min)",
    CASE WHEN is_active THEN '✅ Actif' ELSE '❌ Inactif' END as "Statut"
FROM diagnostic_tests;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query7
Write-Host ""

# 8. État des systèmes
Write-Host "⚙️ ÉTAT DES SYSTÈMES" -ForegroundColor Green
Write-Host "-" -NoNewline
Write-Host ("-" * 78)
Write-Host ""

$query8 = @"
SELECT 
    'Tests de placement' as "Système",
    COUNT(*) as "Enregistrements",
    CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END as "Statut"
FROM placement_tests
UNION ALL
SELECT 'Sessions', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM placement_test_sessions
UNION ALL
SELECT 'Résultats', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM placement_test_results
UNION ALL
SELECT 'Niveaux validés', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM student_placement_levels
UNION ALL
SELECT 'Tests H5P', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM teacher_h5p_tests
UNION ALL
SELECT 'Enseignants', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM teachers
UNION ALL
SELECT 'Groupes IA', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM ai_groups
UNION ALL
SELECT 'Recommandations IA', COUNT(*), CASE WHEN COUNT(*) > 0 THEN '✅ Actif' ELSE '❌ Vide' END FROM ai_recommendations
ORDER BY "Système";
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query8
Write-Host ""

# Résumé final
Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("=" * 78) -ForegroundColor Cyan
Write-Host "  ✅ ANALYSE TERMINÉE" -ForegroundColor Yellow
Write-Host "=" -NoNewline -ForegroundColor Cyan
Write-Host ("=" * 78) -ForegroundColor Cyan
Write-Host ""
Write-Host "📝 Pour un rapport détaillé, consultez: CONTENU_DB_TARL_ASSESSMENTS_COMPLET.md" -ForegroundColor Cyan
Write-Host ""

# Nettoyage
$env:PGPASSWORD = $null

