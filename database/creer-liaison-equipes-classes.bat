@echo off
REM ================================================================
REM CRÉATION DE LA LIAISON ÉQUIPES ↔ CLASSES
REM Ajoute une FK directe entre classes et level_teams
REM ================================================================

echo.
echo ========================================
echo LIAISON EQUIPES - CLASSES
echo ========================================
echo.

REM Vérifier si PostgreSQL est démarré
docker ps | findstr tarl_postgres >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERREUR] Le conteneur PostgreSQL n'est pas demarre
    echo.
    echo Veuillez demarrer PostgreSQL avec:
    echo   docker-compose up -d postgres
    echo.
    pause
    exit /b 1
)

echo [INFO] Connexion a la base de donnees tarl_users...
echo.

REM Exécuter le script SQL
docker exec -i tarl_postgres psql -U postgres -d tarl_users < add-liaison-equipes-classes.sql

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo ✓ LIAISON CREEE AVEC SUCCES !
    echo ========================================
    echo.
    echo La liaison entre equipes et classes est maintenant operationnelle :
    echo - Colonne level_team_id ajoutee dans classes
    echo - Foreign Key creee vers level_teams
    echo - Trigger de synchronisation automatique cree
    echo - Vues enrichies creees
    echo.
) else (
    echo.
    echo ========================================
    echo ✗ ERREUR LORS DE LA CREATION
    echo ========================================
    echo.
    echo Verifiez les logs ci-dessus pour plus de details
    echo.
)

pause

