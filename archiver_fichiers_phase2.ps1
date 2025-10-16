# Script d'archivage Phase 2 - Fichiers restants
# Ce script archive les fichiers qui restent dans le répertoire racine

Write-Host "=== Archivage Phase 2 des fichiers du projet TARL ===" -ForegroundColor Cyan
Write-Host ""

$archived = 0

# Fonction pour déplacer un fichier vers l'archive
function Move-ToArchive {
    param(
        [string]$File,
        [string]$DestinationFolder
    )
    
    try {
        if (Test-Path $File) {
            $destination = "archive\$DestinationFolder"
            if (-not (Test-Path $destination)) {
                New-Item -ItemType Directory -Force -Path $destination | Out-Null
            }
            Move-Item -Path $File -Destination $destination -Force
            Write-Host "✓ Archivé: $File -> $destination" -ForegroundColor Green
            return $true
        }
    }
    catch {
        Write-Host "✗ Erreur pour $File : $_" -ForegroundColor Red
        return $false
    }
    return $false
}

Write-Host "1. Archivage des rapports et synthèses..." -ForegroundColor Yellow

# Tous les fichiers commençant par RAPPORT_, RESUME_, RECAPITULATIF_, SYNTHESE_
$rapportFiles = Get-ChildItem -Path . -Filter "RAPPORT_*.md" -File
foreach ($file in $rapportFiles) {
    if (Move-ToArchive -File $file.Name -DestinationFolder "documentation-md") {
        $archived++
    }
}

$resumeFiles = Get-ChildItem -Path . -Filter "RESUME_*.md" -File
foreach ($file in $resumeFiles) {
    if (Move-ToArchive -File $file.Name -DestinationFolder "documentation-md") {
        $archived++
    }
}

$recapFiles = Get-ChildItem -Path . -Filter "RECAPITULATIF_*.md" -File
foreach ($file in $recapFiles) {
    if (Move-ToArchive -File $file.Name -DestinationFolder "documentation-md") {
        $archived++
    }
}

$syntheseFiles = Get-ChildItem -Path . -Filter "SYNTHESE_*.md" -File
foreach ($file in $syntheseFiles) {
    if (Move-ToArchive -File $file.Name -DestinationFolder "documentation-md") {
        $archived++
    }
}

# Fichiers texte de rapport
$txtFiles = @(
    "RAPPORT_ANALYSE_DB_TARL_ASSESSMENTS.txt",
    "rapport_equipes_final.txt",
    "RESUME_FINAL_DEPLOIEMENT.txt",
    "SUCCES_CONFIGURATION_SYSTEME.txt",
    "structure_diagnostic_tests.txt",
    "structure_placement_tests.txt",
    "structure_tarl_assessments.txt",
    "README_EXPLORATION_DB.txt"
)

foreach ($file in $txtFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-texte") {
        $archived++
    }
}

Write-Host ""
Write-Host "2. Archivage des autres fichiers MD de documentation..." -ForegroundColor Yellow

# Autres fichiers MD
$otherMdFiles = @(
    "BASES_DONNEES_TARL_DETAILLEES.md",
    "IMPLEMENTATION_ENDPOINTS_TEACHER_DASHBOARD.md",
    "IMPLEMENTATION_LEARNING_PATHS_API.md",
    "PLAN_FUSION_TESTS.md",
    "PLAN_IMPLEMENTATION_SERVICES_MANQUANTS.md",
    "README_API_EQUIPES_CLASSES.md",
    "README_ARCHITECTURE.md",
    "README_CONFIGURATION_SYSTEME.md",
    "README_EQUIPES_PEDAGOGIQUES.md",
    "README_INTEGRATION_TESTS.md",
    "README_TARL_SYSTEM.md",
    "README_TESTS_TARL.md",
    "RESULTATS_FINALISATION_TARL.md",
    "REVISION_PEDAGOGIQUE_QUESTIONS.md",
    "SCHEMA_COMPLET_BASES_DONNEES.md",
    "SCHEMA_VISUEL_BASES_DONNEES.md",
    "SCHEMA_VISUEL_DB.md",
    "SOLUTION_AFFICHAGE_EQUIPES.md",
    "SOLUTION_EQUIPES_PEDAGOGIQUES.md",
    "SOLUTION_FINALE_EQUIPES.md",
    "SOLUTION_FINALE_TESTS_CE6.md",
    "SOLUTION_PROBLEME_EQUIPES.md",
    "SOMMAIRE_RAPPORT_PFE_FINAL.md",
    "START_HERE_COMPLET.md",
    "START_HERE.md",
    "STRUCTURE_ACTUALISEE_TARL_ASSESSMENTS.md",
    "TESTS_CONFIGURATION_SYSTEME.md",
    "TESTS_CORRIGES.md",
    "TESTS_MATHS_CE1-CE6_COMPLETS.md",
    "TESTS_TARL_COMPLETS_DOCUMENTATION.md",
    "VERIFICATION_ENDPOINTS_PAGE_ELEVE.md",
    "VERIFICATION_FINALE_SANS_REDONDANCES.md",
    "VERIFICATION_FONCTIONNALITES_PAGE_ELEVE.md",
    "VERIFICATION_TARL_ASSESSMENTS_13OCT2025.md",
    "VERIFICATIONS_TEACHER_DASHBOARD.md"
)

