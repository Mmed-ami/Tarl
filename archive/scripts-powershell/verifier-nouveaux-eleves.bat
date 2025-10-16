@echo off
chcp 65001 > nul
echo ========================================
echo   VERIFICATION DES NOUVEAUX ELEVES
echo ========================================
echo.

set PGPASSWORD=SecureP@ssw0rd2023

echo 1. Total des eleves
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT COUNT(*) as total_eleves FROM students;"

echo.
echo 2. Verification : Combinaisons prenom+nom dupliquees
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT first_name, last_name, COUNT(*) as occurrences FROM students GROUP BY first_name, last_name HAVING COUNT(*) > 1 ORDER BY occurrences DESC;"

echo.
echo 3. Les 10 derniers eleves ajoutes
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT id, first_name, last_name, class_level FROM students ORDER BY id DESC LIMIT 10;"

echo.
echo 4. Repartition par niveau
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;"

echo.
echo ========================================
echo   VERIFICATION TERMINEE
echo ========================================
pause

