@echo off
echo.
echo ================================
echo   TEST DESIGN FUSION APPLIQUE
echo   Pages Principales Redesignees
echo ================================
echo.
echo Demarrage du frontend...
echo.

cd frontend
start cmd /k "npm run dev"

timeout /t 5 /nobreak >nul

echo.
echo ================================
echo   Ouverture des pages...
echo ================================
echo.

echo Login : http://localhost:5173/login
start http://localhost:5173/login

timeout /t 2 /nobreak >nul

echo Student Home : http://localhost:5173/student-home
echo Teacher Dashboard : http://localhost:5173/teacher-dashboard
echo.

echo.
echo ================================
echo   DESIGN FUSION APPLIQUE !
echo ================================
echo.
echo Pages redesignees :
echo 1. LoginPage
echo 2. StudentHomePage
echo 3. TeacherDashboardPage
echo.
echo Comptes de test :
echo - Admin    : admin@tarl.ma / admin123
echo - Teacher  : teacher@tarl.ma / teacher123
echo - Student  : student@tarl.ma / student123
echo.
echo Appuyez sur une touche pour fermer...
pause >nul

