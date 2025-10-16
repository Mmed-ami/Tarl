# Script de redémarrage rapide après corrections des erreurs 404
# Redémarre uniquement les services modifiés

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "║       🔧 TARL - REDÉMARRAGE APRÈS CORRECTIONS 🔧          ║" -ForegroundColor Cyan
Write-Host "║                                                            ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

Write-Host "Ce script va :" -ForegroundColor Yellow
Write-Host "1. Arrêter tous les conteneurs Docker" -ForegroundColor White
Write-Host "2. Recompiler les services modifiés (Gateway + Auth)" -ForegroundColor White
Write-Host "3. Redémarrer tous les services" -ForegroundColor White
Write-Host ""

$confirmation = Read-Host "Voulez-vous continuer ? (O/N)"
if ($confirmation -ne "O" -and $confirmation -ne "o") {
    Write-Host "Opération annulée." -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "⏹️  Arrêt des conteneurs existants..." -ForegroundColor Cyan
docker-compose down 2>&1 | Out-Null

Write-Host "✅ Conteneurs arrêtés" -ForegroundColor Green
Write-Host ""

Write-Host "🔨 Reconstruction des images Docker..." -ForegroundColor Cyan
Write-Host "   - Gateway Service" -ForegroundColor White
Write-Host "   - Auth Service (User Service)" -ForegroundColor White
docker-compose build --no-cache gateway-service user-service

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Images reconstruites" -ForegroundColor Green
} else {
    Write-Host "❌ Erreur lors de la reconstruction" -ForegroundColor Red
    Read-Host "Appuyez sur Entrée pour quitter"
    exit 1
}

Write-Host ""
Write-Host "🚀 Démarrage des services..." -ForegroundColor Cyan
docker-compose up -d

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Services démarrés" -ForegroundColor Green
    
    Write-Host ""
    Write-Host "⏳ Attente de l'initialisation (30 secondes)..." -ForegroundColor Yellow
    
    for ($i = 1; $i -le 30; $i++) {
        $percent = ($i / 30) * 100
        Write-Progress -Activity "Initialisation en cours" -Status "$i/30 secondes" -PercentComplete $percent
        Start-Sleep -Seconds 1
    }
    Write-Progress -Activity "Initialisation en cours" -Completed
    
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "║              ✅ CORRECTIONS APPLIQUÉES ✅                  ║" -ForegroundColor Green
    Write-Host "║                                                            ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    
    Write-Host "📊 État des services :" -ForegroundColor Cyan
    docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}" | Select-String "tarl_"
    
    Write-Host ""
    Write-Host "🌐 Accédez à la plateforme :" -ForegroundColor Cyan
    Write-Host "   URL : " -NoNewline -ForegroundColor White
    Write-Host "http://localhost:3001" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "🔍 Pour vérifier les corrections :" -ForegroundColor Cyan
    Write-Host "   1. Ouvrez http://localhost:3001 dans votre navigateur" -ForegroundColor White
    Write-Host "   2. Appuyez sur F12 pour ouvrir la console" -ForegroundColor White
    Write-Host "   3. Vérifiez qu'il n'y a plus d'erreurs 404" -ForegroundColor White
    Write-Host ""
    
    Write-Host "📝 Logs en temps réel :" -ForegroundColor Cyan
    Write-Host "   docker-compose logs -f" -ForegroundColor Yellow
    Write-Host ""
    
    Write-Host "📄 Documentation :" -ForegroundColor Cyan
    Write-Host "   Consultez FIX_404_ERRORS_SUMMARY.md pour les détails" -ForegroundColor White
    Write-Host ""
    
    $openBrowser = Read-Host "Voulez-vous ouvrir la plateforme dans le navigateur ? (O/N)"
    if ($openBrowser -eq "O" -or $openBrowser -eq "o") {
        Write-Host "🌐 Ouverture du navigateur..." -ForegroundColor Yellow
        Start-Process "http://localhost:3001"
    }
    
} else {
    Write-Host ""
    Write-Host "❌ Erreur lors du démarrage des services" -ForegroundColor Red
    Write-Host "   Consultez les logs pour plus de détails :" -ForegroundColor Yellow
    Write-Host "   docker-compose logs" -ForegroundColor White
    Write-Host ""
}

Write-Host ""
Write-Host "Appuyez sur Entrée pour quitter..." -ForegroundColor Gray
Read-Host

