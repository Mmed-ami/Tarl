# Script d'archivage des fichiers inutiles
# Ce script déplace les fichiers temporaires vers des dossiers d'archive organisés

Write-Host "=== Archivage des fichiers du projet TARL ===" -ForegroundColor Cyan
Write-Host ""

$archived = 0
$errors = 0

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

Write-Host "1. Archivage des fichiers Markdown de documentation..." -ForegroundColor Yellow

# Fichiers MD de documentation à archiver
$mdFiles = @(
    "✅_MISSION_ACCOMPLIE.md",
    "✨_START_HERE_EXPLORATION_DB.md",
    "🎯_VOILA_CEST_FAIT.md",
    "📊_TABLES_TARL_ASSESSMENTS_ACTUEL.md",
    "ACCES_PAGE_EQUIPES.md",
    "AFFICHAGE_DB_RESULTATS.md",
    "AMELIORATIONS_DESIGN_FINAL_COMPLET.md",
    "AMELIORATIONS_PAGE_CLASSES.md",
    "AMELIORATIONS_VUE_ENSEMBLE_V2.md",
    "AMELIORATIONS_VUE_ENSEMBLE.md",
    "ANALYSE_BASES_DONNEES_COMPLETE.md",
    "ANALYSE_COMPLETE_PROJET_PARTIE_1.md",
    "ANALYSE_COMPLETE_PROJET_PARTIE_2.md",
    "ANALYSE_COMPLETE_PROJET_PARTIE_3.md",
    "ANALYSE_COMPLETE_PROJET_TARL.md",
    "ANALYSE_REDONDANCES_TABLES.md",
    "API_ERRORS_FIXES_SUMMARY.md",
    "API_SPECIFICATIONS.md",
    "ARCHITECTURE_DIAGRAM.md",
    "ARCHITECTURE_PLATEFORME_INTELLIGENTE_TARL.md",
    "ARCHITECTURE_TESTS_CLARIFICATION.md",
    "AUDIT_ENDPOINTS_COMPLET.md",
    "AUDIT_SERVICES_FRONTEND.md",
    "CAHIER_DES_CHARGES_COMPLET.md",
    "CLEAR_CACHE_INSTRUCTIONS.md",
    "COMMANDES_RAPIDES_DB.md",
    "COMMENT_VOIR_EQUIPES_CLASSES.md",
    "COMPARAISON_TESTS_PLACEMENT_VS_DIAGNOSTIQUES.md",
    "CONFIRMATION_FINALE_INTEGRATION_COMPLETE.md",
    "CONFIRMATION_TOUT_EST_PRET.md",
    "CONTENU_DB_TARL_ASSESSMENTS_COMPLET.md",
    "CONTENU_TABLES_PLACEMENT_TESTS.md",
    "CORRECTIONS_APPLIQUEES_FINAL.md",
    "CORRECTIONS_APPLIQUEES.md",
    "CORRECTIONS_FINALES.md",
    "database_architecture.md",
    "DEMARRAGE_RAPIDE.md",
    "DEMARRAGE_ULTRA_RAPIDE.md",
    "DEMARRER_BACKEND_FRONTEND.md",
    "DIAGRAMME_CAS_UTILISATION_TARL.md",
    "DIAGRAMME_FLUX_EQUIPES.md",
    "DIAGRAMMES_ARCHITECTURE_TARL.md",
    "DOCUMENTATION_API_EQUIPES_CLASSES.md",
    "DOCUMENTATION_NOUVELLE_STRUCTURE_TARL.md",
    "DOCUMENTATION_SYSTEME_CONFIGURATION.md",
    "ENDPOINTS_PLACEMENT_TESTS_ADDED.md",
    "EQUIPES_PEDAGOGIQUES_MISE_EN_PLACE.md",
    "ERRORS_FIXED_SUMMARY.md",
    "ETAPES_FINALES_IMPORT.md",
    "ETAT_FINAL_DONNEES_TARL_COMPLET.md",
    "EXPLICATION_TESTS_DIAGNOSTIQUES.md",
    "EXPLORATION_BASE_DONNEES_TARL_ASSESSMENTS.md",
    "FEATURE_COMPLETED_MATH_LEVEL.md",
    "FICHIERS_MODIFIES_ET_CREES.md",
    "FIX_404_ERRORS_SUMMARY.md",
    "FLUX_DASHBOARD_TESTS.md",
    "FUSION_COMPLETE_RESUME.md",
    "GESTION_24_CLASSES_AVEC_PROFESSEURS.md",
    "GUIDE_COMMUNICATION_INTEGRATION.md",
    "GUIDE_EQUIPES_CLASSES.md",
    "GUIDE_GESTION_EQUIPES_GROUPES.md",
    "GUIDE_GESTION_EQUIPES.md",
    "GUIDE_IMPORTATION_TESTS_TARL.md",
    "GUIDE_MISE_A_JOUR_TESTS_TARL.md",
    "GUIDE_MISE_EN_PRODUCTION.md",
    "GUIDE_PAGE_EQUIPES.md",
    "GUIDE_RAPIDE_BASES_DONNEES.md",
    "GUIDE_RAPIDE_CONFIGURATION_SYSTEME.md",
    "GUIDE_RAPIDE_EQUIPES.md",
    "GUIDE_RAPIDE_TEST_PAGE_ELEVE.md",
    "GUIDE_RAPIDE_TESTS_TARL.md",
    "GUIDE_RAPIDE_VERIFICATION.md",
    "GUIDE_TEST_ADMINS.md",
    "GUIDE_TEST_COMPLET.md",
    "GUIDE_TEST_ENDPOINTS.md",
    "GUIDE_TEST_FINAL_CE6.md",
    "GUIDE_TEST_INTEGRATION_COMPLETE.md",
    "GUIDE_TEST_SYSTEME_COMPLET.md",
    "GUIDE_URLS_DASHBOARD.md",
    "IMPORTER_TESTS_CE6.md",
    "INDEX_ANALYSE_BASES_DONNEES.md",
    "INDEX_ANALYSE_COMPLETE_PROJET.md",
    "INDEX_ANALYSE_PROJET_TARL.md",
    "INDEX_CONFIGURATION_SYSTEME.md",
    "INDEX_CONSULTATION_DB.md",
    "INDEX_DOCUMENTATION_TARL.md",
    "INDEX_EQUIPES_PEDAGOGIQUES.md",
    "INDEX_EXPLORATION_DB_TARL.md",
    "INDEX_IMPLEMENTATION_EQUIPES_CLASSES_COMPLETE.md",
    "INDEX_TESTS_TARL.md",
    "INITIALISATION_COMPLETE_REUSSIE.md",
    "INSTRUCTIONS_ACCES_EQUIPES.md",
    "INSTRUCTIONS_FINALES.md",
    "INTEGRATION_FINALE_TEACHER_DASHBOARD_PAGE.md",
    "INTEGRATION_TESTS_POSITIONNEMENT_TEACHER_DASHBOARD.md",
    "LIAISON_EQUIPES_PEDAGOGIQUES_COMPLETE.md",
    "LIRE_MOI_DB.md",
    "LIRE_MOI_EXPLORATION_DB.md",
    "LISTE_CHANGEMENTS_OCTOBRE_2024.md",
    "LISTE_FICHIERS_CREES.md",
    "MIGRATION_XLSX_VERS_EXCELJS.md",
    "MODIFICATIONS_NIVEAU_AUTO_DESACTIVE.md",
    "NETTOYAGE_EFFECTUE.md",
    "NOUVELLE_STRUCTURE_DB_TARL_ASSESSMENTS.md",
    "PFE_MASTER_DOCUMENT.md",
    "PLAN_CORRECTION_SERVICES.md",
    "PLAN_DE_TESTS.md"
)

