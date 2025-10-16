#!/bin/bash

# Plateforme TARL - Cleanup Script

echo "Cleaning up Plateforme TARL..."

# Stop and remove all containers
echo "Stopping and removing containers..."
docker-compose down -v --remove-orphans

# Remove unused volumes
echo "Removing unused volumes..."
docker volume prune -f

# Remove unused networks
echo "Removing unused networks..."
docker network prune -f

# Remove unused images
echo "Removing unused images..."
docker image prune -f

echo "Cleanup complete!"