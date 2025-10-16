@echo off
REM =====================================================
REM Installation du Système des 18 Enseignants H5P
REM Plateforme TARL
REM =====================================================

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║  INSTALLATION SYSTEME 18 ENSEIGNANTS H5P - TARL           ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

REM =====================================================
REM ETAPE 1 : Créer le schéma de base de données
REM =====================================================
echo [ETAPE 1/3] Création du schéma de base de données...
echo.

psql -U postgres -d tarl_assessments -f database\teachers-h5p-schema.sql

if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Échec de création du schéma
    pause
    exit /b 1
)

echo [OK] Schéma créé avec succès
echo.

REM =====================================================
REM ETAPE 2 : Insérer les 18 enseignants
REM =====================================================
echo [ETAPE 2/3] Insertion des 18 enseignants...
echo.

psql -U postgres -d tarl_assessments -f create-18-teachers.sql

if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Échec de l'insertion des enseignants
    pause
    exit /b 1
)

echo [OK] 18 enseignants insérés avec succès
echo.

REM =====================================================
REM ETAPE 3 : Compiler le backend
REM =====================================================
echo [ETAPE 3/3] Compilation du backend...
echo.

cd backend\assessment-service
call mvn clean install -DskipTests

if %ERRORLEVEL% NEQ 0 (
    echo [ERREUR] Échec de compilation du backend
    cd ..\..
    pause
    exit /b 1
)

cd ..\..
echo [OK] Backend compilé avec succès
echo.

REM =====================================================
REM RÉSUMÉ FINAL
REM =====================================================
echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║              ✅ INSTALLATION TERMINÉE ✅                  ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo ✅ Base de données créée
echo ✅ 18 enseignants insérés
echo ✅ Backend compilé
echo.
echo 📋 PROCHAINES ÉTAPES :
echo.
echo 1. Démarrer le backend :
echo    cd backend\assessment-service
echo    mvn spring-boot:run
echo.
echo 2. Démarrer le frontend :
echo    cd frontend
echo    npm run dev
echo.
echo 3. Tester la connexion :
echo    http://localhost:3000/teacher-login
echo.
echo 🔐 IDENTIFIANTS TEST :
echo    Username : teacher_CE1_MATH
echo    Password : math_ce1
echo.
echo 📚 DOCUMENTATION :
echo    - GUIDE_ENSEIGNANTS_H5P.md
echo    - LISTE_18_ENSEIGNANTS.md
echo    - SYSTEME_ENSEIGNANTS_TERMINE.md
echo.

pause

