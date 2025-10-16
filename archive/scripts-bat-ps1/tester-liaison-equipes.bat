@echo off
REM ================================================================
REM SCRIPT DE TEST - LIAISON ÉQUIPES PÉDAGOGIQUES
REM ================================================================

echo ========================================
echo TEST LIAISON EQUIPES PEDAGOGIQUES
echo ========================================
echo.

REM Exécuter le script PowerShell
powershell -ExecutionPolicy Bypass -File "%~dp0tester-liaison-equipes.ps1"

pause

