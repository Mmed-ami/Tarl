@echo off
echo ========================================
echo Import des Tests CE6 - Mathematiques
echo ========================================
echo.

echo Cet script va importer:
echo - 1 test de positionnement CE6 Maths
echo - 6 objectifs pedagogiques  
echo - 20 questions
echo.

echo Assurez-vous que PostgreSQL est demarre!
pause

echo.
echo Import en cours...
echo.

psql -U postgres -d tarl_assessments -f import_tests_ce6_maths.sql

if errorlevel 1 (
    echo.
    echo ERREUR: L'import a echoue.
    echo.
    echo Solutions possibles:
    echo 1. Verifiez que PostgreSQL est demarre
    echo 2. Verifiez que la base tarl_assessments existe
    echo 3. Verifiez le mot de passe PostgreSQL
    echo.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Import termine avec succes!
echo ========================================
echo.

pause

