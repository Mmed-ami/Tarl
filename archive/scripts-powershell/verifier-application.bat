@echo off
chcp 65001 > nul
echo ========================================
echo   VERIFICATION DE LA DIVERSIFICATION
echo ========================================
echo.

set PGPASSWORD=SecureP@ssw0rd2023

echo 1. Verification : Noms avec plus de 2 occurrences
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT last_name, COUNT(*) as occurrences FROM students GROUP BY last_name HAVING COUNT(*) > 2 ORDER BY occurrences DESC;"

echo.
echo 2. Statistiques generales
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT 'Total etudiants' as stat, COUNT(*) as valeur FROM students UNION ALL SELECT 'Noms uniques', COUNT(DISTINCT last_name) FROM students UNION ALL SELECT 'Noms avec 3+ occurrences', COUNT(*) FROM (SELECT last_name FROM students GROUP BY last_name HAVING COUNT(*) > 2) sub UNION ALL SELECT 'Max occurrences', MAX(cnt) FROM (SELECT COUNT(*) as cnt FROM students GROUP BY last_name) sub;"

echo.
echo 3. Exemples de noms diversifies (10 premiers)
echo ------------------------------------------------
psql -h localhost -p 5433 -U postgres -d tarl_users -c "SELECT first_name, last_name, class_level FROM students ORDER BY id LIMIT 10;"

echo.
echo ========================================
echo   VERIFICATION TERMINEE
echo ========================================
pause

