@echo off
REM Script pour démarrer le service AI
REM Ce service gère les parcours d'apprentissage (Learning Paths)

echo ========================================
echo Demarrage du service AI (Learning Paths)
echo ========================================
echo.

cd backend\ai-service

echo Verification de la base de donnees...
echo La base 'tarl_ai' doit exister dans PostgreSQL
echo.

echo Compilation du service...
call mvn clean install -DskipTests

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ERREUR: La compilation a echoue
    pause
    exit /b 1
)

echo.
echo Demarrage du service AI sur le port 8083...
echo API disponible sur: http://localhost:8083/api/learning-paths
echo.

call mvn spring-boot:run

pause

