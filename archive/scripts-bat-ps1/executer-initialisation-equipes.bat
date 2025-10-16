@echo off
REM Script pour initialiser les équipes pédagogiques

echo ===============================================================
echo.
echo    Initialisation des Equipes Pedagogiques
echo.
echo ===============================================================
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0executer-initialisation-equipes.ps1"

pause

