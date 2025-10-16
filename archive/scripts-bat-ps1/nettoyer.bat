@echo off
chcp 65001 >nul
echo ═══════════════════════════════════════════════════════════════
echo   NETTOYAGE DU PROJET PLATEFORME TARL
echo ═══════════════════════════════════════════════════════════════
echo.

echo 📁 Création des dossiers...
if not exist "archive" mkdir "archive"
if not exist "archive\scripts-sql" mkdir "archive\scripts-sql"
if not exist "archive\scripts-python" mkdir "archive\scripts-python"
if not exist "archive\scripts-powershell" mkdir "archive\scripts-powershell"
if not exist "archive\documentation-ancienne" mkdir "archive\documentation-ancienne"
echo ✓ Dossiers créés
echo.

echo 📦 Archivage scripts SQL...
set sql_count=0
for %%f in (add_1000_students*.sql add_final_818_students.sql add_remaining*.sql add_simple_students.sql add_students*.sql batch_students.sql insert_students_batch1.sql create_600_students*.sql create_1000_unique_moroccan_students.sql add_missing_columns.sql corriger-etudiants-null.sql mettre-a-jour-mots-de-passe.sql remplacer_600_eleves.sql remplir-reponses-ce6*.sql remplir-toutes-tables-ce6*.sql) do (
    if exist "%%f" (
        move /Y "%%f" "archive\scripts-sql\" >nul 2>&1
        set /a sql_count+=1
    )
)
echo ✓ Scripts SQL archivés
echo.

echo 🐍 Archivage scripts Python...
set py_count=0
for %%f in (create_1000_unique_students.py generate_1000*.py generate_600_students*.py generate_final_students.py generate_remaining_students.py create_600_students_simple.py remplacer_600_eleves.py diversify_last_names.py) do (
    if exist "%%f" (
        move /Y "%%f" "archive\scripts-python\" >nul 2>&1
        set /a py_count+=1
    )
)
echo ✓ Scripts Python archivés
echo.

echo 💻 Archivage scripts PowerShell obsolètes...
set ps_count=0
for %%f in (add-students.ps1 afficher-resume-final.ps1 afficher-resume-prevention-doublons.ps1 appliquer-diversification*.ps1 diversification-complete.ps1 executer-600-students-docker.ps1 executer-600-students-fixed.ps1 executer-diversification*.ps1 executer-remplissage-ce6.ps1 fix-admin-data.ps1 importer-600-eleves-final.ps1 importer-nouveaux-eleves.ps1 preparer-table-students.ps1 redemarrer-assessment-service.ps1 resume-simple.ps1 creer-raccourci-bureau.ps1) do (
    if exist "%%f" (
        move /Y "%%f" "archive\scripts-powershell\" >nul 2>&1
        set /a ps_count+=1
    )
)
echo ✓ Scripts PowerShell archivés
echo.

echo 📄 Archivage documentation obsolète...
set md_count=0
for %%f in (ACTIVER_ENREGISTREMENT_REPONSES.md AMELIORATIONS_GESTION_UTILISATEURS.md APERCU_VISUEL*.md BP_CARDS_VISUAL_SUMMARY.txt CE6_MATH_TEST_ACCESS_GUIDE.md COMPILATION_REUSSIE_TEACHERS_TESTS.md CORRECTION*.md CORRECTIONS*.md CREATION_600_ELEVES_README.md DEBUG_TARL_TEST_ERROR.md DEMARRAGE_APRES_EXTINCTION.md DEMARRAGE_BP_CARDS.md DEMARRAGE_RAPIDE_AMELIORATIONS.md DEMARRAGE_RAPIDE_ENSEIGNANT_TESTS.md DEMARRAGE_RAPIDE_H5P.md DEMARRAGE_RAPIDE_PHASE_2.md DEMARRAGE_RAPIDE_STUDENT_HOME.md DEMARRAGE_STUDENT_HOME.md DEPANNAGE*.md DESIGN_APPLIQUE_RESUME_FINAL.txt DESIGN_MODERNE_RESUME_VISUEL.md DESIGN_STRUCTURE_DIAGRAM.md DIVERSIFICATION_NOMS_RESUME.md ENSEIGNANT_TESTS_RESUME.md ENSEIGNANTS_CE6_README.md FICHIERS*.md FIX_CE6_MATH_TEST_BLANC_SCREEN.md FORMAT_EMAIL_ELEVES.md FUSION_DESIGN_VISUEL.txt IMPLEMENTATION_ENDPOINTS_USERS.md INSTRUCTIONS_TEST_JAMILA.md INTEGRATION_H5P_TERMINEE.md INTEGRATION_REUSSIE.md INTEGRATION_TERMINEE.md LISTE_18_ENSEIGNANTS.md MERCI_VOICI_TOUT.md MIGRATION*.md MODIFICATIONS_BOUTONS_ACTUALISER_SUPPRIMER.md NOUVEAU_FORMAT_MOT_DE_PASSE.md PHASE_2_INSTALLATION_RAPIDE.md PHASE_2_RESUME_FINAL.md PHASE_2_TERMINEE.md PROBLEME*.md PROBLEME_RESOLU.txt project_analysis.md project_architecture.md QUICKSTART_IMPORT_EXPORT.txt README_DIVERSIFICATION.md README_FINAL_PHASE_2.md README_IMPORT_600_ELEVES.md REDEMARRAGE*.md REDESIGN_COMPLETE_VISUAL.txt REPARTITION_ELEVES_CLASSES.md RESOLUTION_FAILED_TO_FETCH.md RESUME_DESIGN_AVANCE.md RESUME_FINAL_MIGRATION.md RESUME_FINAL_REDESIGN.md RESUME_INTEGRATION*.txt RESUME_PREVENTION_DOUBLONS.txt RESUME_SIMPLE.md SAUVEGARDE_COMPLETE.md SIDEBAR_AMELIORE_RESUME.md SOLUTION*.md START_DESIGN_AVANCE.md START_DIVERSIFICATION_NOMS.md START_ENDPOINTS_USERS.md STUDENT_HOME_AVANT_APRES.md SYSTEME_ENSEIGNANTS*.md TABLEAU_RECAPITULATIF_FINAL.md TEST_CE6_MATHS_PRESENTATION.md TEST_IMPORT_EXPORT_EXCEL.md TEST_RAPIDE_CORRECTIONS.md TEST_STUDENT_HOME.md TOUS_LES_FICHIERS_CREES.md TOUT_EST_PRET.md TESTER_TOUT_MAINTENANT.md VOICI_VOTRE_NOUVEAU_DESIGN.md SYNTHESE_VISUELLE_PROJET.md) do (
    if exist "%%f" (
        move /Y "%%f" "archive\documentation-ancienne\" >nul 2>&1
        set /a md_count+=1
    )
)
echo ✓ Documentation archivée
echo.

echo ═══════════════════════════════════════════════════════════════
echo   ✅ NETTOYAGE TERMINÉ!
echo ═══════════════════════════════════════════════════════════════
echo.
echo ✅ Scripts de démarrage PROTÉGÉS (non touchés):
echo   • demarrer-plateforme.ps1
echo   • demarrer-plateforme.bat
echo   • start.bat
echo   • start-backend.ps1
echo.
echo 📁 Fichiers archivés dans: .\archive\
echo 💡 Vous pouvez supprimer .\archive\ si vous n'en avez plus besoin
echo.
echo ✨ Projet nettoyé avec succès!
pause

