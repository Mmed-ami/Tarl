@echo off
chcp 65001 >nul
echo ========================================
echo   Import de 600 élèves TARL
echo   Format : nom.prenom-eleve@tarl.ma
echo ========================================
echo.

echo [1/4] Ajout des colonnes manquantes...
docker cp add_missing_columns.sql tarl_postgres:/tmp/
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/add_missing_columns.sql

echo.
echo [2/4] Copie du fichier SQL des 600 élèves...
docker cp create_600_students_final.sql tarl_postgres:/tmp/

echo.
echo [3/4] Import des 600 élèves (cela peut prendre 1-2 minutes)...
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/create_600_students_final.sql

echo.
echo [4/4] Vérification...
docker exec -it tarl_postgres psql -U postgres -d tarl_users -c "SELECT COUNT(*) as total_students FROM students; SELECT class_level, COUNT(*) as nombre FROM students GROUP BY class_level ORDER BY class_level;"

echo.
echo ========================================
echo   Import terminé !
echo ========================================
echo.
echo Exemple de connexion :
echo   Email : alami.ilyas-eleve@tarl.ma
echo   Mot de passe : alami2025!
echo.
pause

