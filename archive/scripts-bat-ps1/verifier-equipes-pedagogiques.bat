@echo off
REM ================================================================
REM VERIFICATION DES ÉQUIPES PÉDAGOGIQUES
REM Vérifie si la table level_teams existe et affiche les données
REM ================================================================

echo.
echo ========================================
echo VERIFICATION DES EQUIPES PEDAGOGIQUES
echo ========================================
echo.

REM Vérifier si PostgreSQL est démarré
docker ps | findstr tarl_postgres >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERREUR] Le conteneur PostgreSQL n'est pas demarré
    echo.
    echo Veuillez demarrer PostgreSQL avec:
    echo   docker-compose up -d postgres
    echo.
    pause
    exit /b 1
)

echo [1/3] Verification de l'existence de la table...
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "\d level_teams" 2>nul
if %errorlevel% neq 0 (
    echo.
    echo [RESULTAT] ❌ La table level_teams N'EXISTE PAS
    echo.
    echo Pour la creer, executez:
    echo   cd database
    echo   creer-equipes-pedagogiques.bat
    echo.
    pause
    exit /b 1
)

echo.
echo [RESULTAT] ✓ La table level_teams existe
echo.

echo [2/3] Comptage des equipes...
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT COUNT(*) as \"Nombre d'equipes\" FROM level_teams;"

echo.
echo [3/3] Affichage des equipes par niveau...
echo.

docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT niveau as \"Niveau\", nombre_classes as \"Classes\", nombre_eleves_total as \"Eleves\", prof_maths as \"Prof Maths\", prof_francais as \"Prof Francais\", prof_arabe as \"Prof Arabe\" FROM view_team_summary ORDER BY niveau;"

echo.
echo ========================================
echo VERIFICATION TERMINEE
echo ========================================
echo.

pause

