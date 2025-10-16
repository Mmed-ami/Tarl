@echo off
REM Script de Demarrage Simple - Plateforme TARL
title Demarrage Plateforme TARL

echo.
echo ========================================
echo    DEMARRAGE PLATEFORME TARL
echo ========================================
echo.

REM Verification Docker
echo [1/3] Verification de Docker...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker n'est pas demarre
    echo.
    echo 💡 SOLUTION:
    echo    1. Demarrer Docker Desktop
    echo    2. Attendre que l'icone soit verte
    echo    3. Relancer ce script
    echo.
    pause
    exit /b 1
)
echo ✅ Docker OK

REM Demarrage des services
echo.
echo [2/3] Demarrage des services...
docker-compose up -d
if %errorlevel% neq 0 (
    echo ❌ Erreur lors du demarrage
    echo.
    echo 💡 SOLUTION:
    echo    docker-compose down
    echo    puis relancer ce script
    echo.
    pause
    exit /b 1
)

REM Attendre que tout soit pret
echo.
echo [3/3] Attente que les services soient prets...
timeout /t 30 /nobreak >nul

REM Test rapide
curl -s http://localhost:3001/api/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Application prete !
) else (
    echo ⏳ Services en cours de demarrage...
    echo    Patientez encore 30 secondes
)

echo.
echo ========================================
echo         APPLICATION DEMARREE !
echo ========================================
echo.
echo 🌐 Ouvrez votre navigateur sur:
echo    http://localhost:3001
echo.
echo 👤 Compte de test:
echo    Email:    test@tarl.com
echo    Password: password123
echo.
echo 💡 Si vous voyez "Failed to fetch":
echo    Ctrl+Shift+Delete pour vider le cache
echo.
echo Appuyez sur une touche pour continuer...
pause >nul
