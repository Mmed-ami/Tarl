# Script PowerShell pour analyser la base de données TARL Assessments
# Date: 12 octobre 2025

$OutputFile = "RAPPORT_ANALYSE_DB_TARL_ASSESSMENTS.txt"
$DbName = "tarl_assessments"
$DbUser = "postgres"

Write-Host "🔍 ANALYSE DE LA BASE DE DONNÉES TARL_ASSESSMENTS" -ForegroundColor Cyan
Write-Host "📅 Date: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" -ForegroundColor Gray
Write-Host ""

# Créer le fichier de rapport
"================================================================" | Out-File $OutputFile
"   RAPPORT D'ANALYSE - BASE DE DONNÉES TARL_ASSESSMENTS" | Out-File $OutputFile -Append
"================================================================" | Out-File $OutputFile -Append
"Date: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Out-File $OutputFile -Append
"" | Out-File $OutputFile -Append

# Fonction pour exécuter une requête et l'ajouter au rapport
function Execute-Query {
    param (
        [string]$Title,
        [string]$Query
    )
    
    Write-Host "📊 $Title..." -ForegroundColor Yellow
    
    "" | Out-File $OutputFile -Append
    "================================================================" | Out-File $OutputFile -Append
    " $Title" | Out-File $OutputFile -Append
    "================================================================" | Out-File $OutputFile -Append
    "" | Out-File $OutputFile -Append
    
    $result = psql -U $DbUser -d $DbName -c $Query 2>&1
    $result | Out-File $OutputFile -Append
}

# 1. Statistiques générales
Execute-Query "1. STATISTIQUES GÉNÉRALES DES TABLES" @"
SELECT 
    'placement_tests' as table_name, COUNT(*) as count FROM placement_tests
UNION ALL
SELECT 'placement_test_objectives', COUNT(*) FROM placement_test_objectives
UNION ALL
SELECT 'placement_test_questions', COUNT(*) FROM placement_test_questions
UNION ALL
SELECT 'placement_test_sessions', COUNT(*) FROM placement_test_sessions
UNION ALL
SELECT 'placement_test_results', COUNT(*) FROM placement_test_results
UNION ALL
SELECT 'student_placement_levels', COUNT(*) FROM student_placement_levels
UNION ALL
SELECT 'teachers', COUNT(*) FROM teachers
UNION ALL
SELECT 'h5p_test_results', COUNT(*) FROM h5p_test_results
UNION ALL
SELECT 'teacher_h5p_tests', COUNT(*) FROM teacher_h5p_tests
ORDER BY table_name;
"@

# 2. Tests par matière
Execute-Query "2. TESTS PAR MATIÈRE" @"
SELECT 
    subject as Matiere,
    COUNT(*) as Nombre_Tests,
    SUM(max_questions) as Total_Questions,
    AVG(passing_threshold)::NUMERIC(5,2) as Seuil_Moyen
FROM placement_tests
WHERE is_active = true
GROUP BY subject
ORDER BY subject;
"@

# 3. Questions par test
Execute-Query "3. QUESTIONS PAR TEST" @"
SELECT 
    pt.subject as Matiere,
    pt.level as Niveau,
    pt.max_questions as Questions_Configurees,
    COUNT(ptq.id) as Questions_Reelles,
    CASE 
        WHEN COUNT(ptq.id) >= pt.max_questions THEN 'OK'
        ELSE 'MANQUANT'
    END as Statut
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.max_questions
ORDER BY pt.subject, pt.level;
"@

# 4. Objectifs par test
Execute-Query "4. NOMBRE D'OBJECTIFS PAR TEST" @"
SELECT 
    pt.subject as Matiere,
    pt.level as Niveau,
    COUNT(pto.id) as Nombre_Objectifs
FROM placement_tests pt
LEFT JOIN placement_test_objectives pto ON pt.id = pto.test_id
GROUP BY pt.id, pt.subject, pt.level
ORDER BY pt.subject, pt.level;
"@

# 5. Sessions de test
Execute-Query "5. STATISTIQUES DES SESSIONS" @"
SELECT 
    subject as Matiere,
    session_status as Statut,
    COUNT(*) as Nombre_Sessions,
    AVG(tests_completed)::NUMERIC(5,2) as Moy_Tests_Completes,
    AVG(total_time_spent / 60)::NUMERIC(8,2) as Moy_Temps_Minutes
FROM placement_test_sessions
GROUP BY subject, session_status
ORDER BY subject, session_status;
"@

# 6. Résultats des tests
Execute-Query "6. STATISTIQUES DES RÉSULTATS" @"
SELECT 
    pt.subject as Matiere,
    pt.level as Niveau,
    COUNT(*) as Total_Tests,
    SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) as Tests_Reussis,
    (100.0 * SUM(CASE WHEN ptr.passed THEN 1 ELSE 0 END) / COUNT(*))::NUMERIC(5,2) as Taux_Reussite,
    AVG(ptr.score_percentage)::NUMERIC(5,2) as Score_Moyen,
    AVG(ptr.time_spent / 60)::NUMERIC(8,2) as Temps_Moyen_Minutes
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
GROUP BY pt.subject, pt.level
ORDER BY pt.subject, pt.level;
"@

