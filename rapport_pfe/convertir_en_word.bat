@echo off
chcp 65001 >nul
echo.
echo ═══════════════════════════════════════════════════════
echo  CONVERSION MARKDOWN → WORD
echo  Rapport de Projet de Fin d'Études
echo ═══════════════════════════════════════════════════════
echo.

REM Exécuter le script PowerShell
powershell -ExecutionPolicy Bypass -File "%~dp0convertir_en_word.ps1"

pause

