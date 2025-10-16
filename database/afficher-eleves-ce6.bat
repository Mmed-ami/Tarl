@echo off
REM =====================================================
REM SCRIPT POUR AFFICHER LES ÉLÈVES CE6
REM =====================================================

echo.
echo ========================================
echo   AFFICHAGE DES ÉLÈVES CE6
echo ========================================
echo.

REM Exécuter le script PowerShell
powershell -ExecutionPolicy Bypass -File "%~dp0afficher-eleves-ce6.ps1"

echo.
pause

