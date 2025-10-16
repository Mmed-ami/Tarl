@echo off
REM Script Batch pour initialiser les tables des groupes TARL
REM Author: TARL Platform Team
REM Date: 2025-10-09

echo ========================================
echo   Initialisation des Groupes TARL
echo ========================================
echo.

REM Configuration de la base de données
set DB_HOST=localhost
set DB_PORT=5432
set DB_NAME=tarl_users
set DB_USER=tarl_user
set PGPASSWORD=tarl_password

echo Configuration:
echo   Host: %DB_HOST%
echo   Port: %DB_PORT%
echo   Database: %DB_NAME%
echo   User: %DB_USER%
echo.

echo 1. Verification de la connexion a PostgreSQL...
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -c "SELECT version();" >nul 2>&1
if %errorlevel% neq 0 (
    echo    X Erreur de connexion
    echo    Assurez-vous que PostgreSQL est demarre et accessible
    exit /b 1
)
echo    * Connexion reussie
echo.

echo 2. Creation des tables des groupes TARL...
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -f tarl-groups-schema.sql
if %errorlevel% neq 0 (
    echo    X Erreur lors de la creation des tables
    exit /b 1
)
echo    * Tables creees avec succes
echo.

echo 3. Verification des tables creees...
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'tarl_groups';" >nul
echo    * Table tarl_groups existe
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -t -c "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema = 'public' AND table_name = 'tarl_group_students';" >nul
echo    * Table tarl_group_students existe
echo.

echo 4. Statistiques des groupes TARL:
for /f %%i in ('psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -t -c "SELECT COUNT(*) FROM tarl_groups;"') do set GROUP_COUNT=%%i
echo    Groupes TARL: %GROUP_COUNT%

for /f %%i in ('psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -t -c "SELECT COUNT(*) FROM tarl_group_students;"') do set STUDENT_COUNT=%%i
echo    Eleves assignes: %STUDENT_COUNT%
echo.

echo ========================================
echo   * Initialisation terminee!
echo ========================================
echo.
echo Prochaines etapes:
echo 1. Les groupes TARL seront crees automatiquement apres les tests de positionnement
echo 2. Les enseignants pourront voir leurs groupes dans leur tableau de bord
echo 3. Les eleves seront assignes automatiquement selon leur niveau
echo.

pause

