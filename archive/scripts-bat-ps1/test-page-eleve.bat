@echo off
REM Script pour vérifier toutes les fonctionnalités de la page élève
REM Usage: test-page-eleve.bat

powershell -ExecutionPolicy Bypass -File "%~dp0test-page-eleve.ps1"
pause

