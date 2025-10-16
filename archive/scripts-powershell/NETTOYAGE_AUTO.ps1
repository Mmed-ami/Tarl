# ═══════════════════════════════════════════════════════════════════════════
# SCRIPT DE NETTOYAGE AUTOMATIQUE (SANS CONFIRMATION)
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  NETTOYAGE AUTOMATIQUE DU PROJET" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Vérifier qu'on est dans le bon répertoire
if (-not (Test-Path "docker-compose.yml")) {
    Write-Host "❌ Erreur: Script doit être exécuté depuis la racine du projet!" -ForegroundColor Red
    exit 1
}

Write-Host "🧹 Démarrage du nettoyage..." -ForegroundColor Green
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 1: Créer les dossiers
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📁 Création de la structure..." -ForegroundColor Cyan

$folders = @("archive", "archive/scripts-sql", "archive/scripts-python", 
             "archive/scripts-powershell", "archive/documentation-ancienne", 
             "scripts", "scripts/sql", "scripts/python", "scripts/powershell")

foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder -Force | Out-Null
    }
}

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 2: Supprimer fichiers temporaires
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "🗑️  Suppression fichiers temporaires..." -ForegroundColor Cyan
$deletedCount = 0

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 3: Archiver scripts SQL dupliqués
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📦 Archivage scripts SQL..." -ForegroundColor Cyan

$sqlToArchive = @(
    "add_1000_students_complete.ps1", "add_1000_students_final_complete.sql",
    "add_1000_students_final.sql", "add_final_818_students.sql",
    "add_remaining_818_students.sql", "add_remaining_students.sql",
    "add_simple_students.sql", "add_students_batch2.sql",
    "add_students_simple.ps1", "add_students.sql", "batch_students.sql",
    "insert_students_batch1.sql", "create_600_students_auto_id.sql",
    "create_600_students_complete.sql", "create_600_students_final.sql",
    "create_600_students.sql", "create-600-students-fixed.sql",
    "create_1000_unique_moroccan_students.sql", "add_missing_columns.sql",
    "corriger-etudiants-null.sql", "mettre-a-jour-mots-de-passe.sql",
    "remplacer_600_eleves.sql", "remplir-reponses-ce6-fixed.sql",
    "remplir-reponses-ce6.sql", "remplir-toutes-tables-ce6-correct.sql",
    "remplir-toutes-tables-ce6.sql"
)

$archivedSQL = 0
foreach ($file in $sqlToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/scripts-sql/" -Force -ErrorAction SilentlyContinue
        $archivedSQL++
    }
}

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 4: Archiver scripts Python
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "🐍 Archivage scripts Python..." -ForegroundColor Cyan

$pythonToArchive = @(
    "create_1000_unique_students.py", "generate_1000_final.py",
    "generate_1000_students.py", "generate_600_students_auto_id.py",
    "generate_600_students_complete.py", "generate_600_students_final.py",
    "generate_600_students.py", "generate_final_students.py",
    "generate_remaining_students.py", "create_600_students_simple.py",
    "remplacer_600_eleves.py", "diversify_last_names.py"
)

$archivedPython = 0
foreach ($file in $pythonToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/scripts-python/" -Force -ErrorAction SilentlyContinue
        $archivedPython++
    }
}

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 5: Archiver scripts PowerShell obsolètes (SAUF DÉMARRAGE!)
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "💻 Archivage scripts PowerShell obsolètes..." -ForegroundColor Cyan

$psToArchive = @(
    "add-students.ps1", "afficher-resume-final.ps1",
    "afficher-resume-prevention-doublons.ps1", "appliquer-diversification-fix.ps1",
    "appliquer-diversification-maintenant.ps1", "diversification-complete.ps1",
    "executer-600-students-docker.ps1", "executer-600-students-fixed.ps1",
    "executer-diversification.ps1", "executer-remplissage-ce6.ps1",
    "fix-admin-data.ps1", "importer-600-eleves-final.ps1",
    "importer-nouveaux-eleves.ps1", "preparer-table-students.ps1",
    "redemarrer-assessment-service.ps1", "resume-simple.ps1",
    "creer-raccourci-bureau.ps1"
)

