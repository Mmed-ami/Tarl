# ═══════════════════════════════════════════════════════════════════════════
# SCRIPT DE NETTOYAGE COMPLET DU PROJET PLATEFORME TARL
# ═══════════════════════════════════════════════════════════════════════════
# Ce script nettoie et organise le projet en:
# 1. Supprimant les fichiers temporaires et backups
# 2. Déplaçant les fichiers obsolètes dans un dossier archive
# 3. Organisant les scripts dans des sous-dossiers
# 4. Gardant uniquement les fichiers essentiels à la racine
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  NETTOYAGE DU PROJET PLATEFORME TARL" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Vérifier qu'on est dans le bon répertoire
if (-not (Test-Path "docker-compose.yml")) {
    Write-Host "❌ Erreur: Vous devez exécuter ce script depuis la racine du projet!" -ForegroundColor Red
    exit 1
}

Write-Host "📂 Répertoire courant: $PWD" -ForegroundColor Yellow
Write-Host ""
Write-Host "⚠️  ATTENTION: Ce script va nettoyer et réorganiser le projet." -ForegroundColor Yellow
Write-Host "⚠️  Les fichiers obsolètes seront déplacés dans ./archive/" -ForegroundColor Yellow
Write-Host ""

$confirmation = Read-Host "Voulez-vous continuer? (oui/non)"
if ($confirmation -ne "oui") {
    Write-Host "❌ Nettoyage annulé." -ForegroundColor Red
    exit 0
}

Write-Host ""
Write-Host "🧹 Démarrage du nettoyage..." -ForegroundColor Green
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 1: Créer les dossiers d'organisation
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📁 Phase 1: Création de la structure de dossiers..." -ForegroundColor Cyan

$folders = @(
    "archive",
    "archive/scripts-sql",
    "archive/scripts-python",
    "archive/scripts-powershell",
    "archive/documentation-ancienne",
    "scripts",
    "scripts/sql",
    "scripts/python",
    "scripts/powershell",
    "scripts/batch"
)

foreach ($folder in $folders) {
    if (-not (Test-Path $folder)) {
        New-Item -ItemType Directory -Path $folder -Force | Out-Null
        Write-Host "  ✓ Créé: $folder" -ForegroundColor Green
    }
}

Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 2: Supprimer fichiers backup et temporaires
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "🗑️  Phase 2: Suppression des fichiers temporaires..." -ForegroundColor Cyan

$filesToDelete = @(
    "*.backup",
    "*.tmp",
    "*.old",
    "*~",
    "Thumbs.db",
    ".DS_Store"
)

$deletedCount = 0
foreach ($pattern in $filesToDelete) {
    $files = Get-ChildItem -Path . -Filter $pattern -Recurse -ErrorAction SilentlyContinue
    foreach ($file in $files) {
        # Ignorer node_modules et target
        if ($file.FullName -notmatch "node_modules" -and $file.FullName -notmatch "target") {
            Remove-Item $file.FullName -Force
            Write-Host "  ✓ Supprimé: $($file.Name)" -ForegroundColor Yellow
            $deletedCount++
        }
    }
}

Write-Host "  ℹ️  Total supprimé: $deletedCount fichiers" -ForegroundColor Gray
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 3: Archiver les scripts SQL dupliqués
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📦 Phase 3: Archivage des scripts SQL dupliqués..." -ForegroundColor Cyan