foreach ($file in $mdFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "documentation-md") {
        $archived++
    }
}

Write-Host ""
Write-Host "2. Archivage des scripts PowerShell et Batch..." -ForegroundColor Yellow

# Scripts PS1 et BAT temporaires
$scriptFiles = @(
    "afficher-contenu-db-simple.ps1",
    "afficher-contenu-db.bat",
    "afficher-contenu-db.ps1",
    "afficher-nouvelle-structure.ps1",
    "afficher-structure-tables.ps1",
    "afficher-toutes-les-tables.ps1",
    "analyser-db-tarl.ps1",
    "CORRECTIONS_RAPIDES.bat",
    "creer-groupes-tarl.bat",
    "creer-groupes-tarl.ps1",
    "demarrer-auth-service.ps1",
    "demarrer-plateforme.bat",
    "demarrer-plateforme.ps1",
    "diagnostic-equipes.bat",
    "diagnostic-equipes.ps1",
    "executer-initialisation-equipes.bat",
    "executer-initialisation-equipes.ps1",
    "import-all-tests-ce6.ps1",
    "importer-tests-ce6.bat",
    "importer-tests-ce6.ps1",
    "importer-tests-simple.ps1",
    "importer-tous-tests-complets.bat",
    "importer-tous-tests-complets.ps1",
    "importer-tous-tests-tarl.bat",
    "importer-tous-tests-tarl.ps1",
    "initialiser-equipes.bat",
    "nettoyer-complet.bat",
    "nettoyer.bat",
    "ouvrir-page-equipes.bat",
    "ouvrir-page-equipes.ps1"
)

