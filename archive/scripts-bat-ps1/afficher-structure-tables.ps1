# Script pour afficher la structure des tables des bases de données TARL
# Affiche les colonnes, types et contraintes de chaque table

$ErrorActionPreference = "Continue"

# Configuration
$pgHost = "localhost"
$pgPort = "5433"
$pgUser = "postgres"
$env:PGPASSWORD = "SecureP@ssw0rd2023"

# Fonction pour afficher la structure d'une table
function Show-TableStructure {
    param(
        [string]$Database,
        [string]$TableName
    )
    
    Write-Host "`n  📋 TABLE: $TableName" -ForegroundColor Yellow
    Write-Host "  " + ("─" * 80) -ForegroundColor Gray
    
    # Requête pour obtenir la structure de la table
    $query = @"
SELECT 
    column_name as "Colonne",
    data_type as "Type",
    character_maximum_length as "Taille",
    is_nullable as "Null?",
    column_default as "Défaut"
FROM information_schema.columns
WHERE table_schema = 'public' 
    AND table_name = '$TableName'
ORDER BY ordinal_position;
"@
    
    try {
        $result = & psql -h $pgHost -p $pgPort -U $pgUser -d $Database -c $query 2>$null
        if ($LASTEXITCODE -eq 0) {
            Write-Host $result -ForegroundColor White
        }
    }
    catch {
        Write-Host "  ❌ Erreur lors de la lecture de $TableName" -ForegroundColor Red
    }
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "   STRUCTURE DES TABLES TARL" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# ============================================
# BASE DE DONNÉES: tarl_users
# ============================================
Write-Host "`n`n🔐 BASE DE DONNÉES: tarl_users" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green

$tablesUsers = @(
    "users",
    "students",
    "teachers",
    "admins",
    "directors",
    "classes",
    "class_students",
    "level_teams",
    "user_sessions",
    "user_preferences",
    "audit_logs",
    "system_logs"
)

foreach ($table in $tablesUsers) {
    Show-TableStructure -Database "tarl_users" -TableName $table
}

# ============================================
# BASE DE DONNÉES: tarl_assessments
# ============================================
Write-Host "`n`n📝 BASE DE DONNÉES: tarl_assessments" -ForegroundColor Green
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Green

$tablesAssessments = @(
    "placement_tests",
    "placement_test_questions",
    "placement_test_objectives",
    "placement_test_domains",
    "placement_test_sessions",
    "placement_test_results",
    "placement_test_domain_scores",
    "student_levels",
    "student_placement_levels",
    "ai_groups",
    "ai_group_members",
    "ai_recommendations",
    "competence_domains",
    "recommended_contents",
    "group_progression",
    "student_alerts",
    "teachers"
)

foreach ($table in $tablesAssessments) {
    Show-TableStructure -Database "tarl_assessments" -TableName $table
}

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "✅ Exploration terminée!" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Cyan

# Nettoyer
$env:PGPASSWORD = $null

