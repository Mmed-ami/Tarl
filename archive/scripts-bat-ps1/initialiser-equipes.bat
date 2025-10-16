@echo off
chcp 65001 > nul
echo ============================================
echo Initialisation des Équipes Pédagogiques
echo Plateforme TARL
echo ============================================
echo.

echo 📚 Ce script va créer/mettre à jour les équipes pédagogiques pour tous les niveaux (CE1-CE6)
echo.
echo ⚠️  Prérequis:
echo   - PostgreSQL doit être démarré
echo   - La base de données 'tarl_auth' doit exister
echo   - Les tables 'teachers' et 'users' doivent contenir des données
echo.

set PGPASSWORD=admin
set PGHOST=localhost
set PGPORT=5432
set PGUSER=postgres
set PGDATABASE=tarl_auth

echo 🔍 Vérification de la connexion à la base de données...
psql -U %PGUSER% -h %PGHOST% -p %PGPORT% -d %PGDATABASE% -c "SELECT version();" >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Erreur: Impossible de se connecter à la base de données
    echo.
    echo Vérifiez que:
    echo   1. PostgreSQL est démarré
    echo   2. La base de données 'tarl_auth' existe
    echo   3. Les identifiants sont corrects (user: postgres, password: admin)
    echo.
    pause
    exit /b 1
)
echo ✅ Connexion réussie
echo.

echo 📊 Vérification des enseignants dans la base...
psql -U %PGUSER% -h %PGHOST% -p %PGPORT% -d %PGDATABASE% -c "SELECT COUNT(*) as total_enseignants FROM teachers;" -t
if %errorlevel% neq 0 (
    echo ❌ Erreur: Table 'teachers' introuvable ou vide
    echo.
    echo Veuillez d'abord créer les enseignants avec:
    echo   psql -U postgres -d tarl_auth -f creer_18_enseignants_definitif.sql
    echo.
    pause
    exit /b 1
)
echo.

echo 🚀 Exécution du script d'initialisation...
psql -U %PGUSER% -h %PGHOST% -p %PGPORT% -d %PGDATABASE% -f initialiser_equipes_pedagogiques.sql
if %errorlevel% neq 0 (
    echo.
    echo ❌ Erreur lors de l'exécution du script
    pause
    exit /b 1
)

echo.
echo ============================================
echo ✅ INITIALISATION TERMINÉE
echo ============================================
echo.
echo 📋 Résumé:
echo   - 6 équipes pédagogiques créées/mises à jour (CE1-CE6)
echo   - Chaque équipe contient 3 enseignants (Maths, Français, Arabe)
echo.
echo 🌐 Pour visualiser les équipes:
echo   1. Démarrez le backend : cd backend/auth-service ^&^& mvn spring-boot:run
echo   2. Démarrez le frontend : npm start
echo   3. Ouvrez http://localhost:3001/dashboard/classes
echo.
echo 🔧 Pour tester l'API:
echo   curl http://localhost:8081/api/teams
echo.

pause

