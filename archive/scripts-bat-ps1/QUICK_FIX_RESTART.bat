@echo off
chcp 65001 > nul
title TARL - Redémarrage après corrections 404
color 0B

echo.
echo ╔════════════════════════════════════════════════════════════╗
echo ║                                                            ║
echo ║       🔧 TARL - REDÉMARRAGE APRÈS CORRECTIONS 🔧          ║
echo ║                                                            ║
echo ╚════════════════════════════════════════════════════════════╝
echo.
echo Ce script va :
echo 1. Arrêter tous les conteneurs Docker
echo 2. Recompiler les services modifiés
echo 3. Redémarrer tous les services
echo.
pause

echo.
echo ⏹️  Arrêt des conteneurs existants...
docker-compose down

echo.
echo 🔨 Reconstruction des images Docker...
docker-compose build --no-cache gateway-service user-service

echo.
echo 🚀 Démarrage des services...
docker-compose up -d

echo.
echo ⏳ Attente de l'initialisation (30 secondes)...
timeout /t 30 /nobreak > nul

echo.
echo ✅ Services redémarrés !
echo.
echo 🌐 Accédez à la plateforme : http://localhost:3001
echo.
echo 📊 Vérifiez les services :
docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"

echo.
echo 💡 Pour voir les logs en temps réel :
echo    docker-compose logs -f
echo.
pause

