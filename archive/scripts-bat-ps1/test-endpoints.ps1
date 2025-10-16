# Script de Test des Endpoints - Plateforme TARL
# Teste tous les endpoints fonctionnels pour vérifier leur disponibilité

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "   TEST DES ENDPOINTS - PLATEFORME TARL" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

$GATEWAY_URL = "http://localhost:8080"
$AUTH_SERVICE_URL = "http://localhost:8081"
$ASSESSMENT_SERVICE_URL = "http://localhost:8082"
$AI_SERVICE_URL = "http://localhost:8083"

$results = @()

function Test-Endpoint {
    param(
        [string]$Name,
        [string]$Url,
        [string]$Method = "GET",
        [string]$ExpectedStatus = "200,401,403"
    )
    
    Write-Host "Testing: $Name" -NoNewline
    
    try {
        $response = Invoke-WebRequest -Uri $Url -Method $Method -ErrorAction SilentlyContinue -TimeoutSec 5
        $status = $response.StatusCode
        
        if ($ExpectedStatus -split "," -contains $status) {
            Write-Host " ✓ OK ($status)" -ForegroundColor Green
            return @{ Name = $Name; Status = "✅ OK"; Code = $status }
        } else {
            Write-Host " ✗ FAIL ($status)" -ForegroundColor Red
            return @{ Name = $Name; Status = "❌ FAIL"; Code = $status }
        }
    }
    catch {
        $statusCode = $_.Exception.Response.StatusCode.value__
        if ($statusCode -and ($ExpectedStatus -split "," -contains $statusCode)) {
            Write-Host " ✓ OK ($statusCode)" -ForegroundColor Green
            return @{ Name = $Name; Status = "✅ OK"; Code = $statusCode }
        } else {
            Write-Host " ✗ ERROR" -ForegroundColor Red
            return @{ Name = $Name; Status = "❌ ERROR"; Code = "N/A" }
        }
    }
}

# Health Checks
Write-Host "`n=== HEALTH CHECKS ===" -ForegroundColor Yellow
$results += Test-Endpoint "Gateway Health" "$GATEWAY_URL/api/health"
$results += Test-Endpoint "Auth Service Health" "$AUTH_SERVICE_URL/api/auth/health"
$results += Test-Endpoint "Assessment Service Health" "$ASSESSMENT_SERVICE_URL/api/health"
$results += Test-Endpoint "AI Service Learning Paths Health" "$AI_SERVICE_URL/api/learning-paths/health"

# Authentication Endpoints
Write-Host "`n=== AUTHENTICATION ===" -ForegroundColor Yellow
$results += Test-Endpoint "Auth Login" "$GATEWAY_URL/api/auth/login" "POST" "400,401"
$results += Test-Endpoint "Auth Verify" "$GATEWAY_URL/api/auth/verify" "GET" "200,401"

# User Endpoints
Write-Host "`n=== USERS ===" -ForegroundColor Yellow
$results += Test-Endpoint "Get All Users" "$GATEWAY_URL/api/users/public/all" "GET" "200,401"

# Team Endpoints
Write-Host "`n=== TEAMS ===" -ForegroundColor Yellow
$results += Test-Endpoint "Get All Teams" "$GATEWAY_URL/api/teams" "GET" "200,401"

# Class Endpoints
Write-Host "`n=== CLASSES ===" -ForegroundColor Yellow
$results += Test-Endpoint "Get All Classes" "$GATEWAY_URL/api/classes" "GET" "200,401"
$results += Test-Endpoint "Get Classes Stats" "$GATEWAY_URL/api/classes/stats" "GET" "200,401"

# System Endpoints
Write-Host "`n=== SYSTEM ===" -ForegroundColor Yellow
$results += Test-Endpoint "System Stats" "$GATEWAY_URL/api/system/stats" "GET" "200,401"
$results += Test-Endpoint "System Alerts" "$GATEWAY_URL/api/system/alerts" "GET" "200,401"

# Content Service (Expected to Fail)
Write-Host "`n=== CONTENT SERVICE (Expected 404) ===" -ForegroundColor Yellow
$results += Test-Endpoint "Content Service" "$GATEWAY_URL/api/content" "GET" "404"

# Analytics Service (Expected to Fail)
Write-Host "`n=== ANALYTICS SERVICE (Expected 404) ===" -ForegroundColor Yellow
$results += Test-Endpoint "Analytics Service" "$GATEWAY_URL/api/analytics/system" "GET" "404"

# Summary
Write-Host "`n================================================" -ForegroundColor Cyan
Write-Host "   RÉSUMÉ DES TESTS" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan

$okCount = ($results | Where-Object { $_.Status -eq "✅ OK" }).Count
$failCount = ($results | Where-Object { $_.Status -ne "✅ OK" }).Count
$total = $results.Count

Write-Host "`nTotal Endpoints Testés: $total" -ForegroundColor White
Write-Host "✅ Fonctionnels: $okCount" -ForegroundColor Green
Write-Host "❌ Non Fonctionnels: $failCount" -ForegroundColor Red
Write-Host "Taux de Succès: $([math]::Round(($okCount/$total)*100, 2))%" -ForegroundColor Cyan

Write-Host "`nDétails des Tests:" -ForegroundColor White
$results | Format-Table -AutoSize

Write-Host "`nRECOMMANDATIONS:" -ForegroundColor Yellow
Write-Host "1. Assurez-vous que tous les services backend sont démarrés" -ForegroundColor White
Write-Host "2. Gateway doit être sur le port 8080" -ForegroundColor White
Write-Host "3. Auth Service sur le port 8081" -ForegroundColor White
Write-Host "4. Assessment Service sur le port 8082" -ForegroundColor White
Write-Host "5. AI Service sur le port 8083" -ForegroundColor White
Write-Host "`n================================================`n" -ForegroundColor Cyan

