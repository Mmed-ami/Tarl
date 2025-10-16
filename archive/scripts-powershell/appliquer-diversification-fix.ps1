# Script pour corriger et appliquer la diversification
Write-Host "=== Correction et Diversification ===" -ForegroundColor Cyan
Write-Host ""

# Configuration
$env:PGPASSWORD = "SecureP@ssw0rd2023"

Write-Host "Etape 1: Correction des etudiants NULL..." -ForegroundColor Yellow
& psql -h localhost -p 5433 -U postgres -d tarl_users -f "corriger-etudiants-null.sql"

Write-Host ""
Write-Host "Etape 2: Diversification des noms..." -ForegroundColor Yellow
Write-Host ""

& psql -h localhost -p 5433 -U postgres -d tarl_users -f "diversifier-noms-etudiants.sql"

Write-Host ""
Write-Host "Etape 3: Verification finale..." -ForegroundColor Yellow
Write-Host ""

& .\verifier-noms-duplications.ps1

Write-Host ""
Write-Host "Termine!" -ForegroundColor Green