$sqlToArchive = @(
    "add_1000_students_complete.ps1",
    "add_1000_students_final_complete.sql",
    "add_1000_students_final.sql",
    "add_final_818_students.sql",
    "add_remaining_818_students.sql",
    "add_remaining_students.sql",
    "add_simple_students.sql",
    "add_students_batch2.sql",
    "add_students_simple.ps1",
    "add_students.sql",
    "batch_students.sql",
    "insert_students_batch1.sql",
    "create_600_students_auto_id.sql",
    "create_600_students_complete.sql",
    "create_600_students_final.sql",
    "create_600_students.sql",
    "create-600-students-fixed.sql",
    "create_1000_unique_moroccan_students.sql",
    "add_missing_columns.sql",
    "corriger-etudiants-null.sql",
    "mettre-a-jour-mots-de-passe.sql",
    "remplacer_600_eleves.sql",
    "remplir-reponses-ce6-fixed.sql",
    "remplir-reponses-ce6.sql",
    "remplir-toutes-tables-ce6-correct.sql",
    "remplir-toutes-tables-ce6.sql"
)

$archivedSQL = 0
foreach ($file in $sqlToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/scripts-sql/" -Force
        Write-Host "  ✓ Archivé: $file" -ForegroundColor Green
        $archivedSQL++
    }
}

Write-Host "  ℹ️  Total archivé: $archivedSQL scripts SQL" -ForegroundColor Gray
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 4: Archiver les scripts Python dupliqués
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "🐍 Phase 4: Archivage des scripts Python dupliqués..." -ForegroundColor Cyan

$pythonToArchive = @(
    "create_1000_unique_students.py",
    "generate_1000_final.py",
    "generate_1000_students.py",
    "generate_600_students_auto_id.py",
    "generate_600_students_complete.py",
    "generate_600_students_final.py",
    "generate_600_students.py",
    "generate_final_students.py",
    "generate_remaining_students.py",
    "create_600_students_simple.py",
    "remplacer_600_eleves.py",
    "diversify_last_names.py"
)

$archivedPython = 0
foreach ($file in $pythonToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/scripts-python/" -Force
        Write-Host "  ✓ Archivé: $file" -ForegroundColor Green
        $archivedPython++
    }
}

Write-Host "  ℹ️  Total archivé: $archivedPython scripts Python" -ForegroundColor Gray
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 5: Archiver les scripts PowerShell obsolètes
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "💻 Phase 5: Archivage des scripts PowerShell obsolètes..." -ForegroundColor Cyan

# ⚠️ SCRIPTS DE DÉMARRAGE PROTÉGÉS - NE PAS ARCHIVER
# - demarrer-plateforme.ps1
# - demarrer-plateforme.bat
# - start.bat
# - start-backend.ps1
# - start-plateforme-tarl.ps1
# - start-plateforme-tarl.bat
# - start-plateforme-tarl-fixed.ps1
# - demarrage-simple.bat
# - cleanup.ps1, cleanup.bat, cleanup.sh

$psToArchive = @(
    "add-students.ps1",
    "afficher-resume-final.ps1",
    "afficher-resume-prevention-doublons.ps1",
    "appliquer-diversification-fix.ps1",
    "appliquer-diversification-maintenant.ps1",
    "diversification-complete.ps1",
    "executer-600-students-docker.ps1",
    "executer-600-students-fixed.ps1",
    "executer-diversification-now.bat",
    "executer-diversification.bat",
    "executer-diversification.ps1",
    "executer-remplissage-ce6.ps1",
    "fix-admin-data.ps1",
    "importer-600-eleves-final.ps1",
    "importer-nouveaux-eleves.ps1",
    "preparer-table-students.ps1",
    "redemarrer-assessment-service.ps1",
    "resume-simple.ps1",
    "creer-raccourci-bureau.ps1"
)

$archivedPS = 0
foreach ($file in $psToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/scripts-powershell/" -Force
        Write-Host "  ✓ Archivé: $file" -ForegroundColor Green
        $archivedPS++
    }
}

Write-Host "  ℹ️  Total archivé: $archivedPS scripts PowerShell" -ForegroundColor Gray
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 6: Archiver fichiers Markdown obsolètes
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📄 Phase 6: Archivage de la documentation obsolète..." -ForegroundColor Cyan

