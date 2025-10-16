@echo off
REM Plateforme TARL - Startup Script

echo Starting Plateforme TARL...

REM Check if Docker is installed
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo Docker is not installed. Please install Docker first.
    exit /b 1
)

REM Stop any existing containers
echo Stopping existing containers...
docker-compose down

REM Start all services
echo Starting all services...
docker-compose up -d

REM Wait for services to be healthy
echo Waiting for services to start...
timeout /t 30 /nobreak >nul

REM Check service status
echo Checking service status...
docker-compose ps

echo Plateforme TARL is now running!
echo Frontend: http://localhost:3000
echo API Gateway: http://localhost:8080
echo Database: localhost:5433 (PostgreSQL)