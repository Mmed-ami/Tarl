@echo off
chcp 65001 >nul
cls

echo ============================================================
echo    IMPORTATION COMPLETE - TOUTES MATIERES
echo    Mathematiques (CE1-CE6), Francais (CE6), Arabe (CE6)
echo ============================================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0importer-tous-tests-complets.ps1"

echo.
echo ============================================================
echo Appuyez sur une touche pour fermer...
pause >nul

