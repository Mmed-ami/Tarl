@echo off
REM Script pour mettre à jour les emails des élèves

echo ===============================================
echo   MISE A JOUR DES EMAILS DES ELEVES
echo ===============================================
echo.

REM Configuration PostgreSQL
set PGHOST=localhost
set PGPORT=5432
set PGUSER=tarl_user
set PGPASSWORD=tarl_password
set PGDATABASE=tarl_users

echo [1/2] Verification de la connexion...
echo.

psql -h %PGHOST% -p %PGPORT% -U %PGUSER% -d %PGDATABASE% -c "SELECT 1;" > nul 2>&1

if %ERRORLEVEL% NEQ 0 (
    echo ERREUR: Impossible de se connecter a PostgreSQL
    pause
    exit /b 1
)

echo OK Connexion reussie
echo.

echo [2/2] Mise a jour des emails...
echo Format: nom-prenom.student@tarl.ma
echo.

psql -h %PGHOST% -p %PGPORT% -U %PGUSER% -d %PGDATABASE% -f update-emails-format.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ===============================================
    echo   OK SUCCESS!
    echo ===============================================
    echo.
    echo Tous les emails ont ete mis a jour!
    echo.
) else (
    echo.
    echo ERREUR lors de la mise a jour
    echo.
)

pause

