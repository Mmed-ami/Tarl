# Script de nettoyage pour la Plateforme TARL
Write-Host "🧹 Début du nettoyage du projet TARL..." -ForegroundColor Green

# Suppression des dossiers node_modules
Write-Host "Suppression des dossiers node_modules..." -ForegroundColor Yellow
if (Test-Path "node_modules") {
    Remove-Item -Recurse -Force "node_modules" -ErrorAction SilentlyContinue
    Write-Host "✅ node_modules racine supprimé" -ForegroundColor Green
}

if (Test-Path "frontend\node_modules") {
    Remove-Item -Recurse -Force "frontend\node_modules" -ErrorAction SilentlyContinue
    Write-Host "✅ node_modules frontend supprimé" -ForegroundColor Green
}

# Suppression des dossiers target Maven
Write-Host "Suppression des dossiers target..." -ForegroundColor Yellow
if (Test-Path "backend\target") {
    Remove-Item -Recurse -Force "backend\target" -ErrorAction SilentlyContinue
    Write-Host "✅ target backend supprimé" -ForegroundColor Green
}

if (Test-Path "backend\assessment-service\target") {
    Remove-Item -Recurse -Force "backend\assessment-service\target" -ErrorAction SilentlyContinue
    Write-Host "✅ target assessment-service supprimé" -ForegroundColor Green
}

# Suppression des fichiers temporaires
Write-Host "Suppression des fichiers temporaires..." -ForegroundColor Yellow
Get-ChildItem -Recurse -File -ErrorAction SilentlyContinue | Where-Object {
    $_.Name -match "\.(tmp|temp|cache|bak|old|log)$"
} | ForEach-Object {
    Remove-Item $_.FullName -Force -ErrorAction SilentlyContinue
    Write-Host "🗑️ Supprimé: $($_.Name)" -ForegroundColor Gray
}

# Suppression des fichiers de build
Write-Host "Suppression des fichiers de build..." -ForegroundColor Yellow
if (Test-Path "frontend\dist") {
    Remove-Item -Recurse -Force "frontend\dist" -ErrorAction SilentlyContinue
    Write-Host "✅ dist frontend supprimé" -ForegroundColor Green
}

# Nettoyage des fichiers Docker
Write-Host "Nettoyage des fichiers Docker..." -ForegroundColor Yellow
if (Test-Path "docker-compose-simple.yml") {
    Remove-Item "docker-compose-simple.yml" -Force -ErrorAction SilentlyContinue
    Write-Host "🗑️ docker-compose-simple.yml supprimé" -ForegroundColor Gray
}

if (Test-Path "docker-compose-simple-fixed.yml") {
    Remove-Item "docker-compose-simple-fixed.yml" -Force -ErrorAction SilentlyContinue
    Write-Host "🗑️ docker-compose-simple-fixed.yml supprimé" -ForegroundColor Gray
}

# Suppression des fichiers de test temporaires
Write-Host "Suppression des fichiers de test..." -ForegroundColor Yellow
Get-ChildItem -Recurse -File -ErrorAction SilentlyContinue | Where-Object {
    $_.Name -match "test-.*\.(bat|sh)$"
} | ForEach-Object {
    Remove-Item $_.FullName -Force -ErrorAction SilentlyContinue
    Write-Host "🗑️ Supprimé: $($_.Name)" -ForegroundColor Gray
}

Write-Host "🎉 Nettoyage terminé avec succès!" -ForegroundColor Green
Write-Host "📊 Espace libéré dans le projet" -ForegroundColor Cyan