foreach ($file in $otherMdFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "documentation-md") {
        $archived++
    }
}

Write-Host ""
Write-Host "3. Archivage des scripts SQL restants..." -ForegroundColor Yellow

# Scripts SQL restants
$sqlFiles = @(
    "questions_francais_arabe_complete.sql",
    "questions_tarl_all_levels.sql",
    "questions-ce6-maths-final.sql",
    "remplacer_enseignant.sql",
    "requetes_utiles_tarl_assessments.sql",
    "supprimer_tables_obsoletes.sql",
    "update_all_students.sql",
    "update_complete_info_v2.sql",
    "update_complete_info.sql",
    "update_names_from_excel.sql",
    "update_names_v2.sql",
    "update_only_existing.sql",
    "update_student_names.sql",
    "voir-structure-tables.sql"
)

foreach ($file in $sqlFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "scripts-sql-temp") {
        $archived++
    }
}

Write-Host ""
Write-Host "4. Archivage des scripts PowerShell/Batch restants..." -ForegroundColor Yellow

# Scripts PS1/BAT restants
$scriptFiles = @(
    "QUICK_FIX_RESTART.bat",
    "QUICK_FIX_RESTART.ps1",
    "start-ai-service.bat",
    "start-assessment-service.bat",
    "start-assessment-service.ps1",
    "start-backend.ps1",
    "start-plateforme-tarl-fixed.ps1",
    "start-plateforme-tarl.ps1",
    "start.bat",
    "test-endpoints.ps1",
    "test-page-eleve.bat",
    "test-page-eleve.ps1",
    "tester-api-equipes-classes.bat",
    "tester-equipes-classes.bat",
    "tester-liaison-equipes.bat",
    "tester-liaison-equipes.ps1",
    "tester-page-equipes.bat",
    "tester-page-equipes.ps1",
    "verifier-db.ps1",
    "verifier-equipes-pedagogiques.bat",
    "verifier-equipes.bat",
    "verifier-tests-db.ps1"
)

foreach ($file in $scriptFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "scripts-bat-ps1") {
        $archived++
    }
}

Write-Host ""
Write-Host "5. Archivage des scripts Python restants..." -ForegroundColor Yellow

# Scripts Python restants
$pythonFiles = @(
    "convert_md_to_word.py",
    "read_all_excel_sheets.py",
    "read_pdf.py",
    "update_all_students.py",
    "update_complete_student_info_v2.py",
    "update_complete_student_info.py",
    "update_names_from_excel.py",
    "update_names_via_email.py",
    "update_only_existing_students.py",
    "update_student_names.py"
)

foreach ($file in $pythonFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "scripts-python-temp") {
        $archived++
    }
}

Write-Host ""
Write-Host "6. Archivage des fichiers Excel/CSV/JSON restants..." -ForegroundColor Yellow

# Fichiers Excel
$excelFiles = @(
    "STATISTIQUES_FINAL.xlsx",
    "STATISTIQUES_PAR_CLASSE.xlsx"
)

foreach ($file in $excelFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-excel") {
        $archived++
    }
}

# Fichiers CSV
$csvFiles = @(
    "students_extracted.csv",
    "students_from_excel.csv",
    "students_with_real_names.csv"
)

foreach ($file in $csvFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-csv") {
        $archived++
    }
}

# Fichiers JSON
$jsonFiles = @(
    "students_data.json",
    "students_from_excel.json",
    "students_with_real_names.json"
)

foreach ($file in $jsonFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-texte") {
        $archived++
    }
}

Write-Host ""
Write-Host "7. Archivage du fichier HTML de test..." -ForegroundColor Yellow

if (Move-ToArchive -File "test-questions-api.html" -DestinationFolder "fichiers-texte") {
    $archived++
}

Write-Host ""
Write-Host "=== Archivage Phase 2 terminé ===" -ForegroundColor Cyan
Write-Host "Fichiers archivés (Phase 2): $archived" -ForegroundColor Green
Write-Host ""
Write-Host "📁 Le projet est maintenant bien organisé!" -ForegroundColor Green
Write-Host ""
Write-Host "Fichiers à conserver dans la racine:" -ForegroundColor Yellow
Write-Host "  ✓ README.md              : Documentation principale"
Write-Host "  ✓ docker-compose.yml     : Configuration Docker"
Write-Host "  ✓ package.json           : Configuration npm"
Write-Host "  ✓ package-lock.json      : Dépendances verrouillées"
Write-Host "  ✓ backend/               : Code backend"
Write-Host "  ✓ frontend/              : Code frontend"
Write-Host "  ✓ database/              : Scripts de base de données"
Write-Host "  ✓ docs/                  : Documentation officielle"
Write-Host "  ✓ archive/               : Fichiers archivés"
Write-Host ""

