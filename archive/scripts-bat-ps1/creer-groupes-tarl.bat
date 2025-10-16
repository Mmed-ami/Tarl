@echo off
REM =====================================================
REM Script pour créer les groupes TARL pour tous les enseignants
REM =====================================================

echo.
echo =========================================
echo    CREATION DES GROUPES TARL
echo =========================================
echo.

cd database

echo Execution du script SQL...
echo.

SET PGPASSWORD=tarl_admin_password
psql -h localhost -p 5433 -U tarl_admin -d tarl_users -f creer-groupes-tarl-tous-profs.sql

echo.
echo =========================================
echo    SCRIPT TERMINE
echo =========================================
echo.

pause

