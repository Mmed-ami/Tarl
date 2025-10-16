@echo off
REM Script pour exécuter les tests du service assessment-service sur Windows
REM Usage: run-tests.bat [option]

setlocal enabledelayedexpansion

echo.
echo 🧪 Tests Assessment Service - Plateforme TARL
echo ==============================================
echo.

REM Vérifier si Maven est installé
where mvn >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo ❌ Maven n'est pas installé ou n'est pas dans le PATH
    exit /b 1
)

REM Obtenir l'option (par défaut: all)
set "OPTION=%1"
if "%OPTION%"=="" set "OPTION=all"

REM Traiter les options
if "%OPTION%"=="all" goto :run_all
if "%OPTION%"=="unit" goto :run_unit
if "%OPTION%"=="integration" goto :run_integration
if "%OPTION%"=="service" goto :run_service
if "%OPTION%"=="controller" goto :run_controller
if "%OPTION%"=="repository" goto :run_repository
if "%OPTION%"=="coverage" goto :run_coverage
if "%OPTION%"=="clean" goto :run_clean
if "%OPTION%"=="help" goto :show_help
goto :invalid_option

:run_all
echo ▶️  Exécution: Tous les tests
echo.
call mvn test
goto :end

:run_unit
echo ▶️  Exécution: Tests unitaires
echo.
call mvn test -Dtest=*Test,!*IntegrationTest
goto :end

:run_integration
echo ▶️  Exécution: Tests d'intégration
echo.
call mvn test -Dtest=*IntegrationTest
goto :end

:run_service
echo ▶️  Exécution: Tests des services
echo.
call mvn test -Dtest=*ServiceTest
goto :end

:run_controller
echo ▶️  Exécution: Tests des contrôleurs
echo.
call mvn test -Dtest=*ControllerTest
goto :end

:run_repository
echo ▶️  Exécution: Tests des repositories
echo.
call mvn test -Dtest=*RepositoryTest
goto :end

:run_coverage
echo 📊 Génération du rapport de couverture...
echo.
call mvn clean test jacoco:report
echo.
echo ✅ Rapport de couverture généré dans: target\site\jacoco\index.html
echo.
echo 🌐 Ouverture du rapport dans le navigateur...
start target\site\jacoco\index.html
goto :end

:run_clean
echo 🧹 Nettoyage...
call mvn clean
echo.
echo ▶️  Exécution: Tous les tests (après nettoyage)
echo.
call mvn test
goto :end

:show_help
echo Usage: run-tests.bat [option]
echo.
echo Options:
echo   all              Exécuter tous les tests (par défaut)
echo   unit             Exécuter uniquement les tests unitaires
echo   integration      Exécuter uniquement les tests d'intégration
echo   service          Exécuter les tests du service
echo   controller       Exécuter les tests des contrôleurs
echo   repository       Exécuter les tests des repositories
echo   coverage         Générer le rapport de couverture
echo   clean            Nettoyer et exécuter tous les tests
echo   help             Afficher cette aide
echo.
goto :end

:invalid_option
echo ❌ Option invalide: %OPTION%
echo.
goto :show_help

:end
if %ERRORLEVEL% equ 0 (
    echo.
    echo ✅ Tests terminés avec succès!
    echo 🎉 Terminé!
) else (
    echo.
    echo ❌ Des tests ont échoué!
    exit /b 1
)

