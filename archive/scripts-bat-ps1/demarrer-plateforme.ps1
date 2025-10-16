# Script de démarrage de la Plateforme TARL
# Ce script démarre tous les services Docker nécessaires

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "║          🎓 PLATEFORME TARL - DÉMARRAGE 🎓                ║" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Docker est en cours d'exécution
Write-Host "🔍 Vérification de Docker..." -ForegroundColor Yellow
try {
    docker ps | Out-Null
    Write-Host "✅ Docker est en cours d'exécution" -ForegroundColor Green
} catch {
    Write-Host "❌ Docker n'est pas démarré !" -ForegroundColor Red
    Write-Host "   Veuillez démarrer Docker Desktop et relancer ce script." -ForegroundColor Yellow
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host ""
Write-Host "🚀 Démarrage des services..." -ForegroundColor Yellow
Write-Host ""

# Arrêter les conteneurs existants s'ils existent
Write-Host "⏹️  Arrêt des anciens conteneurs..." -ForegroundColor Cyan
docker-compose down 2>&1 | Out-Null

# Démarrer tous les services
Write-Host "▶️  Démarrage des nouveaux conteneurs..." -ForegroundColor Cyan
docker-compose up -d

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Services démarrés avec succès !" -ForegroundColor Green
    Write-Host ""
    Write-Host "⏳ Attente de l'initialisation des services (30 secondes)..." -ForegroundColor Yellow
    
    # Barre de progression
    for ($i = 1; $i -le 30; $i++) {
        $percent = ($i / 30) * 100
        Write-Progress -Activity "Initialisation en cours" -Status "$i/30 secondes" -PercentComplete $percent
        Start-Sleep -Seconds 1
    }
    Write-Progress -Activity "Initialisation en cours" -Completed
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "║              ✅ PLATEFORME PRÊTE À L'EMPLOI ✅             ║" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    
    Write-Host "📊 État des services :" -ForegroundColor Cyan
    docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | Select-String "tarl_"
    
    Write-Host ""
    Write-Host "🌐 Accès à la plateforme :" -ForegroundColor Cyan
    Write-Host "   URL : " -NoNewline -ForegroundColor White
    Write-Host "http://localhost:3001" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "👤 Identifiants de test (Étudiant Hakimi) :" -ForegroundColor Cyan
    Write-Host "   Email :    " -NoNewline -ForegroundColor White
    Write-Host "hakimi.othmane1-eleve@tarl.ma" -ForegroundColor Yellow
    Write-Host "   Mot de passe : " -NoNewline -ForegroundColor White
    Write-Host "hakimi2025!" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "💡 Format des mots de passe :" -ForegroundColor Cyan
    Write-Host "   Pour tous les étudiants : " -NoNewline -ForegroundColor White
    Write-Host "nomdefamille2025!" -ForegroundColor Yellow
    Write-Host "   Exemples : alami2025!, bennani2025!, eljaouhari2025!" -ForegroundColor Gray
    Write-Host ""
    
    Write-Host "📋 Commandes utiles :" -ForegroundColor Cyan
    Write-Host "   Voir les logs d'un service : " -NoNewline -ForegroundColor White
    Write-Host "docker logs tarl_frontend" -ForegroundColor Yellow
    Write-Host "   Arrêter la plateforme :      " -NoNewline -ForegroundColor White
    Write-Host "docker-compose down" -ForegroundColor Yellow
    Write-Host "   Redémarrer un service :      " -NoNewline -ForegroundColor White
    Write-Host "docker-compose restart tarl_frontend" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "🔧 En cas de problème :" -ForegroundColor Cyan
    Write-Host "   1. Videz le cache du navigateur : Ctrl + Shift + Delete" -ForegroundColor White
    Write-Host "   2. Rechargez la page : Ctrl + Shift + R" -ForegroundColor White
    Write-Host "   3. Consultez le fichier : SOLUTION_FAILED_TO_FETCH_FINAL.md" -ForegroundColor White
    Write-Host ""
    
    # Demander si on veut ouvrir le navigateur
    $openBrowser = Read-Host "Voulez-vous ouvrir la plateforme dans le navigateur ? (O/N)"
    if ($openBrowser -eq "O" -or $openBrowser -eq "o") {
        Write-Host "🌐 Ouverture du navigateur..." -ForegroundColor Yellow
        Start-Process "http://localhost:3001"
    }
    
} else {
    Write-Host ""
    Write-Host "❌ Erreur lors du démarrage des services !" -ForegroundColor Red
    Write-Host "   Consultez les logs pour plus de détails." -ForegroundColor Yellow
    Write-Host ""
}

Write-Host ""
Write-Host "Appuyez sur Entrée pour quitter..." -ForegroundColor Gray
Read-Host

