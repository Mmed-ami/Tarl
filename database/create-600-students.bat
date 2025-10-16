@echo off
REM Script pour créer 600 élèves dans la base de données PostgreSQL

echo ========================================
echo   CREATION DE 600 ELEVES - TARL
echo ========================================
echo.

REM Configuration PostgreSQL
set PGHOST=localhost
set PGPORT=5432
set PGUSER=tarl_user
set PGPASSWORD=tarl_password
set PGDATABASE=tarl_users

echo [1/3] Connexion à la base de données...
echo.

REM Vérifier la connexion
psql -h %PGHOST% -p %PGPORT% -U %PGUSER% -d %PGDATABASE% -c "SELECT version();" > nul 2>&1

if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Impossible de se connecter à PostgreSQL
    echo Verifiez que:
    echo   - PostgreSQL est demarré
    echo   - Les credentials sont corrects
    echo   - La base de donnees tarl_users existe
    pause
    exit /b 1
)

echo ✓ Connexion reussie
echo.

echo [2/3] Creation de 600 eleves en cours...
echo Cela peut prendre 30-60 secondes...
echo.

REM Exécuter le script SQL
psql -h %PGHOST% -p %PGPORT% -U %PGUSER% -d %PGDATABASE% -f create-600-students.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   ✅ SUCCESS!
    echo ========================================
    echo.
    echo 600 eleves ont ete crees avec succes!
    echo.
    echo Prochaines etapes:
    echo 1. Ouvrir: http://localhost:3001/admin/classes
    echo 2. Cliquer sur "Repartir les eleves"
    echo 3. Verifier la repartition dans chaque classe
    echo.
) else (
    echo.
    echo ========================================
    echo   ❌ ERREUR
    echo ========================================
    echo.
    echo Une erreur s'est produite lors de la creation
    echo.
)

echo ========================================
pause

