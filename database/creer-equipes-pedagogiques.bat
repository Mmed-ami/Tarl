@echo off
REM ================================================================
REM SCRIPT DE CRÉATION DES ÉQUIPES PÉDAGOGIQUES
REM Crée la table level_teams et affecte les 18 enseignants
REM ================================================================

echo.
echo ========================================
echo CREATION DES EQUIPES PEDAGOGIQUES
echo ========================================
echo.

REM Vérifier si PostgreSQL est démarré
docker ps | findstr tarl_postgres >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERREUR] Le conteneur PostgreSQL n'est pas demarré
    echo.
    echo Demarrage du conteneur PostgreSQL...
    docker-compose up -d postgres
    timeout /t 5 /nobreak >nul
    echo PostgreSQL demarre !
    echo.
)

echo [INFO] Connexion a la base de donnees tarl_users...
echo.

REM Exécuter le script SQL
docker exec -i tarl_postgres psql -U postgres -d tarl_users < add-level-teams-table.sql

if %errorlevel% equ 0 (
    echo.
    echo ========================================
    echo ✓ CREATION REUSSIE !
    echo ========================================
    echo.
    echo Les equipes pedagogiques ont ete creees :
    echo - 6 equipes (CE1 a CE6)
    echo - 3 enseignants par equipe (Maths, Francais, Arabe)
    echo - 2 vues SQL pour consultation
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

