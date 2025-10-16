@echo off
chcp 65001 > nul
echo === Application de la diversification des noms ===
echo.

set PGPASSWORD=SecureP@ssw0rd2023

echo Étape 1: Diversification des noms...
psql -h localhost -p 5433 -U postgres -d tarl_users -f diversifier-noms-etudiants.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo Étape 2: Mise à jour des mots de passe...
    psql -h localhost -p 5433 -U postgres -d tarl_users -f mettre-a-jour-mots-de-passe.sql
    
    if %ERRORLEVEL% EQU 0 (
        echo.
        echo === SUCCÈS! ===
        echo.
        echo Vérification finale...
        powershell -ExecutionPolicy Bypass -File "verifier-noms-duplications.ps1"
    ) else (
        echo.
        echo Erreur lors de la mise à jour des mots de passe.
    )
) else (
    echo.
    echo Erreur lors de la diversification des noms.
)

echo.
pause

