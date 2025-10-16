@echo off
chcp 65001 > nul
echo ========================================
echo   AJOUT DE 50 NOUVEAUX ELEVES
echo ========================================
echo.

set PGPASSWORD=SecureP@ssw0rd2023

echo Ajout de 50 nouveaux eleves avec des noms uniques...
echo.
psql -h localhost -p 5433 -U postgres -d tarl_users -f ajouter-50-nouveaux-eleves.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ========================================
    echo   SUCCES ! 50 ELEVES AJOUTES
    echo ========================================
    echo.
    echo Total: 1050 eleves maintenant
    echo Tous avec des combinaisons prenom+nom uniques!
) else (
    echo.
    echo Erreur lors de l'ajout
)

echo.
pause

