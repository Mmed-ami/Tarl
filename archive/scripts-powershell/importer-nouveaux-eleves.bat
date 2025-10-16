@echo off
chcp 65001 >nul
echo ========================================
echo   Remplacement des 600 élèves
echo   École: FAKIH ABDESSALAM EZZAHRAOUI
echo   Ville: Salé
echo ========================================
echo.
echo ⚠️  ATTENTION: Cette opération va :
echo    1. Supprimer TOUS les élèves actuels
echo    2. Créer 600 nouveaux élèves
echo.
pause

echo.
echo [1/2] Copie du fichier SQL...
docker cp remplacer_600_eleves.sql tarl_postgres:/tmp/

echo.
echo [2/2] Remplacement des élèves en cours...
docker exec -it tarl_postgres psql -U postgres -d tarl_users -f /tmp/remplacer_600_eleves.sql

echo.
echo ========================================
echo   Remplacement terminé !
echo ========================================
echo.
echo 📊 Nouveaux élèves créés :
echo    • 600 élèves (100 par niveau CE1-CE6)
echo    • École: FAKIH ABDESSALAM EZZAHRAOUI
echo    • Ville: Salé
echo.
echo 📧 Format email: nom.prenom-eleve@tarl.ma
echo 🔑 Format mot de passe: nom2025!
echo.
echo Exemples:
echo    - elfassi.youssef-eleve@tarl.ma / elfassi2025!
echo    - bennani.imane-eleve@tarl.ma / bennani2025!
echo.
pause