$mdToArchive = @(
    "ACTIVER_ENREGISTREMENT_REPONSES.md",
    "AMELIORATIONS_GESTION_UTILISATEURS.md",
    "APERCU_VISUEL_ENSEIGNANT_TESTS.md",
    "APERCU_VISUEL_STUDENT_HOME.md",
    "BP_CARDS_VISUAL_SUMMARY.txt",
    "CE6_MATH_TEST_ACCESS_GUIDE.md",
    "COMPILATION_REUSSIE_TEACHERS_TESTS.md",
    "CORRECTION_ENREGISTREMENT_REPONSES.md",
    "CORRECTION_GATEWAY_SERVICE_URL.md",
    "CORRECTION_MODALS_FONCTIONNALITES.md",
    "CORRECTIONS_CONNEXION.md",
    "CORRECTIONS_TEACHERS_TESTS.md",
    "CREATION_600_ELEVES_README.md",
    "DEBUG_TARL_TEST_ERROR.md",
    "DEMARRAGE_APRES_EXTINCTION.md",
    "DEMARRAGE_BP_CARDS.md",
    "DEMARRAGE_RAPIDE_AMELIORATIONS.md",
    "DEMARRAGE_RAPIDE_ENSEIGNANT_TESTS.md",
    "DEMARRAGE_RAPIDE_H5P.md",
    "DEMARRAGE_RAPIDE_PHASE_2.md",
    "DEMARRAGE_RAPIDE_STUDENT_HOME.md",
    "DEMARRAGE_STUDENT_HOME.md",
    "DEPANNAGE_ELEVES_CLASSES.md",
    "DEPANNAGE_ERREUR_EXTENSION_NAVIGATEUR.md",
    "DEPANNAGE_PAGE_ELEVES.md",
    "DEPANNAGE_RAPIDE.md",
    "DESIGN_APPLIQUE_RESUME_FINAL.txt",
    "DESIGN_MODERNE_RESUME_VISUEL.md",
    "DESIGN_STRUCTURE_DIAGRAM.md",
    "DIVERSIFICATION_NOMS_RESUME.md",
    "ENSEIGNANT_TESTS_RESUME.md",
    "ENSEIGNANTS_CE6_README.md",
    "FICHIERS_BP_CARDS.md",
    "FICHIERS_PREVENTION_DOUBLONS.md",
    "FIX_CE6_MATH_TEST_BLANC_SCREEN.md",
    "FORMAT_EMAIL_ELEVES.md",
    "FUSION_DESIGN_VISUEL.txt",
    "IMPLEMENTATION_ENDPOINTS_USERS.md",
    "INSTRUCTIONS_TEST_JAMILA.md",
    "INTEGRATION_H5P_TERMINEE.md",
    "INTEGRATION_REUSSIE.md",
    "INTEGRATION_TERMINEE.md",
    "LISTE_18_ENSEIGNANTS.md",
    "MERCI_VOICI_TOUT.md",
    "MIGRATION_MOT_DE_PASSE_COMPLETE.md",
    "MIGRATION_VERS_NOUVEAU_DESIGN.md",
    "MODIFICATIONS_BOUTONS_ACTUALISER_SUPPRIMER.md",
    "NOUVEAU_FORMAT_MOT_DE_PASSE.md",
    "PHASE_2_INSTALLATION_RAPIDE.md",
    "PHASE_2_RESUME_FINAL.md",
    "PHASE_2_TERMINEE.md",
    "PROBLEME_FAILED_TO_FETCH.md",
    "PROBLEME_RESOLU.txt",
    "project_analysis.md",
    "project_architecture.md",
    "QUICKSTART_IMPORT_EXPORT.txt",
    "README_DIVERSIFICATION.md",
    "README_FINAL_PHASE_2.md",
    "README_IMPORT_600_ELEVES.md",
    "REDEMARRAGE_APRES_MIGRATION.md",
    "REDEMARRAGE_RAPIDE_APRES_MIGRATION.md",
    "REDESIGN_COMPLETE_VISUAL.txt",
    "REPARTITION_ELEVES_CLASSES.md",
    "RESOLUTION_FAILED_TO_FETCH.md",
    "RESUME_DESIGN_AVANCE.md",
    "RESUME_FINAL_MIGRATION.md",
    "RESUME_FINAL_REDESIGN.md",
    "RESUME_INTEGRATION_H5P.txt",
    "RESUME_INTEGRATION_VISUEL.txt",
    "RESUME_PREVENTION_DOUBLONS.txt",
    "RESUME_SIMPLE.md",
    "SAUVEGARDE_COMPLETE.md",
    "SIDEBAR_AMELIORE_RESUME.md",
    "SOLUTION_DEFINITIVE_ENREGISTREMENT.md",
    "SOLUTION_DEFINITIVE_GATEWAY_SERVICE.md",
    "SOLUTION_DOUBLONS_ELEVES.md",
    "SOLUTION_FAILED_TO_FETCH_FINAL.md",
    "SOLUTION_FAILED_TO_FETCH.md",
    "START_DESIGN_AVANCE.md",
    "START_DIVERSIFICATION_NOMS.md",
    "START_ENDPOINTS_USERS.md",
    "STUDENT_HOME_AVANT_APRES.md",
    "SYSTEME_ENSEIGNANTS_GROUPES_COMPLET.md",
    "SYSTEME_ENSEIGNANTS_TERMINE.md",
    "TABLEAU_RECAPITULATIF_FINAL.md",
    "TEST_CE6_MATHS_PRESENTATION.md",
    "TEST_IMPORT_EXPORT_EXCEL.md",
    "TEST_RAPIDE_CORRECTIONS.md",
    "TEST_STUDENT_HOME.md",
    "TOUS_LES_FICHIERS_CREES.md",
    "TOUT_EST_PRET.md",
    "TESTER_TOUT_MAINTENANT.md",
    "VOICI_VOTRE_NOUVEAU_DESIGN.md",
    "SYNTHESE_VISUELLE_PROJET.md"
)

