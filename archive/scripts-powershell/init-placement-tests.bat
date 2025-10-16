@echo off
echo 🎯 Initialisation des Tests TARL
echo =================================================

REM Configuration de la base de données
set DB_HOST=localhost
set DB_PORT=5432
set DB_NAME=tarl_assessments
set DB_USER=postgres
set DB_PASSWORD=password

REM Vérifier si PostgreSQL est installé
psql --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Erreur: PostgreSQL n'est pas installé ou pas accessible
    echo Veuillez installer PostgreSQL et l'ajouter au PATH
    pause
    exit /b 1
)

echo ✅ PostgreSQL détecté
echo.

REM Vérifier la connexion à la base de données
echo 🔍 Vérification de la connexion à la base de données...
set PGPASSWORD=%DB_PASSWORD%
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -c "SELECT version();" >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Impossible de se connecter à la base de données
    echo Vérifiez que PostgreSQL est démarré et que les paramètres de connexion sont corrects
    pause
    exit /b 1
)
echo ✅ Connexion à la base de données réussie
echo.

REM Créer les tables
echo 📋 Création des tables...
if not exist "database\placement-tests-schema.sql" (
    echo ❌ Fichier non trouvé: database\placement-tests-schema.sql
    pause
    exit /b 1
)

psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -f "database\placement-tests-schema.sql"
if %errorlevel% neq 0 (
    echo ❌ Échec de la création des tables
    pause
    exit /b 1
)
echo ✅ Tables créées avec succès
echo.

REM Insérer les données de test
echo 📊 Insertion des données de test...
if not exist "database\placement-tests-questions.sql" (
    echo ❌ Fichier non trouvé: database\placement-tests-questions.sql
    pause
    exit /b 1
)

psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -f "database\placement-tests-questions.sql"
if %errorlevel% neq 0 (
    echo ❌ Échec de l'insertion des données
    pause
    exit /b 1
)
echo ✅ Données insérées avec succès
echo.

REM Vérifier les données insérées
echo 🔍 Vérification des données...
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -c "SELECT COUNT(*) as tests_count FROM placement_tests WHERE subject = 'maths';"
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -c "SELECT COUNT(*) as objectives_count FROM placement_test_objectives;"
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d %DB_NAME% -c "SELECT COUNT(*) as questions_count FROM placement_test_questions;"

echo.
echo 🎉 Initialisation terminée avec succès !
echo Les tests de positionnement sont maintenant disponibles dans l'interface d'administration.
REM Interface d'administration supprimée
echo.

REM Nettoyer la variable d'environnement
set PGPASSWORD=

pause
