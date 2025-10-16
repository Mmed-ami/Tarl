@echo off
REM Script de diagnostic pour les équipes pédagogiques

echo ========================================
echo DIAGNOSTIC EQUIPES PEDAGOGIQUES
echo ========================================
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0diagnostic-equipes.ps1"

pause