$archivedMD = 0
foreach ($file in $mdToArchive) {
    if (Test-Path $file) {
        Move-Item $file "archive/documentation-ancienne/" -Force
        Write-Host "  ✓ Archivé: $file" -ForegroundColor Green
        $archivedMD++
    }
}

Write-Host "  ℹ️  Total archivé: $archivedMD fichiers markdown" -ForegroundColor Gray
Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 7: Organiser les scripts restants
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📂 Phase 7: Organisation des scripts restants..." -ForegroundColor Cyan

# Scripts SQL à garder et organiser
$sqlToKeep = @{
    "create-admin-user.sql" = "scripts/sql/"
    "create-18-teachers-VRAIS-NOMS.sql" = "scripts/sql/"
    "create-18-teachers-WITH-GROUPS.sql" = "scripts/sql/"
    "create-18-teachers.sql" = "scripts/sql/"
    "create-600-students-docker.sql" = "scripts/sql/"
    "ajouter-50-nouveaux-eleves.sql" = "scripts/sql/"
    "diversifier-noms-etudiants.sql" = "scripts/sql/"
    "fix-admin-data.sql" = "scripts/sql/"
    "DATABASE_SCHEMA.sql" = "." # Garder à la racine
}

foreach ($file in $sqlToKeep.Keys) {
    if (Test-Path $file) {
        $destination = $sqlToKeep[$file]
        if ($destination -ne ".") {
            Copy-Item $file $destination -Force
            Write-Host "  ✓ Copié: $file → $destination" -ForegroundColor Green
        }
    }
}