# 7. Sessions actives
Execute-Query "7. SESSIONS ACTIVES EN COURS" @"
SELECT 
    id,
    student_id as Etudiant_ID,
    subject as Matiere,
    starting_level as Niveau_Depart,
    current_level as Niveau_Actuel,
    tests_completed as Tests_Completes,
    (total_time_spent / 60)::NUMERIC(8,2) as Temps_Minutes,
    session_start as Date_Debut
FROM placement_test_sessions
WHERE session_status = 'active'
ORDER BY session_start DESC;
"@

# 8. Derniers résultats
Execute-Query "8. DERNIERS RÉSULTATS DE TESTS (5 PLUS RÉCENTS)" @"
SELECT 
    ptr.student_id as Etudiant_ID,
    pt.subject as Matiere,
    pt.level as Niveau,
    ptr.score_percentage::NUMERIC(5,2) as Score_Pourcent,
    CASE WHEN ptr.passed THEN 'REUSSI' ELSE 'ECHEC' END as Resultat,
    ptr.objectives_passed as Obj_Reussis,
    ptr.objectives_failed as Obj_Echoues,
    (ptr.time_spent / 60)::NUMERIC(8,2) as Temps_Minutes,
    ptr.test_date as Date_Test
FROM placement_test_results ptr
JOIN placement_tests pt ON ptr.test_id = pt.id
ORDER BY ptr.test_date DESC
LIMIT 5;
"@

# 9. Exemple d'objectifs (Maths Débutant)
Execute-Query "9. OBJECTIFS DU TEST MATHS DÉBUTANT (ID=2)" @"
SELECT 
    pto.objective_number as Num,
    pto.title as Titre_Objectif,
    pto.questions_count as Questions_Configurees,
    COUNT(ptq.id) as Questions_Creees,
    CASE 
        WHEN COUNT(ptq.id) >= pto.questions_count THEN 'OK'
        ELSE 'MANQUANT'
    END as Statut
FROM placement_test_objectives pto
LEFT JOIN placement_test_questions ptq ON pto.id = ptq.objective_id
WHERE pto.test_id = 2
GROUP BY pto.id, pto.objective_number, pto.title, pto.questions_count
ORDER BY pto.objective_number;
"@

# 10. Exemples de questions
Execute-Query "10. EXEMPLES DE QUESTIONS (TEST MATHS DÉBUTANT)" @"
SELECT 
    ptq.question_number as Num,
    ptq.question_text as Question,
    ptq.question_type as Type,
    ptq.correct_answer as Reponse_Correcte,
    ptq.difficulty_level as Difficulte,
    ptq.time_limit_seconds as Temps_Limite_Sec
FROM placement_test_questions ptq
WHERE ptq.test_id = 2
ORDER BY ptq.question_number
LIMIT 10;
"@

# 11. Tests sans questions
Execute-Query "11. TESTS SANS QUESTIONS (À COMPLÉTER)" @"
SELECT 
    pt.id,
    pt.subject as Matiere,
    pt.level as Niveau,
    pt.max_questions as Questions_Requises,
    COUNT(ptq.id) as Questions_Actuelles
FROM placement_tests pt
LEFT JOIN placement_test_questions ptq ON pt.id = ptq.test_id
GROUP BY pt.id, pt.subject, pt.level, pt.max_questions
HAVING COUNT(ptq.id) = 0
ORDER BY pt.subject, pt.level;
"@

# 12. Résumé
Execute-Query "12. RÉSUMÉ GLOBAL" @"
SELECT 
    (SELECT COUNT(*) FROM placement_tests) as Total_Tests,
    (SELECT COUNT(*) FROM placement_test_objectives) as Total_Objectifs,
    (SELECT COUNT(*) FROM placement_test_questions) as Total_Questions,
    (SELECT COUNT(*) FROM placement_test_sessions) as Total_Sessions,
    (SELECT COUNT(*) FROM placement_test_results) as Total_Resultats,
    (SELECT COUNT(*) FROM student_placement_levels WHERE is_current = true) as Niveaux_Valides,
    (SELECT COUNT(*) FROM teachers) as Total_Enseignants;
"@

Write-Host ""
Write-Host "✅ Analyse terminée avec succès!" -ForegroundColor Green
Write-Host "📄 Rapport généré: $OutputFile" -ForegroundColor Cyan
Write-Host ""
Write-Host "Pour visualiser le rapport:" -ForegroundColor Yellow
Write-Host "  notepad $OutputFile" -ForegroundColor White

