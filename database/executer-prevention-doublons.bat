@echo off
chcp 65001 >nul
cls

echo ========================================
echo PRÉVENTION DES DOUBLONS D'ÉLÈVES
echo ========================================
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0executer-prevention-doublons.ps1"

pause

