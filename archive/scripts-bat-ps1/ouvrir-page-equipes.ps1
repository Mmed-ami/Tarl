#!/usr/bin/env pwsh
# Script pour ouvrir directement la page Équipes Pédagogiques

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "🎓 OUVERTURE DE LA PAGE ÉQUIPES PÉDAGOGIQUES" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

$url = "http://localhost:3001/dashboard/equipes"

Write-Host "🌐 Vérification du frontend..." -NoNewline

try {
    $response = Invoke-WebRequest -Uri "http://localhost:3001" -Method GET -TimeoutSec 3 -ErrorAction Stop
    Write-Host " ✅" -ForegroundColor Green
    Write-Host ""
    
    Write-Host "🚀 Ouverture du navigateur..." -ForegroundColor Yellow
    Write-Host "   URL: $url" -ForegroundColor White
    Write-Host ""
    
    Start-Process $url
    
    Write-Host "✅ Page ouverte avec succès !" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Instructions :" -ForegroundColor Cyan
    Write-Host "   1. Connectez-vous avec un compte admin" -ForegroundColor White
    Write-Host "   2. Accédez au Dashboard" -ForegroundColor White
    Write-Host "   3. Cliquez sur 'Équipes' dans le menu" -ForegroundColor White
    Write-Host ""
    
} catch {
    Write-Host " ❌" -ForegroundColor Red
    Write-Host ""
    Write-Host "⚠️  Le frontend ne semble pas démarré." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "🔧 Pour démarrer le frontend :" -ForegroundColor Cyan
    Write-Host "   cd frontend" -ForegroundColor White
    Write-Host "   npm run dev" -ForegroundColor White
    Write-Host ""
    Write-Host "💡 Ou utilisez le script complet :" -ForegroundColor Cyan
    Write-Host "   ./demarrer-plateforme.bat" -ForegroundColor White
    Write-Host ""
    
    exit 1
}

Write-Host "═══════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

