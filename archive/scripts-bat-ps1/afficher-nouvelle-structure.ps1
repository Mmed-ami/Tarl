# Script PowerShell pour afficher la nouvelle structure de la base tarl_assessments
# Date: 12 octobre 2025

$env:PGPASSWORD = 'SecureP@ssw0rd2023'
$host_db = 'localhost'
$port_db = '5433'
$user_db = 'postgres'
$db_name = 'tarl_assessments'

Write-Host "`n=========================================================================="
Write-Host "  NOUVELLE STRUCTURE - BASE DE DONNEES TARL_ASSESSMENTS" -ForegroundColor Yellow
Write-Host "  Apres suppression : 22 tables (au lieu de 32)"
Write-Host "==========================================================================`n"

# 1. Resume global
Write-Host "RESUME GLOBAL" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query1 = @"
SELECT 
    COUNT(*) as total_tables,
    SUM(CASE WHEN table_name LIKE 'placement%' THEN 1 ELSE 0 END) as placement_tests,
    SUM(CASE WHEN table_name LIKE 'diagnostic%' THEN 1 ELSE 0 END) as diagnostic,
    SUM(CASE WHEN table_name LIKE '%h5p%' THEN 1 ELSE 0 END) as h5p,
    SUM(CASE WHEN table_name LIKE 'ai%' OR table_name LIKE 'recommended%' OR table_name = 'group_progression' THEN 1 ELSE 0 END) as ia,
    SUM(CASE WHEN table_name = 'student_alerts' THEN 1 ELSE 0 END) as alertes,
    SUM(CASE WHEN table_name IN ('teachers', 'student_levels', 'student_responses', 'test_sessions', 'test_results') THEN 1 ELSE 0 END) as generales
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE';
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query1
Write-Host ""

# 2. Tests de placement
Write-Host "1. TESTS DE PLACEMENT (6 tables) - SYSTEME PRINCIPAL ACTIF" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------`n"

$query2 = @"
SELECT 
    table_name as table,
    (SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name) as colonnes
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND table_name LIKE 'placement%'
ORDER BY table_name;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query2
Write-Host ""

# Donnees des tables placement
$query2b = @"
SELECT 'placement_tests' as table, COUNT(*) as entrees FROM placement_tests
UNION ALL SELECT 'placement_test_objectives', COUNT(*) FROM placement_test_objectives
UNION ALL SELECT 'placement_test_questions', COUNT(*) FROM placement_test_questions
UNION ALL SELECT 'placement_test_sessions', COUNT(*) FROM placement_test_sessions
UNION ALL SELECT 'placement_test_results', COUNT(*) FROM placement_test_results
UNION ALL SELECT 'student_placement_levels', COUNT(*) FROM student_placement_levels;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query2b
Write-Host ""

# 3. Tests diagnostiques
Write-Host "2. TESTS DIAGNOSTIQUES (3 tables) - PREPARE, PEU UTILISE" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------`n"

$query3 = @"
SELECT 
    table_name as table,
    (SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name) as colonnes
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND table_name LIKE 'diagnostic%'
ORDER BY table_name;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query3
Write-Host ""

# 4. Tests H5P
Write-Host "3. TESTS H5P (2 tables) - PREPARE, NON UTILISE" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------`n"

$query4 = @"
SELECT 
    table_name as table,
    (SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name) as colonnes
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND table_name LIKE '%h5p%'
ORDER BY table_name;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query4
Write-Host ""

# 5. Intelligence Artificielle
Write-Host "4. INTELLIGENCE ARTIFICIELLE (5 tables) - PREPARE, NON ACTIVE" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------`n"

$query5 = @"
SELECT 
    table_name as table,
    (SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name) as colonnes
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND (table_name LIKE 'ai%' OR table_name LIKE 'recommended%' OR table_name = 'group_progression')
ORDER BY table_name;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query5
Write-Host ""

# 6. Alertes
Write-Host "5. ALERTES ET SUIVI (1 table) - PREPARE, NON UTILISE" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------`n"

$query6 = @"
SELECT 
    table_name as table,
    (SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name) as colonnes
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND table_name = 'student_alerts'
ORDER BY table_name;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query6
Write-Host ""

# 7. Tables generales
Write-Host "6. TABLES GENERALES (5 tables) - SUPPORT" -ForegroundColor Cyan
Write-Host "--------------------------------------------------------------------------`n"

$query7 = @"
SELECT 
    table_name as table,
    (SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name) as colonnes
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_type = 'BASE TABLE'
AND table_name IN ('teachers', 'student_levels', 'student_responses', 'test_sessions', 'test_results')
ORDER BY table_name;
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query7
Write-Host ""

# 8. Statistiques finales
Write-Host "STATISTIQUES DE LA NOUVELLE STRUCTURE" -ForegroundColor Green
Write-Host "--------------------------------------------------------------------------`n"

$query8 = @"
SELECT 
    'Tables totales' as stat,
    COUNT(*)::text as valeur
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
UNION ALL
SELECT 
    'Colonnes totales',
    SUM((SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name))::text
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE'
UNION ALL
SELECT 
    'Moyenne colonnes/table',
    ROUND(AVG((SELECT COUNT(*) FROM information_schema.columns WHERE columns.table_name = tables.table_name)), 1)::text
FROM information_schema.tables 
WHERE table_schema = 'public' AND table_type = 'BASE TABLE';
"@

psql -h $host_db -p $port_db -U $user_db -d $db_name -c $query8
Write-Host ""

# Resume final
Write-Host "=========================================================================="
Write-Host "  STRUCTURE OPTIMISEE ET ORGANISEE" -ForegroundColor Yellow
Write-Host "==========================================================================`n"
Write-Host "Tables AVANT suppression  : 32" -ForegroundColor White
Write-Host "Tables supprimees         : 10" -ForegroundColor Red
Write-Host "Tables APRES suppression  : 22" -ForegroundColor Green
Write-Host "Reduction                 : -31.25%" -ForegroundColor Yellow
Write-Host ""
Write-Host "Documentation complete : NOUVELLE_STRUCTURE_DB_TARL_ASSESSMENTS.md" -ForegroundColor Cyan
Write-Host ""

# Nettoyage
$env:PGPASSWORD = $null

