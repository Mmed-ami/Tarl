@echo off
REM Script Batch pour afficher le contenu de la base de données tarl_assessments
REM Date: 12 octobre 2025

echo.
echo ============================================================================
echo   📊 AFFICHAGE DU CONTENU DE LA BASE DE DONNÉES TARL_ASSESSMENTS
echo ============================================================================
echo.

REM Exécuter le script PowerShell
powershell.exe -ExecutionPolicy Bypass -File "%~dp0afficher-contenu-db.ps1"

echo.
echo ============================================================================
echo   ✅ Terminé!
echo ============================================================================
echo.
pause