foreach ($file in $scriptFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "scripts-bat-ps1") {
        $archived++
    }
}

Write-Host ""
Write-Host "3. Archivage des scripts SQL temporaires..." -ForegroundColor Yellow

# Scripts SQL temporaires
$sqlFiles = @(
    "add_gender_column.sql",
    "analyse_resultats_system.sql",
    "associate_students_to_classes.sql",
    "backup_schema_before_delete.sql",
    "complete_tarl_data_insertion.sql",
    "corriger_affectations_equipes.sql",
    "create_level_teams.sql",
    "create_test_admin.sql",
    "create-admin-user.sql",
    "creer_18_enseignants_definitif.sql",
    "DATABASE_SCHEMA.sql",
    "diagnostic_structure_db.sql",
    "drop_all_tables_tarl_assessments.sql",
    "import_students_final.sql",
    "import_students_v2.sql",
    "import_students.sql",
    "import_tests_ce1_maths_arabe.sql",
    "import_tests_ce1_maths.sql",
    "import_tests_ce2_maths_arabe.sql",
    "import_tests_ce2_maths.sql",
    "import_tests_ce3_maths_arabe.sql",
    "import_tests_ce3_maths.sql",
    "import_tests_ce4_maths_arabe.sql",
    "import_tests_ce4_maths.sql",
    "import_tests_ce5_maths_arabe.sql",
    "import_tests_ce5_maths.sql",
    "import_tests_ce6_maths_arabe.sql",
    "import_tests_ce6_maths.sql",
    "import_tests_francais_arabe_corrected.sql",
    "initialiser_equipes_pedagogiques_complet.sql",
    "initialiser_equipes_pedagogiques.sql",
    "insert_test_data.sql",
    "migration_fusion_tests.sql",
    "migration_nouvelle_structure_tarl.sql",
    "nettoyage_redondances_v2.sql",
    "nettoyage_redondances.sql"
)

foreach ($file in $sqlFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "scripts-sql-temp") {
        $archived++
    }
}

Write-Host ""
Write-Host "4. Archivage des fichiers Excel..." -ForegroundColor Yellow

# Fichiers Excel (IDENTIFIANTS et autres)
$excelPattern = "IDENTIFIANTS_*.xlsx"
$excelFiles = Get-ChildItem -Path . -Filter $excelPattern -File -ErrorAction SilentlyContinue
foreach ($file in $excelFiles) {
    if (Move-ToArchive -File $file.Name -DestinationFolder "fichiers-excel") {
        $archived++
    }
}

