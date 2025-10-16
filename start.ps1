# ============================================
# Script de démarrage de la Plateforme TARL
# ============================================

Write-Host "╔════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   Plateforme TARL - Démarrage Rapide     ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Vérifier si Docker est installé
$dockerInstalled = $null -ne (Get-Command docker -ErrorAction SilentlyContinue)

if ($dockerInstalled) {
    Write-Host "🐳 Docker détecté" -ForegroundColor Green
    Write-Host ""
    Write-Host "Démarrage avec Docker Compose..." -ForegroundColor Yellow
    
    try {
        docker-compose up
    }
    catch {
        Write-Host "❌ Erreur lors du démarrage avec Docker" -ForegroundColor Red
        Write-Host "Détails: $_" -ForegroundColor Red
        exit 1
    }
}
else {
    Write-Host "⚠️  Docker non détecté" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "📋 Pour démarrer manuellement:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Backend (Spring Boot):" -ForegroundColor Yellow
    Write-Host "   cd backend" -ForegroundColor White
    Write-Host "   ./mvnw spring-boot:run" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Frontend (dans un autre terminal):" -ForegroundColor Yellow
    Write-Host "   cd frontend" -ForegroundColor White
    Write-Host "   npm install" -ForegroundColor White
    Write-Host "   npm start" -ForegroundColor White
    Write-Host ""
    Write-Host "💡 Pour installer Docker: https://www.docker.com/products/docker-desktop" -ForegroundColor Cyan
    Write-Host ""
}