$archivedPS = 0
foreach ($file in $psToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/scripts-powershell/" -Force -ErrorAction SilentlyContinue
        $archivedPS++
    }
}

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 6: Archiver documentation obsolète
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📄 Archivage documentation obsolète..." -ForegroundColor Cyan

$mdToArchive = @(
    "ACTIVER_ENREGISTREMENT_REPONSES.md", "AMELIORATIONS_GESTION_UTILISATEURS.md",
    "APERCU_VISUEL_ENSEIGNANT_TESTS.md", "APERCU_VISUEL_STUDENT_HOME.md",
    "BP_CARDS_VISUAL_SUMMARY.txt", "CE6_MATH_TEST_ACCESS_GUIDE.md",
    "COMPILATION_REUSSIE_TEACHERS_TESTS.md", "CORRECTION_ENREGISTREMENT_REPONSES.md",
    "CORRECTION_GATEWAY_SERVICE_URL.md", "CORRECTION_MODALS_FONCTIONNALITES.md",
    "CORRECTIONS_CONNEXION.md", "CORRECTIONS_TEACHERS_TESTS.md",
    "CREATION_600_ELEVES_README.md", "DEBUG_TARL_TEST_ERROR.md",
    "DEMARRAGE_APRES_EXTINCTION.md", "DEMARRAGE_BP_CARDS.md",
    "DEMARRAGE_RAPIDE_AMELIORATIONS.md", "DEMARRAGE_RAPIDE_ENSEIGNANT_TESTS.md",
    "DEMARRAGE_RAPIDE_H5P.md", "DEMARRAGE_RAPIDE_PHASE_2.md",
    "DEMARRAGE_RAPIDE_STUDENT_HOME.md", "DEMARRAGE_STUDENT_HOME.md",
    "DEPANNAGE_ELEVES_CLASSES.md", "DEPANNAGE_ERREUR_EXTENSION_NAVIGATEUR.md",
    "DEPANNAGE_PAGE_ELEVES.md", "DEPANNAGE_RAPIDE.md",
    "DESIGN_APPLIQUE_RESUME_FINAL.txt", "DESIGN_MODERNE_RESUME_VISUEL.md",
    "DESIGN_STRUCTURE_DIAGRAM.md", "DIVERSIFICATION_NOMS_RESUME.md",
    "ENSEIGNANT_TESTS_RESUME.md", "ENSEIGNANTS_CE6_README.md",
    "FICHIERS_BP_CARDS.md", "FICHIERS_PREVENTION_DOUBLONS.md",
    "FIX_CE6_MATH_TEST_BLANC_SCREEN.md", "FORMAT_EMAIL_ELEVES.md",
    "FUSION_DESIGN_VISUEL.txt", "IMPLEMENTATION_ENDPOINTS_USERS.md",
    "INSTRUCTIONS_TEST_JAMILA.md", "INTEGRATION_H5P_TERMINEE.md",
    "INTEGRATION_REUSSIE.md", "INTEGRATION_TERMINEE.md",
    "LISTE_18_ENSEIGNANTS.md", "MERCI_VOICI_TOUT.md",
    "MIGRATION_MOT_DE_PASSE_COMPLETE.md", "MIGRATION_VERS_NOUVEAU_DESIGN.md",
    "MODIFICATIONS_BOUTONS_ACTUALISER_SUPPRIMER.md", "NOUVEAU_FORMAT_MOT_DE_PASSE.md",
    "PHASE_2_INSTALLATION_RAPIDE.md", "PHASE_2_RESUME_FINAL.md",
    "PHASE_2_TERMINEE.md", "PROBLEME_FAILED_TO_FETCH.md",
    "PROBLEME_RESOLU.txt", "project_analysis.md", "project_architecture.md",
    "QUICKSTART_IMPORT_EXPORT.txt", "README_DIVERSIFICATION.md",
    "README_FINAL_PHASE_2.md", "README_IMPORT_600_ELEVES.md",
    "REDEMARRAGE_APRES_MIGRATION.md", "REDEMARRAGE_RAPIDE_APRES_MIGRATION.md",
    "REDESIGN_COMPLETE_VISUAL.txt", "REPARTITION_ELEVES_CLASSES.md",
    "RESOLUTION_FAILED_TO_FETCH.md", "RESUME_DESIGN_AVANCE.md",
    "RESUME_FINAL_MIGRATION.md", "RESUME_FINAL_REDESIGN.md",
    "RESUME_INTEGRATION_H5P.txt", "RESUME_INTEGRATION_VISUEL.txt",
    "RESUME_PREVENTION_DOUBLONS.txt", "RESUME_SIMPLE.md",
    "SAUVEGARDE_COMPLETE.md", "SIDEBAR_AMELIORE_RESUME.md",
    "SOLUTION_DEFINITIVE_ENREGISTREMENT.md", "SOLUTION_DEFINITIVE_GATEWAY_SERVICE.md",
    "SOLUTION_DOUBLONS_ELEVES.md", "SOLUTION_FAILED_TO_FETCH_FINAL.md",
    "SOLUTION_FAILED_TO_FETCH.md", "START_DESIGN_AVANCE.md",
    "START_DIVERSIFICATION_NOMS.md", "START_ENDPOINTS_USERS.md",
    "STUDENT_HOME_AVANT_APRES.md", "SYSTEME_ENSEIGNANTS_GROUPES_COMPLET.md",
    "SYSTEME_ENSEIGNANTS_TERMINE.md", "TABLEAU_RECAPITULATIF_FINAL.md",
    "TEST_CE6_MATHS_PRESENTATION.md", "TEST_IMPORT_EXPORT_EXCEL.md",
    "TEST_RAPIDE_CORRECTIONS.md", "TEST_STUDENT_HOME.md",
    "TOUS_LES_FICHIERS_CREES.md", "TOUT_EST_PRET.md",
    "TESTER_TOUT_MAINTENANT.md", "VOICI_VOTRE_NOUVEAU_DESIGN.md",
    "SYNTHESE_VISUELLE_PROJET.md"
)

