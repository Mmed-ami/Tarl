# =====================================================
# Script PowerShell pour créer les groupes TARL
# =====================================================

Write-Host ""
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   CREATION DES GROUPES TARL" -ForegroundColor Cyan
Write-Host "=========================================" -ForegroundColor Cyan
Write-Host ""

Set-Location database

Write-Host "Execution du script SQL..." -ForegroundColor Yellow
Write-Host ""

$env:PGPASSWORD = "tarl_admin_password"
& psql -h localhost -p 5433 -U tarl_admin -d tarl_users -f creer-groupes-tarl-tous-profs.sql

Write-Host ""
Write-Host "=========================================" -ForegroundColor Green
Write-Host "   SCRIPT TERMINE" -ForegroundColor Green
Write-Host "=========================================" -ForegroundColor Green
Write-Host ""

Set-Location ..

Read-Host "Appuyez sur Entree pour continuer"

