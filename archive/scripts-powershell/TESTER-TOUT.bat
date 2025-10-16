@echo off
chcp 65001 >nul
cls

echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║                                                        ║
echo ║     🚀 TEST COMPLET - PLATEFORME TARL CE6 MATHS       ║
echo ║                                                        ║
echo ╚════════════════════════════════════════════════════════╝
echo.
echo 📋 Ce script va :
echo    1️⃣  Importer le test CE6 Maths dans PostgreSQL
echo    2️⃣  Démarrer le backend (assessment-service)
echo    3️⃣  Démarrer le frontend (React)
echo    4️⃣  Ouvrir le navigateur sur le test
echo.
echo ⏱  Durée estimée : 3-4 minutes
echo.
pause

echo.
echo ═══════════════════════════════════════════════════════════
echo  ÉTAPE 1/3 : Import du test CE6 Maths
echo ═══════════════════════════════════════════════════════════
echo.

call executer-import-test-ce6-maths.bat

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ ERREUR lors de l'import du test !
    echo.
    echo 💡 Vérifiez que PostgreSQL est démarré :
    echo    Services → postgresql-x64-XX → Démarrer
    echo.
    pause
    exit /b 1
)

echo.
echo ✅ Test importé avec succès !
echo.
timeout /t 2 /nobreak >nul

echo.
echo ═══════════════════════════════════════════════════════════
echo  ÉTAPE 2/3 : Démarrage du backend
echo ═══════════════════════════════════════════════════════════
echo.
echo 🔄 Démarrage d'assessment-service en arrière-plan...
echo    (Cela prend environ 30 secondes)
echo.

start "Backend - Assessment Service" cmd /c "cd backend\assessment-service && .\mvnw spring-boot:run"

echo ⏳ Attente du démarrage du backend (30 secondes)...
timeout /t 30 /nobreak >nul

echo.
echo ✅ Backend démarré !
echo.

echo.
echo ═══════════════════════════════════════════════════════════
echo  ÉTAPE 3/3 : Démarrage du frontend
echo ═══════════════════════════════════════════════════════════
echo.
echo 🔄 Démarrage de React...
echo    (Le navigateur va s'ouvrir automatiquement)
echo.

start "Frontend - React" cmd /c "cd frontend && npm start"

echo ⏳ Attente du démarrage du frontend (15 secondes)...
timeout /t 15 /nobreak >nul

echo.
echo.
echo ╔════════════════════════════════════════════════════════╗
echo ║                                                        ║
echo ║              ✅ TOUT EST DÉMARRÉ ! ✅                  ║
echo ║                                                        ║
echo ╚════════════════════════════════════════════════════════╝
echo.
echo 🌐 URLs de test :
echo.
echo    👉 ÉLÈVES (passer le test) :
echo       http://localhost:3000/ce6-math-test
echo.
echo    👉 ENSEIGNANTS (voir les résultats) :
echo       http://localhost:3000/teacher/ce6-math-dashboard
echo.
echo 📝 Compte de test élève :
echo    Email : jamila2025@test.ma
echo    Mot de passe : jamila2025!
echo.
echo 📚 Guide de test détaillé :
echo    👉 Ouvrir : TESTER_TOUT_MAINTENANT.md
echo.
echo 🛑 Pour arrêter les serveurs :
echo    - Fermer les fenêtres "Backend" et "Frontend"
echo    - Ou appuyer sur Ctrl+C dans chaque fenêtre
echo.
echo.
echo ═══════════════════════════════════════════════════════════
echo  💡 PROCHAINES ÉTAPES
echo ═══════════════════════════════════════════════════════════
echo.
echo  1. Ouvrir le navigateur (si pas déjà ouvert) :
echo     http://localhost:3000
echo.
echo  2. Se connecter en tant qu'élève
echo.
echo  3. Aller sur : Tests de Positionnement → CE6 Maths
echo.
echo  4. Passer le test (20 questions, ~5 min si rapide)
echo.
echo  5. Voir les résultats
echo.
echo  6. Se reconnecter en tant qu'enseignant
echo.
echo  7. Aller sur le tableau de bord :
echo     http://localhost:3000/teacher/ce6-math-dashboard
echo.
echo  8. Voir les statistiques et exporter en CSV
echo.
echo.
echo 🎉 BON TEST ! حظا سعيدا!
echo.
pause