# Autres fichiers Excel spécifiques
$otherExcelFiles = @(
    "AFFECTATIONS_EQUIPES_PEDAGOGIQUES_20251010.xlsx",
    "CODES_CONNEXION_AVEC_NOMS.xlsx",
    "CODES_CONNEXION_FINAL.xlsx",
    "CODES_CONNEXION_SIMPLE.xlsx",
    "DONNEES_COMPLETES_ETUDIANTS_20251010.xlsx"
)

foreach ($file in $otherExcelFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-excel") {
        $archived++
    }
}

Write-Host ""
Write-Host "5. Archivage des fichiers CSV..." -ForegroundColor Yellow

# Fichiers CSV
$csvFiles = @(
    "affectations_classes_professeurs.csv",
    "classes_extracted.csv",
    "donnees_etudiants_complet.csv",
    "equipes_par_niveau.csv",
    "liste_eleves_temp.csv"
)

foreach ($file in $csvFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-csv") {
        $archived++
    }
}

Write-Host ""
Write-Host "6. Archivage des fichiers de backup..." -ForegroundColor Yellow

# Fichiers de backup
$backupFiles = @(
    "backup_complete_before_fusion_20251012.sql",
    "backup_objectives.txt",
    "backup_placement_tests.txt",
    "backup_questions_sample.txt",
    "backup_tarl_assessments_20251013_155700.backup"
)

foreach ($file in $backupFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "backups") {
        $archived++
    }
}

Write-Host ""
Write-Host "7. Archivage des scripts Python temporaires..." -ForegroundColor Yellow

# Scripts Python temporaires
$pythonFiles = @(
    "algorithmes_ia.py",
    "analyser_db_tarl_assessments.py",
    "analyze_all_students.py",
    "csv_to_excel_final.py",
    "export_final_with_real_names.py",
    "export_identifiants_simple.py",
    "export_identifiants.py",
    "export_statistiques_completes.py",
    "export_with_real_names.py",
    "extract_complete_student_data.py",
    "extract_names_from_excel.py",
    "extract_real_names_from_pdf.py",
    "extract_students_from_pdf.py",
    "generate_sql_import_final.py",
    "generate_sql_import_v2.py",
    "generate_sql_import.py",
    "generer_rapport_affectations.py",
    "import_students_to_db.py"
)

foreach ($file in $pythonFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "scripts-python-temp") {
        $archived++
    }
}

Write-Host ""
Write-Host "8. Archivage des fichiers texte et PDF temporaires..." -ForegroundColor Yellow

# Fichiers texte et PDF
$textFiles = @(
    "all_pdf_content.txt",
    "pdf_page1.txt",
    "ListEleve_20250124 -7-31.pdf"
)

foreach ($file in $textFiles) {
    if (Move-ToArchive -File $file -DestinationFolder "fichiers-texte") {
        $archived++
    }
}

Write-Host ""
Write-Host "=== Archivage terminé ===" -ForegroundColor Cyan
Write-Host "Fichiers archivés: $archived" -ForegroundColor Green
Write-Host ""
Write-Host "Structure d'archive créée:" -ForegroundColor Yellow
Write-Host "  - archive/documentation-md/     : Documentation et guides"
Write-Host "  - archive/scripts-bat-ps1/      : Scripts PowerShell et Batch"
Write-Host "  - archive/scripts-sql-temp/     : Scripts SQL temporaires"
Write-Host "  - archive/fichiers-excel/       : Fichiers Excel d'export"
Write-Host "  - archive/fichiers-csv/         : Fichiers CSV d'export"
Write-Host "  - archive/backups/              : Fichiers de sauvegarde"
Write-Host "  - archive/scripts-python-temp/  : Scripts Python temporaires"
Write-Host "  - archive/fichiers-texte/       : Fichiers texte et PDF temporaires"
Write-Host ""

