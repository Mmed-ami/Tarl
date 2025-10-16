@echo off
REM =====================================================
REM APPLIQUER LA MIGRATION COMPLÈTE CE6
REM Ce script applique toutes les modifications CE6
REM =====================================================

echo.
echo ========================================
echo   APPLICATION MIGRATION CE6
echo ========================================
echo.
echo Ce script va:
echo   1. Creer les 5 classes CE6
echo   2. Ajouter l'attribut assigned_class
echo   3. Repartir les 171 eleves
echo   4. Creer le trigger de synchronisation
echo.
echo Appuyez sur une touche pour continuer...
pause >nul

echo.
echo Execution de la migration...
echo.

powershell -ExecutionPolicy Bypass -Command "$env:PGPASSWORD = 'SecureP@ssw0rd2023'; psql -h localhost -p 5433 -U postgres -d tarl_users -f MIGRATION_COMPLETE_CE6.sql; Remove-Item Env:\PGPASSWORD -ErrorAction SilentlyContinue"

echo.
echo ========================================
echo   MIGRATION TERMINEE
echo ========================================
echo.
pause

