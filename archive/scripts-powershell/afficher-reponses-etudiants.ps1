# Script pour afficher les réponses et résultats des étudiants
# Connexion PostgreSQL

$env:PGPASSWORD = "SecureP@ssw0rd2023"
$dbHost = "localhost"
$dbPort = "5433"
$dbUser = "postgres"

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "RÉPONSES ET RÉSULTATS DES ÉTUDIANTS" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# 1. Test Results (tarl_assessments)
Write-Host "=== 1. RÉSULTATS DES TESTS (test_results) ===" -ForegroundColor Yellow
Write-Host ""
$query1 = @"
SELECT 
    tr.id,
    tr.student_id,
    tr.subject,
    tr.test_level,
    tr.score,
    tr.correct_answers,
    tr.total_questions,
    tr.passed,
    tr.time_spent,
    tr.test_date
FROM test_results tr
ORDER BY tr.test_date DESC
LIMIT 50;
"@

try {
    $results1 = psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $query1 -A -F "|"
    if ($results1) {
        Write-Host $results1
    } else {
        Write-Host "Aucun résultat trouvé dans test_results" -ForegroundColor Gray
    }
} catch {
    Write-Host "Erreur lors de la récupération des test_results: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== 2. QUESTIONS D'ÉVALUATION AVEC RÉPONSES (assessment_questions) ===" -ForegroundColor Yellow
Write-Host ""
$query2 = @"
SELECT 
    aq.id,
    a.user_id as student_id,
    a.subject,
    a.skill_level,
    aq.question_text,
    aq.question_type,
    aq.correct_answer,
    aq.user_answer,
    aq.score,
    aq.max_score,
    aq.time_spent
FROM assessment_questions aq
JOIN assessments a ON aq.assessment_id = a.id
ORDER BY aq.created_at DESC
LIMIT 50;
"@

try {
    $results2 = psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $query2 -A -F "|"
    if ($results2) {
        Write-Host $results2
    } else {
        Write-Host "Aucun résultat trouvé dans assessment_questions" -ForegroundColor Gray
    }
} catch {
    Write-Host "Erreur lors de la récupération des assessment_questions: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== 3. RÉSULTATS DES TESTS DE POSITIONNEMENT ===" -ForegroundColor Yellow
Write-Host ""
$query3 = @"
SELECT 
    ptr.id,
    ptr.student_id,
    ptr.test_id,
    ptr.level,
    ptr.total_questions,
    ptr.correct_answers,
    ptr.score_percentage,
    ptr.passed,
    ptr.objectives_passed,
    ptr.objectives_failed,
    ptr.time_spent,
    ptr.test_date
FROM placement_test_results ptr
ORDER BY ptr.test_date DESC
LIMIT 50;
"@

try {
    # Vérifier si la base tarl_placement_tests existe
    $dbCheck = psql -h $dbHost -p $dbPort -U $dbUser -d postgres -c "SELECT 1 FROM pg_database WHERE datname='tarl_placement_tests';" -t
    if ($dbCheck -match "1") {
        $results3 = psql -h $dbHost -p $dbPort -U $dbUser -d tarl_placement_tests -c $query3 -A -F "|"
        if ($results3) {
            Write-Host $results3
        } else {
            Write-Host "Aucun résultat trouvé dans placement_test_results" -ForegroundColor Gray
        }
    } else {
        Write-Host "Base de données tarl_placement_tests non trouvée" -ForegroundColor Gray
    }
} catch {
    Write-Host "Erreur lors de la récupération des placement_test_results: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== 4. RÉSULTATS DES TESTS DE POSITIONNEMENT (positionnement) ===" -ForegroundColor Yellow
Write-Host ""
$query4 = @"
SELECT 
    ptr.id,
    ptr.student_id,
    ptr.test_id,
    ptr.subject,
    ptr.score_percentage,
    ptr.total_questions,
    ptr.correct_answers,
    ptr.time_spent_seconds,
    ptr.recommended_level,
    ptr.started_at,
    ptr.completed_at,
    ptr.detailed_results
FROM positionnement_test_results ptr
ORDER BY ptr.completed_at DESC
LIMIT 50;
"@

try {
    $results4 = psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $query4 -A -F "|"
    if ($results4) {
        Write-Host $results4
    } else {
        Write-Host "Aucun résultat trouvé dans positionnement_test_results" -ForegroundColor Gray
    }
} catch {
    Write-Host "Erreur lors de la récupération des positionnement_test_results: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== 5. SESSIONS DE TESTS ===" -ForegroundColor Yellow
Write-Host ""
$query5 = @"
SELECT 
    ts.id,
    ts.student_id,
    ts.subject,
    ts.starting_level,
    ts.current_level,
    ts.final_level,
    ts.tests_taken,
    ts.session_start,
    ts.session_end,
    ts.completed
FROM test_sessions ts
ORDER BY ts.session_start DESC
LIMIT 50;
"@

try {
    $results5 = psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $query5 -A -F "|"
    if ($results5) {
        Write-Host $results5
    } else {
        Write-Host "Aucun résultat trouvé dans test_sessions" -ForegroundColor Gray
    }
} catch {
    Write-Host "Erreur lors de la récupération des test_sessions: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "=== 6. STATISTIQUES GLOBALES ===" -ForegroundColor Yellow
Write-Host ""

# Statistiques test_results
$statsQuery = @"
SELECT 
    COUNT(*) as total_tests,
    COUNT(DISTINCT student_id) as total_students,
    subject,
    test_level,
    AVG(score) as avg_score,
    COUNT(CASE WHEN passed = true THEN 1 END) as passed_count,
    COUNT(CASE WHEN passed = false THEN 1 END) as failed_count
FROM test_results
GROUP BY subject, test_level
ORDER BY subject, test_level;
"@

try {
    Write-Host "--- Statistiques des test_results ---" -ForegroundColor Cyan
    $stats = psql -h $dbHost -p $dbPort -U $dbUser -d tarl_assessments -c $statsQuery -A -F "|"
    if ($stats) {
        Write-Host $stats
    }
} catch {
    Write-Host "Erreur lors du calcul des statistiques" -ForegroundColor Red
}

Write-Host ""
Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Fin de l'affichage" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

