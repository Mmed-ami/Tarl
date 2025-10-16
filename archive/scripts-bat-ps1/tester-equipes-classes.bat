@echo off
chcp 65001 > nul
echo ====================================
echo Test des Équipes et Classes TARL
echo ====================================
echo.

echo 1️⃣  Test de l'API des équipes pédagogiques...
curl -s http://localhost:8081/api/teams | python -m json.tool 2>nul
if %errorlevel% neq 0 (
    echo ❌ Erreur: API des équipes non disponible
    echo.
    echo Assurez-vous que le backend est démarré:
    echo   cd backend/auth-service
    echo   mvn spring-boot:run
    pause
    exit /b 1
)
echo ✅ API des équipes accessible
echo.

echo 2️⃣  Test des équipes par niveau (CE1-CE6)...
for %%L in (CE1 CE2 CE3 CE4 CE5 CE6) do (
    echo    - Niveau %%L:
    curl -s http://localhost:8081/api/teams/level/%%L 2>nul
    echo.
)
echo.

echo 3️⃣  Vérification du frontend...
curl -s http://localhost:3001 >nul 2>&1
if %errorlevel% neq 0 (
    echo ⚠️  Frontend non accessible sur http://localhost:3001
    echo Démarrez le frontend avec: npm start
    echo.
) else (
    echo ✅ Frontend accessible
    echo.
)

echo ====================================
echo 📊 RÉSULTAT DU TEST
echo ====================================
echo.
echo ✅ Tests terminés!
echo.
echo 🌐 Pour voir les classes et équipes:
echo    1. Ouvrez http://localhost:3001/dashboard/classes
echo    2. Connectez-vous en tant qu'administrateur
echo    3. Vous verrez les équipes pédagogiques pour chaque niveau
echo.
echo 📝 Chaque niveau (CE1-CE6) affiche:
echo    - Professeur de Mathématiques
echo    - Professeur de Français
echo    - Professeur d'Arabe
echo    - Nombre de classes
echo    - Nombre d'élèves
echo.
pause

