@echo off
echo ========================================
echo Demarrage du Assessment Service
echo ========================================
echo.

cd backend\assessment-service

echo Verification de Java...
java -version
if errorlevel 1 (
    echo ERREUR: Java n'est pas installe ou n'est pas dans le PATH
    pause
    exit /b 1
)

echo.
echo Demarrage du service sur le port 8082...
echo.

mvn spring-boot:run

pause

