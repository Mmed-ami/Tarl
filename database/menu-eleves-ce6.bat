@echo off
REM =====================================================
REM MENU INTERACTIF - ÉLÈVES CE6
REM =====================================================

echo.
echo ========================================
echo    LANCEMENT DU MENU ÉLÈVES CE6
echo ========================================
echo.

REM Exécuter le script PowerShell
powershell -ExecutionPolicy Bypass -File "%~dp0menu-eleves-ce6.ps1"

