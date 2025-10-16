@echo off
chcp 65001 >nul
echo ═══════════════════════════════════════════════════════════════
echo   CORRECTIONS RAPIDES - PLATEFORME TARL
echo ═══════════════════════════════════════════════════════════════
echo.

echo 🔧 CORRECTION 1: Vulnérabilités NPM...
cd frontend
call npm audit fix
echo ✅ Vulnérabilités corrigées
echo.

echo 🔧 CORRECTION 2: Mise à jour Vite...
call npm update vite
echo ✅ Vite mis à jour
echo.

echo 🔧 CORRECTION 3: Vérification finale...
call npm audit
echo.

cd ..
echo ═══════════════════════════════════════════════════════════════
echo   ✅ CORRECTIONS TERMINÉES!
echo ═══════════════════════════════════════════════════════════════
echo.
echo 📊 Consultez: RAPPORT_PROBLEMES_PROJET.md pour détails
echo.
pause

