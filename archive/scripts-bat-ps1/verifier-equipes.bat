@echo off
chcp 65001 >nul
echo.
echo ========================================
echo   VÉRIFICATION SYSTÈME ÉQUIPES PÉDAGOGIQUES
echo ========================================
echo.

echo 📋 1. Vérification des services Docker...
echo.
docker-compose ps
echo.

echo 🔍 2. Vérification du backend (classes Java)...
echo.
docker exec tarl_user_service jar -tf /app/app.jar | findstr "TeamController TeamService LevelTeamRepository" >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo    ✅ Backend: Classes d'équipes présentes
) else (
    echo    ❌ Backend: Classes d'équipes manquantes
)
echo.

echo 📊 3. Vérification de la base de données...
echo.
set PGPASSWORD=SecureP@ssw0rd2023
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT level, COUNT(*) as nb_classes FROM level_teams lt LEFT JOIN classes c ON lt.level = c.level GROUP BY level ORDER BY level;" 2>nul
if %ERRORLEVEL% EQU 0 (
    echo    ✅ Base de données: Équipes configurées
) else (
    echo    ⚠️  Impossible de vérifier la base de données
)
echo.

echo 🌐 4. Vérification des URLs...
echo.
echo    Frontend:     http://localhost:3001
echo    API Gateway:  http://localhost:8080
echo    Auth Service: http://localhost:8081
echo.

echo 👤 5. Comptes de test disponibles:
echo.
echo    📌 ADMIN:
echo       Email:    elbouhaliadmin@tarl.ma
echo       Password: 123456
echo.
echo    📌 ENSEIGNANT (CE6):
echo       Email:    salima.kadiri-teacher@tarl.ma
echo       Password: salima2025!
echo.
echo    📌 ÉTUDIANT:
echo       Email:    D240029062@tarl.ma
echo       Password: D240029062
echo.

echo ========================================
echo   ✅ Vérification terminée !
echo ========================================
echo.
echo 💡 Pour tester:
echo    1. Ouvrez http://localhost:3001
echo    2. Connectez-vous avec un des comptes ci-dessus
echo    3. Vérifiez les nouvelles sections:
echo       - Étudiants: "Mes Professeurs"
echo       - Enseignants: "Mon Équipe Pédagogique"
echo       - Admin: Onglet "Équipes Pédagogiques"
echo.
pause

