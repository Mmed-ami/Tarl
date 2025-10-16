# Test script for TARL Platform API

Write-Host "=== Testing TARL Platform API ===" -ForegroundColor Green

# Test 1: Health check for User Service
Write-Host "`n1. Testing User Service Health..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8081/api/auth/health" -Method GET
    Write-Host "✅ User Service is healthy" -ForegroundColor Green
} catch {
    Write-Host "❌ User Service health check failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 2: Health check for Gateway
Write-Host "`n2. Testing Gateway Health..." -ForegroundColor Yellow
try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/health" -Method GET
    Write-Host "✅ Gateway is healthy" -ForegroundColor Green
} catch {
    Write-Host "❌ Gateway health check failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 3: User Registration
Write-Host "`n3. Testing User Registration..." -ForegroundColor Yellow
$registerData = @{
    username = "testuser_$(Get-Random)"
    email = "test_$(Get-Random)@example.com"
    password = "Test123!"
    role = "STUDENT"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/register" -Method POST -Body $registerData -ContentType "application/json"
    Write-Host "✅ User registration successful" -ForegroundColor Green
    Write-Host "   Response: $($response | ConvertTo-Json)" -ForegroundColor Gray
} catch {
    Write-Host "❌ User registration failed: $($_.Exception.Message)" -ForegroundColor Red
}

# Test 4: User Login
Write-Host "`n4. Testing User Login..." -ForegroundColor Yellow
$loginData = @{
    username = "testuser"
    password = "Test123!"
} | ConvertTo-Json

try {
    $response = Invoke-RestMethod -Uri "http://localhost:8080/api/auth/login" -Method POST -Body $loginData -ContentType "application/json"
    Write-Host "✅ User login successful" -ForegroundColor Green
    Write-Host "   Token received: $($response.accessToken.Substring(0, 20))..." -ForegroundColor Gray
} catch {
    Write-Host "❌ User login failed: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n=== API Testing Complete ===" -ForegroundColor Green
