@echo off
REM Script pour initialiser la table des classes dans PostgreSQL

echo ========================================
echo   Initialisation de la table classes
echo ========================================
echo.

REM Configuration de la connexion PostgreSQL
set PGHOST=localhost
set PGPORT=5432
set PGUSER=tarl_user
set PGPASSWORD=tarl_password
set PGDATABASE=tarl_users

echo Connexion à la base de données tarl_users...
echo.

REM Exécuter le script SQL pour créer les tables des classes
psql -h %PGHOST% -p %PGPORT% -U %PGUSER% -d %PGDATABASE% -f classes-schema.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   Tables créées avec succès!
    echo   - classes
    echo   - class_students
    echo   - 24 classes initialisées (CE1-CE6)
    echo ========================================
) else (
    echo.
    echo ========================================
    echo   ERREUR lors de la création des tables
    echo ========================================
)

echo.
pause

