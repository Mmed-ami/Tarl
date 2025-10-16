# Test script for TARL Platform API - Direct Service Testing

Write-Host "=== Testing TARL Platform API (Direct Service Access) ===" -ForegroundColor Green

# Test 1: Direct User Service Health check
Write-Host "`n1. Testing User Service Health (Direct)..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/health" -Method GET
    Write-Host "✅ User Service is healthy (Direct)" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ User Service health check failed (Direct): $($_.Exception.Message)" -ForegroundColor Red
}

# Test 2: Direct User Service Auth Health check
Write-Host "`n2. Testing User Service Auth Health (Direct)..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/health" -Method GET
    Write-Host "✅ User Service Auth is healthy (Direct)" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ User Service Auth health check failed (Direct): $($_.Exception.Message)" -ForegroundColor Red
}

# Test 3: Direct User Registration
Write-Host "`n3. Testing User Registration (Direct)..." -ForegroundColor Yellow
$registerData = @{
    username = "testuser_$(Get-Random)"
    email = "test_$(Get-Random)@example.com"
    password = "Test123!"
    role = "STUDENT"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/register" -Method POST -Body $registerData -ContentType "application/json"
    Write-Host "✅ User registration successful (Direct)" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ User registration failed (Direct): $($_.Exception.Message)" -ForegroundColor Red
}

# Test 4: Gateway Health check
Write-Host "`n4. Testing Gateway Health..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/actuator/health" -Method GET
    Write-Host "✅ Gateway actuator is healthy" -ForegroundColor Green
} catch {
    Write-Host "❌ Gateway actuator health check failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n=== Direct API Testing Complete ===" -ForegroundColor Green
