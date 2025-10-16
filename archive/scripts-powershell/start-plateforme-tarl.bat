@echo off
REM Script de démarrage fiable pour la Plateforme TARL
echo ========================================
echo   Démarrage Plateforme TARL
echo ========================================
echo.

REM Vérification de Docker
echo [1/6] Vérification de Docker...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker n'est pas installé ou n'est pas démarré
    echo    Veuillez installer Docker Desktop et le démarrer
    pause
    exit /b 1
)
echo ✅ Docker est disponible

REM Arrêt des conteneurs existants
echo.
echo [2/6] Arrêt des conteneurs existants...
docker-compose down --remove-orphans
echo ✅ Conteneurs arrêtés

REM Suppression des images obsolètes (optionnel)
echo.
echo [3/6] Nettoyage des images...
docker image prune -f >nul 2>&1
echo ✅ Images nettoyées

REM Démarrage des services
echo.
echo [4/6] Démarrage des services...
docker-compose up -d --build

REM Attente que les services soient prêts
echo.
echo [5/6] Attente que les services soient prêts...
set /a timeout=60
set /a elapsed=0

:wait_loop
if %elapsed% geq %timeout% (
    echo ❌ Timeout atteint. Les services mettent trop de temps à démarrer
    goto :show_status
)

REM Test de santé du gateway
curl -s http://localhost:8080/api/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Gateway prêt
    goto :test_frontend
)

echo ⏳ Attente du gateway (%elapsed%s/%timeout%s)...
timeout /t 3 /nobreak >nul
set /a elapsed+=3
goto :wait_loop

:test_frontend
REM Test du frontend
curl -s http://localhost:3001/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Frontend prêt
    goto :test_proxy
)

echo ⏳ Attente du frontend...
timeout /t 2 /nobreak >nul
set /a elapsed+=2
if %elapsed% geq %timeout% goto :show_status
goto :test_frontend

:test_proxy
REM Test du proxy API
curl -s http://localhost:3001/api/health >nul 2>&1
if %errorlevel% equ 0 (
    echo ✅ Proxy API fonctionnel
    goto :services_ready
)

echo ⏳ Attente du proxy API...
timeout /t 2 /nobreak >nul
set /a elapsed+=2
if %elapsed% geq %timeout% goto :show_status
goto :test_proxy

:services_ready
echo.
echo [6/6] ✅ Tous les services sont prêts !

:show_status
echo.
echo ========================================
echo   État des Services
echo ========================================
docker-compose ps

echo.
echo ========================================
echo   URLs d'Accès
echo ========================================
echo 🌐 Application Web:  http://localhost:3001
echo 🔧 API Gateway:     http://localhost:8080
echo 🩺 Test de Santé:   http://localhost:8080/api/health
echo 💾 Base de Données: localhost:5433 (PostgreSQL)
echo.

echo ========================================
echo   Compte de Test Disponible
echo ========================================
echo 📧 Email:     test@tarl.com
echo 🔑 Password:  password123
echo 👤 Rôle:      Student
echo.

echo ========================================
echo   Instructions
echo ========================================
echo 1. Ouvrez votre navigateur
echo 2. Allez sur http://localhost:3001
echo 3. Si vous voyez "Failed to fetch", rafraîchissez la page (F5)
echo 4. Connectez-vous avec le compte de test ci-dessus
echo.
echo Pour arrêter l'application, fermez cette fenêtre ou appuyez Ctrl+C
echo.

REM Attendre que l'utilisateur ferme la fenêtre
echo Appuyez sur une touche pour arrêter l'application...
pause >nul

echo.
echo Arrêt de l'application...
docker-compose down
echo Application arrêtée.
pause
