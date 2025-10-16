@echo off
echo.
echo ================================
echo   TEST FUSION DESIGN
echo   Best of 5 Worlds
echo ================================
echo.
echo Demarrage du frontend...
echo.

cd frontend
start cmd /k "npm run dev"

timeout /t 5 /nobreak >nul

echo.
echo ================================
echo   Ouverture du navigateur...
echo ================================
echo.
start http://localhost:5173/fusion

echo.
echo ================================
echo   FUSION DESIGN LANCE !
echo ================================
echo.
echo Visitez : http://localhost:5173/fusion
echo.
echo Appuyez sur une touche pour fermer...
pause >nul

