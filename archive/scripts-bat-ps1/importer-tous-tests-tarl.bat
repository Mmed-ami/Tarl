@echo off
chcp 65001 >nul
cls

echo ============================================================
echo    IMPORTATION DES TESTS TARL - MATHEMATIQUES UNIQUEMENT
echo    Niveaux CE1-CE6
echo ============================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0importer-tous-tests-tarl.ps1"

echo.
echo ============================================================
echo Appuyez sur une touche pour fermer...
pause >nul