# Scripts PowerShell à garder
$psToKeep = @{
    # Scripts de démarrage - GARDER À LA RACINE ⭐
    "demarrer-plateforme.ps1" = "."
    "start-backend.ps1" = "."
    "start-plateforme-tarl.ps1" = "."
    "start-plateforme-tarl-fixed.ps1" = "."
    
    # Scripts utilitaires
    "cleanup.ps1" = "scripts/powershell/"
    "afficher-etudiants.ps1" = "scripts/powershell/"
    "afficher-reponses-etudiants.ps1" = "scripts/powershell/"
    "afficher-users.ps1" = "scripts/powershell/"
    "diagnostic-connexion.ps1" = "scripts/powershell/"
    "executer-600-students.ps1" = "scripts/powershell/"
    "executer-import-test-ce6-maths.ps1" = "scripts/powershell/"
    "exporter-utilisateurs-excel.ps1" = "scripts/powershell/"
    "importer-600-eleves.ps1" = "scripts/powershell/"
    "importer-utilisateurs-excel.ps1" = "scripts/powershell/"
    "import-test-ce6-maths.ps1" = "scripts/powershell/"
    "init-placement-tests.ps1" = "scripts/powershell/"
    "install-h5p-dependencies.ps1" = "scripts/powershell/"
    "installer-enseignants-et-groupes.ps1" = "scripts/powershell/"
}

foreach ($file in $psToKeep.Keys) {
    if (Test-Path $file) {
        $destination = $psToKeep[$file]
        if ($destination -ne ".") {
            Copy-Item $file $destination -Force
            Write-Host "  ✓ Copié: $file → $destination" -ForegroundColor Green
        }
    }
}

# Scripts Python à garder
if (Test-Path "algorithmes_ia.py") {
    Copy-Item "algorithmes_ia.py" "scripts/python/" -Force
    Write-Host "  ✓ Copié: algorithmes_ia.py → scripts/python/" -ForegroundColor Green
}

Write-Host ""

# ═══════════════════════════════════════════════════════════════════════════
# PHASE 8: Résumé et statistiques
# ═══════════════════════════════════════════════════════════════════════════

Write-Host "📊 Phase 8: Génération du rapport de nettoyage..." -ForegroundColor Cyan

$totalArchived = $deletedCount + $archivedSQL + $archivedPython + $archivedPS + $archivedMD

Write-Host ""
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host "  ✅ NETTOYAGE TERMINÉ AVEC SUCCÈS!" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════════════════════════" -ForegroundColor Green
Write-Host ""
Write-Host "📊 STATISTIQUES:" -ForegroundColor Cyan
Write-Host "  • Fichiers temporaires supprimés: $deletedCount" -ForegroundColor White
Write-Host "  • Scripts SQL archivés: $archivedSQL" -ForegroundColor White
Write-Host "  • Scripts Python archivés: $archivedPython" -ForegroundColor White
Write-Host "  • Scripts PowerShell archivés: $archivedPS" -ForegroundColor White
Write-Host "  • Fichiers Markdown archivés: $archivedMD" -ForegroundColor White
Write-Host "  • TOTAL: $totalArchived fichiers traités" -ForegroundColor Yellow
Write-Host ""
Write-Host "📁 NOUVELLE STRUCTURE:" -ForegroundColor Cyan
Write-Host "  • archive/ - Fichiers obsolètes conservés" -ForegroundColor White
Write-Host "  • scripts/ - Scripts organisés par type" -ForegroundColor White
Write-Host "  • Racine - Fichiers essentiels uniquement" -ForegroundColor White
Write-Host ""
Write-Host "💡 PROCHAINES ÉTAPES:" -ForegroundColor Cyan
Write-Host "  1. Vérifier que tout fonctionne: ./demarrer-plateforme.ps1" -ForegroundColor White
Write-Host "  2. Consulter: PROJET_NETTOYE.md pour détails" -ForegroundColor White
Write-Host "  3. Supprimer ./archive/ si vous n'en avez plus besoin" -ForegroundColor White
Write-Host ""
Write-Host "✨ Projet nettoyé et organisé!" -ForegroundColor Green