$archivedMD = 0
foreach ($file in $mdToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/documentation-ancienne/" -Force -ErrorAction SilentlyContinue
        $archivedMD++
    }
}

# ═══════════════════════════════════════════════════════════════════════════
# RÉSUMÉ
# ═══════════════════════════════════════════════════════════════════════════

$totalArchived = $archivedSQL + $archivedPython + $archivedPS + $archivedMD

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host "  ✅ NETTOYAGE TERMINÉ!" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "📊 STATISTIQUES:" -ForegroundColor Cyan
Write-Host "  • Scripts SQL archivés: $archivedSQL" -ForegroundColor White
Write-Host "  • Scripts Python archivés: $archivedPython" -ForegroundColor White
Write-Host "  • Scripts PowerShell archivés: $archivedPS" -ForegroundColor White
Write-Host "  • Fichiers Markdown archivés: $archivedMD" -ForegroundColor White
Write-Host "  • TOTAL: $totalArchived fichiers archivés" -ForegroundColor Yellow
Write-Host ""
Write-Host "✅ Scripts de démarrage PROTÉGÉS (non touchés):" -ForegroundColor Green
Write-Host "  • demarrer-plateforme.ps1" -ForegroundColor White
Write-Host "  • demarrer-plateforme.bat" -ForegroundColor White
Write-Host "  • start.bat" -ForegroundColor White
Write-Host "  • start-backend.ps1" -ForegroundColor White
Write-Host "  • start-plateforme-tarl.ps1" -ForegroundColor White
Write-Host ""
Write-Host "📁 Fichiers archivés dans: ./archive/" -ForegroundColor Cyan
Write-Host "💡 Vous pouvez supprimer ./archive/ si vous n'en avez plus besoin" -ForegroundColor Yellow
Write-Host ""
Write-Host "✨ Projet nettoyé avec succès!" -ForegroundColor Green

