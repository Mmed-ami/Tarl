@echo off
chcp 65001 >nul
cls

echo ========================================
echo VÉRIFICATION DES DOUBLONS D'ÉLÈVES
echo ========================================
echo.
echo Ce script DÉTECTE uniquement les doublons
echo Il ne supprime rien de la base de données
echo.
echo ========================================
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0verifier-doublons.ps1"

pause

