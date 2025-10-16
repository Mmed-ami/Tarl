@echo off
echo.
echo ============================================
echo   TEST DU NOUVEAU DESIGN MODERNE
echo ============================================
echo.
echo Demarrage du serveur de dev...
echo.
cd frontend
start http://localhost:5173/showcase
npm run dev
