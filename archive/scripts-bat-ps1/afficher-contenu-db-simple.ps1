# Script PowerShell simple pour afficher le contenu de la base de donnees tarl_assessments
# Date: 12 octobre 2025

$env:PGPASSWORD = 'SecureP@ssw0rd2023'
$env:PGCLIENTENCODING = 'UTF8'
$host_db = 'localhost'
$port_db = '5433'
$user_db = 'postgres'
$db_name = 'tarl_assessments'

Write-Host "`n=========================================================================="
Write-Host "  CONTENU DE LA BASE DE DONNEES TARL_ASSESSMENTS" -ForegroundColor Yellow
Write-Host "==========================================================================`n"

# 1. Statistiques generales
Write-Host "STATISTIQUES GENERALES" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query1 = @"
SELECT 'Tests de placement' as categorie, COUNT(*) as total FROM placement_tests
UNION ALL SELECT 'Objectifs pedagogiques', COUNT(*) FROM placement_test_objectives
UNION ALL SELECT 'Questions', COUNT(*) FROM placement_test_questions
UNION ALL SELECT 'Sessions completees', COUNT(*) FROM placement_test_sessions
UNION ALL SELECT 'Resultats', COUNT(*) FROM placement_test_results
UNION ALL SELECT 'Niveaux valides', COUNT(*) FROM student_placement_levels
UNION ALL SELECT 'Tests diagnostiques', COUNT(*) FROM diagnostic_tests
UNION ALL SELECT 'Questions diagnostiques', COUNT(*) FROM diagnostic_questions
UNION ALL SELECT 'Enseignants', COUNT(*) FROM teachers
UNION ALL SELECT 'Tests H5P', COUNT(*) FROM teacher_h5p_tests
ORDER BY categorie;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query1
Write-Host ""

# 2. Tests de placement par matiere
Write-Host "TESTS DE PLACEMENT PAR MATIERE" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query2 = @"
SELECT 
    subject,
    level,
    max_questions,
    passing_threshold,
    CASE WHEN is_active THEN 'Actif' ELSE 'Inactif' END as statut
FROM placement_tests
ORDER BY subject, level;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query2
Write-Host ""

# 3. Performance par niveau
Write-Host "PERFORMANCE DES ETUDIANTS PAR NIVEAU" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query3 = @"
SELECT 
    pt.subject,
    pt.level,
    COUNT(DISTINCT ptr.student_id) as nb_etudiants,
    COUNT(ptr.id) as nb_tests,
    CAST(AVG(ptr.score_percentage) AS NUMERIC(5,2)) as score_moyen,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as nb_reussis,
    SUM(CASE WHEN NOT ptr.passed THEN 1 ELSE 0 END) as nb_echecs
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query3
Write-Host ""

# 4. Objectifs par test
Write-Host "OBJECTIFS PAR TEST (10 premiers)" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query4 = @"
SELECT 
    pt.subject,
    pt.level,
    COUNT(pto.id) as nb_objectifs,
    SUM(pto.questions_count) as questions_prevues
FROM placement_tests pt
LEFT JOIN placement_test_objectives pto ON pt.id = pto.test_id
GROUP BY pt.id, pt.subject, pt.level
ORDER BY pt.subject, pt.level
LIMIT 10;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query4
Write-Host ""

# 5. Distribution des niveaux valides
Write-Host "DISTRIBUTION DES NIVEAUX VALIDES" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query5 = @"
SELECT 
    subject,
    level,
    COUNT(*) as nb_etudiants
FROM student_placement_levels
WHERE is_current = true
GROUP BY subject, level
ORDER BY subject, level;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query5
Write-Host ""

# 6. Exemples de questions
Write-Host "EXEMPLES DE QUESTIONS (10 premieres)" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query6 = @"
SELECT 
    pt.subject,
    pt.level,
    ptq.question_number,
    LEFT(ptq.question_text, 40) as question,
    ptq.correct_answer
FROM placement_test_questions ptq
JOIN placement_tests pt ON ptq.test_id = pt.id
ORDER BY ptq.test_id, ptq.question_number
LIMIT 10;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query6
Write-Host ""

# 7. Test diagnostique
Write-Host "TEST DIAGNOSTIQUE" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query7 = @"
SELECT 
    name,
    target_level,
    total_questions,
    duration_minutes,
    CASE WHEN is_active THEN 'Actif' ELSE 'Inactif' END as statut
FROM diagnostic_tests;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query7
Write-Host ""

# 8. Etat des systemes
Write-Host "ETAT DES SYSTEMES" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query8 = @"
SELECT 
    'Tests de placement' as systeme,
    COUNT(*) as nb,
    CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END as statut
FROM placement_tests
UNION ALL
SELECT 'Sessions', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM placement_test_sessions
UNION ALL
SELECT 'Resultats', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM placement_test_results
UNION ALL
SELECT 'Niveaux valides', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM student_placement_levels
UNION ALL
SELECT 'Tests H5P', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM teacher_h5p_tests
UNION ALL
SELECT 'Enseignants', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM teachers
UNION ALL
SELECT 'Groupes IA', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM ai_groups
UNION ALL
SELECT 'Recommandations IA', COUNT(*), CASE WHEN COUNT(*) > 0 THEN 'Actif' ELSE 'Vide' END FROM ai_recommendations
ORDER BY systeme;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query8
Write-Host ""

# Resume final
Write-Host "=========================================================================="
Write-Host "  ANALYSE TERMINEE" -ForegroundColor Yellow
Write-Host "==========================================================================`n"
Write-Host "Pour un rapport detaille, consultez: CONTENU_DB_TARL_ASSESSMENTS_COMPLET.md" -ForegroundColor Cyan
Write-Host ""

# Nettoyage
$env:PGPASSWORD = $null

