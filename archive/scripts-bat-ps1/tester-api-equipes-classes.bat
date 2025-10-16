@echo off
REM ================================================================
REM TEST RAPIDE - API ÉQUIPES & CLASSES
REM Test tous les endpoints principaux
REM ================================================================

echo.
echo ========================================
echo TEST API EQUIPES ^& CLASSES
echo ========================================
echo.

REM Définir l'URL de base
set BASE_URL=http://localhost:8081

echo [INFO] URL de base: %BASE_URL%
echo.

REM Test 1: Health check
echo ========================================
echo [1/8] Health Check
echo ========================================
echo URL: %BASE_URL%/api/health
curl -X GET %BASE_URL%/api/health
echo.
echo.

REM Test 2: Toutes les équipes
echo ========================================
echo [2/8] Toutes les equipes
echo ========================================
echo URL: %BASE_URL%/api/teams
curl -X GET %BASE_URL%/api/teams
echo.
echo.

REM Test 3: Équipe CE6
echo ========================================
echo [3/8] Equipe CE6
echo ========================================
echo URL: %BASE_URL%/api/teams/level/CE6
curl -X GET %BASE_URL%/api/teams/level/CE6
echo.
echo.

REM Test 4: Toutes les classes
echo ========================================
echo [4/8] Toutes les classes
echo ========================================
echo URL: %BASE_URL%/api/classes
curl -X GET %BASE_URL%/api/classes
echo.
echo.

REM Test 5: Classes CE6
echo ========================================
echo [5/8] Classes CE6
echo ========================================
echo URL: %BASE_URL%/api/classes/level/CE6
curl -X GET %BASE_URL%/api/classes/level/CE6
echo.
echo.

REM Test 6: Classe par nom
echo ========================================
echo [6/8] Classe CE6-1 (par nom)
echo ========================================
echo URL: %BASE_URL%/api/classes/name/CE6-1
curl -X GET %BASE_URL%/api/classes/name/CE6-1
echo.
echo.

REM Test 7: Statistiques globales
echo ========================================
echo [7/8] Statistiques globales
echo ========================================
echo URL: %BASE_URL%/api/classes/stats
curl -X GET %BASE_URL%/api/classes/stats
echo.
echo.

REM Test 8: Statistiques par niveau
echo ========================================
echo [8/8] Statistiques par niveau
echo ========================================
echo URL: %BASE_URL%/api/classes/stats/level
curl -X GET %BASE_URL%/api/classes/stats/level
echo.
echo.

echo ========================================
echo TESTS TERMINES !
echo ========================================
echo.
echo Si tous les tests retournent du JSON, l'API fonctionne correctement.
echo.
echo Pour plus de tests, consultez:
echo   DOCUMENTATION_API_EQUIPES_CLASSES.md
echo.

pause

