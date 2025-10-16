@echo off
chcp 65001 >nul
cls

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║  Installation : 18 Enseignants + 72 Groupes TARL          ║
echo ╚════════════════════════════════════════════════════════════╝
echo.

echo 🚀 Lancement du script d'installation...
echo.

powershell.exe -ExecutionPolicy Bypass -File "installer-enseignants-et-groupes.ps1"

echo.
echo ✅ Installation terminée !
echo.
pause

