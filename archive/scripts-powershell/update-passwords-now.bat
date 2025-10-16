@echo off
chcp 65001 > nul
echo === Mise à jour des mots de passe ===
echo.

set PGPASSWORD=SecureP@ssw0rd2023

echo Mise à jour des mots de passe selon les nouveaux noms...
psql -h localhost -p 5433 -U postgres -d tarl_users -f mettre-a-jour-mots-de-passe.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo === SUCCÈS! ===
    echo Mots de passe mis à jour au format: nom2025!
) else (
    echo.
    echo Erreur lors de la mise à jour
)

echo.
pause

