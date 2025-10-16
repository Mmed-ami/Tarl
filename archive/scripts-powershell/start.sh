#!/bin/bash

# Plateforme TARL - Startup Script

echo "Starting Plateforme TARL..."

# Check if Docker is installed
if ! command -v docker &> /dev/null
then
    echo "Docker is not installed. Please install Docker first."
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null
then
    echo "Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Stop any existing containers
echo "Stopping existing containers..."
docker-compose down

# Start all services
echo "Starting all services..."
docker-compose up -d

# Wait for services to be healthy
echo "Waiting for services to start..."
sleep 30

# Check service status
echo "Checking service status..."
docker-compose ps

echo "Plateforme TARL is now running!"
echo "Frontend: http://localhost:3000"
echo "API Gateway: http://localhost:8080"
echo "Database: localhost:5433 (PostgreSQL)"
