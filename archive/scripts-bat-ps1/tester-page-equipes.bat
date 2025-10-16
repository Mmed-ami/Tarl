@echo off
REM Script de test pour la page Équipes Pédagogiques
REM Lance le script PowerShell correspondant

echo ===============================================================
echo.
echo    Test de la page Equipes Pedagogiques
echo.
echo ===============================================================
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0tester-page-equipes.ps1"

pause

