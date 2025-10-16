@echo off
chcp 65001 >nul
cls

echo ╔═══════════════════════════════════════════════╗
echo ║  IMPORT DU TEST CE6 MATHÉMATIQUES            ║
echo ║  Test de Positionnement - 20 Questions       ║
echo ║  Créé par : Salima Bougar                    ║
echo ╚═══════════════════════════════════════════════╝
echo.

REM Exécuter le script PowerShell
powershell.exe -ExecutionPolicy Bypass -File "executer-import-test-ce6-maths.ps1"

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo ❌ Une erreur s'est produite lors de l'importation
    pause
    exit /b 1
)

pause

